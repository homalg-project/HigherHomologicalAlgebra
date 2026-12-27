# SPDX-License-Identifier: GPL-2.0-or-later

BindGlobal( "_complexes_TensorIndices",
  { A, B, n } -> [ Maximum( LowerBound( A ), n - UpperBound( B ) ) .. Minimum( UpperBound( A ), n - LowerBound( B ) ) ]
);

BindGlobal( "_complexes_TensorDiagram",
  function ( cat, A, B, n )
    return List( _complexes_TensorIndices( A, B, n ), i -> TensorProductOnObjects( cat, A[i], B[n-i] ) );
end );

BindGlobal( "_complexes_KoszulSign",
  function ( cat, degree, morphism )
    if IsOddInt( degree ) then
        return AdditiveInverseForMorphisms( cat, morphism );
    fi;
    return morphism;
end );

BindGlobal( "_complexes_Unitor",
  function ( ch_cat, A, T, side, inverse )
    local cat, unit, components;

    cat := UnderlyingCategory( ch_cat );
    unit := TensorUnit( ch_cat );
    components := AsZFunction(
      function ( n )
        local diagram, component, projection, injection;

        if n < LowerBound( A ) or n > UpperBound( A ) then
            if inverse then
                return ZeroMorphism( cat, A[n], T[n] );
            else
                return ZeroMorphism( cat, T[n], A[n] );
            fi;
        fi;

        if side = "left" then
            diagram := _complexes_TensorDiagram( cat, unit, A, n );
            if inverse then
                component := LeftUnitorInverseWithGivenTensorProduct( cat, A[n], diagram[1] );
            else
                component := LeftUnitorWithGivenTensorProduct( cat, A[n], diagram[1] );
            fi;
        else
            diagram := _complexes_TensorDiagram( cat, A, unit, n );
            if inverse then
                component := RightUnitorInverseWithGivenTensorProduct( cat, A[n], diagram[1] );
            else
                component := RightUnitorWithGivenTensorProduct( cat, A[n], diagram[1] );
            fi;
        fi;

        if inverse then
            injection := InjectionOfCofactorOfDirectSumWithGivenDirectSum( cat, diagram, 1, T[n] );
            return PreCompose( cat, component, injection );
        else
            projection := ProjectionInFactorOfDirectSumWithGivenDirectSum( cat, diagram, 1, T[n] );
            return PreCompose( cat, projection, component );
        fi;
    end );

    if inverse then
        return CreateComplexMorphism( ch_cat, A, components, T );
    else
        return CreateComplexMorphism( ch_cat, T, components, A );
    fi;
end );

BindGlobal( "_complexes_Associator",
  function ( ch_cat, S, A, B, C, R, inverse )
    local cat, AB, BC, components;

    cat := UnderlyingCategory( ch_cat );
    AB := TensorProductOnObjects( ch_cat, A, B );
    BC := TensorProductOnObjects( ch_cat, B, C );
    components := AsZFunction(
      function ( n )
        local left_indices, right_indices, left_diagram, right_diagram, result, i, j, k,
              ab_diagram, bc_diagram, ab_indices, bc_indices, p, q, left_factor, right_factor,
              inner_left, inner_right, outer_projection, inner_projection, tensor_projection,
              associator, tensor_injection, inner_injection, outer_injection, term;

        left_indices := _complexes_TensorIndices( AB, C, n );
        right_indices := _complexes_TensorIndices( A, BC, n );
        left_diagram := _complexes_TensorDiagram( cat, AB, C, n );
        right_diagram := _complexes_TensorDiagram( cat, A, BC, n );
        result := ZeroMorphism( cat, S[n], R[n] );

        for i in [ LowerBound( A ) .. UpperBound( A ) ] do
          for j in [ LowerBound( B ) .. UpperBound( B ) ] do
            k := n - i - j;
            if k >= LowerBound( C ) and k <= UpperBound( C ) then
                p := i + j;
                q := j + k;
                ab_indices := _complexes_TensorIndices( A, B, p );
                bc_indices := _complexes_TensorIndices( B, C, q );
                ab_diagram := _complexes_TensorDiagram( cat, A, B, p );
                bc_diagram := _complexes_TensorDiagram( cat, B, C, q );
                left_factor := left_diagram[Position( left_indices, p )];
                right_factor := right_diagram[Position( right_indices, i )];
                inner_left := TensorProductOnObjects( cat, ab_diagram[Position( ab_indices, i )], C[k] );
                inner_right := TensorProductOnObjects( cat, A[i], bc_diagram[Position( bc_indices, j )] );

                if inverse then
                    outer_projection := ProjectionInFactorOfDirectSumWithGivenDirectSum( cat, right_diagram, Position( right_indices, i ), S[n] );
                    inner_projection := ProjectionInFactorOfDirectSumWithGivenDirectSum( cat, bc_diagram, Position( bc_indices, j ), BC[q] );
                    tensor_projection := TensorProductOnMorphismsWithGivenTensorProducts( cat, right_factor, IdentityMorphism( cat, A[i] ), inner_projection, inner_right );
                    associator := AssociatorRightToLeftWithGivenTensorProducts( cat, inner_right, A[i], B[j], C[k], inner_left );
                    inner_injection := InjectionOfCofactorOfDirectSumWithGivenDirectSum( cat, ab_diagram, Position( ab_indices, i ), AB[p] );
                    tensor_injection := TensorProductOnMorphismsWithGivenTensorProducts( cat, inner_left, inner_injection, IdentityMorphism( cat, C[k] ), left_factor );
                    outer_injection := InjectionOfCofactorOfDirectSumWithGivenDirectSum( cat, left_diagram, Position( left_indices, p ), R[n] );
                else
                    outer_projection := ProjectionInFactorOfDirectSumWithGivenDirectSum( cat, left_diagram, Position( left_indices, p ), S[n] );
                    inner_projection := ProjectionInFactorOfDirectSumWithGivenDirectSum( cat, ab_diagram, Position( ab_indices, i ), AB[p] );
                    tensor_projection := TensorProductOnMorphismsWithGivenTensorProducts( cat, left_factor, inner_projection, IdentityMorphism( cat, C[k] ), inner_left );
                    associator := AssociatorLeftToRightWithGivenTensorProducts( cat, inner_left, A[i], B[j], C[k], inner_right );
                    inner_injection := InjectionOfCofactorOfDirectSumWithGivenDirectSum( cat, bc_diagram, Position( bc_indices, j ), BC[q] );
                    tensor_injection := TensorProductOnMorphismsWithGivenTensorProducts( cat, inner_right, IdentityMorphism( cat, A[i] ), inner_injection, right_factor );
                    outer_injection := InjectionOfCofactorOfDirectSumWithGivenDirectSum( cat, right_diagram, Position( right_indices, i ), R[n] );
                fi;

                term := PreCompose( cat, outer_projection, tensor_projection );
                term := PreCompose( cat, term, associator );
                term := PreCompose( cat, term, tensor_injection );
                term := PreCompose( cat, term, outer_injection );
                result := AdditionForMorphisms( cat, result, term );
            fi;
          od;
        od;
        return result;
    end );

    return CreateComplexMorphism( ch_cat, S, components, R );
end );

BindGlobal( "_complexes_Braiding",
  function ( ch_cat, S, A, B, R, inverse )
    local cat, first, second, components;

    cat := UnderlyingCategory( ch_cat );
    if inverse then
        first := B;
        second := A;
    else
        first := A;
        second := B;
    fi;

    components := AsZFunction(
      function ( n )
        local source_indices, range_indices, source_diagram, range_diagram, matrix;

        source_indices := _complexes_TensorIndices( first, second, n );
        range_indices := _complexes_TensorIndices( second, first, n );
        source_diagram := _complexes_TensorDiagram( cat, first, second, n );
        range_diagram := _complexes_TensorDiagram( cat, second, first, n );
        if IsEmpty( source_indices ) or IsEmpty( range_indices ) then
            return ZeroMorphism( cat, S[n], R[n] );
        fi;

        matrix := List( [ 1 .. Length( source_indices ) ],
          function ( row )
            local i, j;
            i := source_indices[row];
            j := n - i;
            return List( [ 1 .. Length( range_indices ) ],
              function ( col )
                if range_indices[col] <> j then
                    return ZeroMorphism( cat, source_diagram[row], range_diagram[col] );
                elif inverse then
                    return _complexes_KoszulSign( cat, i*j, BraidingInverseWithGivenTensorProducts( cat, source_diagram[row], A[j], B[i], range_diagram[col] ) );
                else
                    return _complexes_KoszulSign( cat, i*j, BraidingWithGivenTensorProducts( cat, source_diagram[row], A[i], B[j], range_diagram[col] ) );
                fi;
            end );
        end );

        return MorphismBetweenDirectSumsWithGivenDirectSums( cat, S[n], source_diagram, matrix, range_diagram, R[n] );
    end );

    return CreateComplexMorphism( ch_cat, S, components, R );
end );

BindGlobal( "_complexes_AddTensorProduct",
  function ( ch_cat )
    local cat, can_unitors, can_associators, can_braiding;

    cat := UnderlyingCategory( ch_cat );

    if not ( ( HasIsAdditiveMonoidalCategory( cat ) and IsAdditiveMonoidalCategory( cat ) ) or
             ( HasIsAdditiveCategory( cat ) and IsAdditiveCategory( cat ) and
               HasIsClosedMonoidalCategory( cat ) and IsClosedMonoidalCategory( cat ) ) ) or
       not ForAll( [ "TensorProductOnObjects", "TensorProductOnMorphismsWithGivenTensorProducts",
                      "DirectSum", "MorphismBetweenDirectSumsWithGivenDirectSums", "ZeroObject", "ZeroMorphism",
                      "IdentityMorphism", "AdditiveInverseForMorphisms" ],
                   op -> CanCompute( cat, op ) ) then
        return;
    fi;

    can_unitors := ForAll( [ "TensorUnit", "PreCompose", "ProjectionInFactorOfDirectSumWithGivenDirectSum",
                             "InjectionOfCofactorOfDirectSumWithGivenDirectSum",
                             "LeftUnitorWithGivenTensorProduct", "LeftUnitorInverseWithGivenTensorProduct",
                             "RightUnitorWithGivenTensorProduct", "RightUnitorInverseWithGivenTensorProduct" ],
                           op -> CanCompute( cat, op ) );
    can_associators := ForAll( [ "PreCompose", "ProjectionInFactorOfDirectSumWithGivenDirectSum",
                                 "InjectionOfCofactorOfDirectSumWithGivenDirectSum", "AdditionForMorphisms",
                                 "AssociatorLeftToRightWithGivenTensorProducts", "AssociatorRightToLeftWithGivenTensorProducts" ],
                               op -> CanCompute( cat, op ) );
    can_braiding := ForAll( [ "BraidingWithGivenTensorProducts", "BraidingInverseWithGivenTensorProducts" ],
                            op -> CanCompute( cat, op ) );

    if can_unitors and can_associators then
        SetIsAdditiveMonoidalCategory( ch_cat, true );
        if can_braiding and HasIsSymmetricMonoidalCategory( cat ) and IsSymmetricMonoidalCategory( cat ) then
            SetIsSymmetricMonoidalCategory( ch_cat, true );
        elif can_braiding and HasIsBraidedMonoidalCategory( cat ) and IsBraidedMonoidalCategory( cat ) then
            SetIsBraidedMonoidalCategory( ch_cat, true );
        fi;
    fi;

    AddTensorProductOnObjects( ch_cat,
      function ( ch_cat, A, B )
        local diagrams, objects, differentials;

        diagrams := AsZFunction( n -> _complexes_TensorDiagram( cat, A, B, n ) );
        objects := ApplyMap( diagrams,
          function ( d )
            if IsEmpty( d ) then
                return ZeroObject( cat );
            fi;
            return DirectSum( cat, d );
        end );
        differentials := AsZFunction(
          function ( n )
            local indices_source, indices_range, source_diagram, range_diagram, matrix;

            indices_source := _complexes_TensorIndices( A, B, n );
            indices_range := _complexes_TensorIndices( A, B, n + 1 );
            source_diagram := diagrams[n];
            range_diagram := diagrams[n+1];

            if IsEmpty( indices_source ) or IsEmpty( indices_range ) then
                return ZeroMorphism( cat, objects[n], objects[n+1] );
            fi;

            matrix := List( [ 1 .. Length( indices_source ) ],
              function ( row )
                local i;
                i := indices_source[row];
                return List( [ 1 .. Length( indices_range ) ],
                  function ( col )
                    local j;
                    j := indices_range[col];
                    if j = i + 1 then
                        return TensorProductOnMorphismsWithGivenTensorProducts( cat, source_diagram[row], A^i, IdentityMorphism( cat, B[n-i] ), range_diagram[col] );
                    elif j = i then
                        return _complexes_KoszulSign( cat, i, TensorProductOnMorphismsWithGivenTensorProducts( cat, source_diagram[row], IdentityMorphism( cat, A[i] ), B^(n-i), range_diagram[col] ) );
                    else
                        return ZeroMorphism( cat, source_diagram[row], range_diagram[col] );
                    fi;
                end );
            end );

            return MorphismBetweenDirectSumsWithGivenDirectSums( cat, objects[n], source_diagram, matrix, range_diagram, objects[n+1] );
        end );

        return CreateComplex( ch_cat, objects, differentials, LowerBound( A ) + LowerBound( B ), UpperBound( A ) + UpperBound( B ) );
    end );

    AddTensorProductOnMorphismsWithGivenTensorProducts( ch_cat,
      function ( ch_cat, S, alpha, beta, R )
        local A, B, C, D, components;

        A := Source( alpha );
        B := Source( beta );
        C := Range( alpha );
        D := Range( beta );

        components := AsZFunction(
          function ( n )
            local source_indices, range_indices, source_diagram, range_diagram, matrix;

            source_indices := _complexes_TensorIndices( A, B, n );
            range_indices := _complexes_TensorIndices( C, D, n );
            source_diagram := _complexes_TensorDiagram( cat, A, B, n );
            range_diagram := _complexes_TensorDiagram( cat, C, D, n );

            if IsEmpty( source_indices ) or IsEmpty( range_indices ) then
                return ZeroMorphism( cat, S[n], R[n] );
            fi;

            matrix := List( [ 1 .. Length( source_indices ) ],
              function ( row )
                local i;
                i := source_indices[row];
                return List( [ 1 .. Length( range_indices ) ],
                  function ( col )
                    if i = range_indices[col] then
                        return TensorProductOnMorphismsWithGivenTensorProducts( cat, source_diagram[row], alpha[i], beta[n-i], range_diagram[col] );
                    fi;
                    return ZeroMorphism( cat, source_diagram[row], range_diagram[col] );
                end );
            end );

            return MorphismBetweenDirectSumsWithGivenDirectSums( cat, S[n], source_diagram, matrix, range_diagram, R[n] );
        end );

        return CreateComplexMorphism( ch_cat, S, components, R );
    end );

    if CanCompute( cat, "TensorUnit" ) then
        AddTensorUnit( ch_cat, ch_cat -> CreateComplex( ch_cat, TensorUnit( cat ), 0 ) );
    fi;

    if can_unitors then
        AddLeftUnitorWithGivenTensorProduct( ch_cat, { ch_cat, A, T } -> _complexes_Unitor( ch_cat, A, T, "left", false ) );
        AddLeftUnitorInverseWithGivenTensorProduct( ch_cat, { ch_cat, A, T } -> _complexes_Unitor( ch_cat, A, T, "left", true ) );
        AddRightUnitorWithGivenTensorProduct( ch_cat, { ch_cat, A, T } -> _complexes_Unitor( ch_cat, A, T, "right", false ) );
        AddRightUnitorInverseWithGivenTensorProduct( ch_cat, { ch_cat, A, T } -> _complexes_Unitor( ch_cat, A, T, "right", true ) );
    fi;

    if can_associators then
        AddAssociatorLeftToRightWithGivenTensorProducts( ch_cat,
          { ch_cat, S, A, B, C, R } -> _complexes_Associator( ch_cat, S, A, B, C, R, false ) );
        AddAssociatorRightToLeftWithGivenTensorProducts( ch_cat,
          { ch_cat, S, A, B, C, R } -> _complexes_Associator( ch_cat, S, A, B, C, R, true ) );
    fi;

    if can_braiding then
        AddBraidingWithGivenTensorProducts( ch_cat,
          { ch_cat, S, A, B, R } -> _complexes_Braiding( ch_cat, S, A, B, R, false ) );
        AddBraidingInverseWithGivenTensorProducts( ch_cat,
          { ch_cat, S, A, B, R } -> _complexes_Braiding( ch_cat, S, A, B, R, true ) );
    fi;

end );
