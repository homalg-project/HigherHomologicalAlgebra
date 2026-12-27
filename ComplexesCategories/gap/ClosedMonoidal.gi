# SPDX-License-Identifier: GPL-2.0-or-later

BindGlobal( "_complexes_InternalHomIndices",
  { A, B, n } -> [ Maximum( LowerBound( A ), LowerBound( B ) - n ) .. Minimum( UpperBound( A ), UpperBound( B ) - n ) ]
);

BindGlobal( "_complexes_InternalHomDiagram",
  { cat, A, B, n } -> List( _complexes_InternalHomIndices( A, B, n ), i -> InternalHomOnObjects( cat, A[i], B[i+n] ) )
);

BindGlobal( "_complexes_InternalHomOnObjects",
  function ( ch_cat, A, B )
    local cat, diagrams, objects, differentials;

    cat := UnderlyingCategory( ch_cat );
    diagrams := AsZFunction( n -> _complexes_InternalHomDiagram( cat, A, B, n ) );
    objects := ApplyMap( diagrams,
      function ( diagram )
        if IsEmpty( diagram ) then
            return ZeroObject( cat );
        fi;
        return DirectSum( cat, diagram );
    end );
    differentials := AsZFunction(
      function ( n )
        local source_indices, range_indices, source_diagram, range_diagram, matrix;

        source_indices := _complexes_InternalHomIndices( A, B, n );
        range_indices := _complexes_InternalHomIndices( A, B, n+1 );
        source_diagram := diagrams[n];
        range_diagram := diagrams[n+1];
        if IsEmpty( source_indices ) or IsEmpty( range_indices ) then
            return ZeroMorphism( cat, objects[n], objects[n+1] );
        fi;

        matrix := List( [ 1 .. Length( source_indices ) ],
          function ( row )
            local i;
            i := source_indices[row];
            return List( [ 1 .. Length( range_indices ) ],
              function ( col )
                local j, mor;
                j := range_indices[col];
                if j = i then
                    return InternalHomOnMorphismsWithGivenInternalHoms( cat, source_diagram[row], IdentityMorphism( cat, A[i] ), B^(i+n), range_diagram[col] );
                elif j = i-1 then
                    mor := InternalHomOnMorphismsWithGivenInternalHoms( cat, source_diagram[row], A^j, IdentityMorphism( cat, B[i+n] ), range_diagram[col] );
                    return _complexes_KoszulSign( cat, n+1, mor );
                fi;
                return ZeroMorphism( cat, source_diagram[row], range_diagram[col] );
            end );
        end );

        return MorphismBetweenDirectSumsWithGivenDirectSums( cat, objects[n], source_diagram, matrix, range_diagram, objects[n+1] );
    end );

    return CreateComplex( ch_cat, objects, differentials, LowerBound( B ) - UpperBound( A ), UpperBound( B ) - LowerBound( A ) );
end );

BindGlobal( "_complexes_InternalHomOnMorphisms",
  function ( ch_cat, S, alpha, beta, R )
    local cat, A, B, C, D, components;

    cat := UnderlyingCategory( ch_cat );
    A := Source( alpha );
    B := Range( alpha );
    C := Source( beta );
    D := Range( beta );
    components := AsZFunction(
      function ( n )
        local source_indices, range_indices, source_diagram, range_diagram, matrix;

        source_indices := _complexes_InternalHomIndices( B, C, n );
        range_indices := _complexes_InternalHomIndices( A, D, n );
        source_diagram := _complexes_InternalHomDiagram( cat, B, C, n );
        range_diagram := _complexes_InternalHomDiagram( cat, A, D, n );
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
                    return InternalHomOnMorphismsWithGivenInternalHoms( cat, source_diagram[row], alpha[i], beta[i+n], range_diagram[col] );
                fi;
                return ZeroMorphism( cat, source_diagram[row], range_diagram[col] );
            end );
        end );

        return MorphismBetweenDirectSumsWithGivenDirectSums( cat, S[n], source_diagram, matrix, range_diagram, R[n] );
    end );
    return CreateComplexMorphism( ch_cat, S, components, R );
end );

BindGlobal( "_complexes_TensorToHomAdjunct",
  function ( ch_cat, A, B, f, H, right )
    local cat, C, T, components;

    cat := UnderlyingCategory( ch_cat );
    C := Range( f );
    T := Source( f );
    components := AsZFunction(
      function ( n )
        local indices, diagram, maps;

        indices := _complexes_InternalHomIndices( A, C, n );
        diagram := _complexes_InternalHomDiagram( cat, A, C, n );
        if IsEmpty( indices ) then
            return ZeroMorphism( cat, B[n], H[n] );
        fi;
        maps := List( [ 1 .. Length( indices ) ],
          function ( pos )
            local i, degree, tensor_indices, tensor_diagram, injection, component, adjunct;
            i := indices[pos];
            degree := i+n;
            if n < LowerBound( B ) or n > UpperBound( B ) then
                return ZeroMorphism( cat, B[n], diagram[pos] );
            fi;
            if right then
                tensor_indices := _complexes_TensorIndices( A, B, degree );
                tensor_diagram := _complexes_TensorDiagram( cat, A, B, degree );
                injection := InjectionOfCofactorOfDirectSumWithGivenDirectSum( cat, tensor_diagram, Position( tensor_indices, i ), T[degree] );
                component := PreCompose( cat, injection, f[degree] );
                adjunct := TensorProductToInternalHomRightAdjunctMorphismWithGivenInternalHom( cat, A[i], B[n], component, diagram[pos] );
                return _complexes_KoszulSign( cat, i*n, adjunct );
            else
                tensor_indices := _complexes_TensorIndices( B, A, degree );
                tensor_diagram := _complexes_TensorDiagram( cat, B, A, degree );
                injection := InjectionOfCofactorOfDirectSumWithGivenDirectSum( cat, tensor_diagram, Position( tensor_indices, n ), T[degree] );
                component := PreCompose( cat, injection, f[degree] );
                return TensorProductToInternalHomLeftAdjunctMorphismWithGivenInternalHom( cat, B[n], A[i], component, diagram[pos] );
            fi;
        end );
        return UniversalMorphismIntoDirectSumWithGivenDirectSum( cat, diagram, B[n], maps, H[n] );
    end );
    return CreateComplexMorphism( ch_cat, B, components, H );
end );

BindGlobal( "_complexes_HomToTensorAdjunct",
  function ( ch_cat, A, C, g, T, right )
    local cat, B, H, components;

    cat := UnderlyingCategory( ch_cat );
    B := Source( g );
    H := Range( g );
    components := AsZFunction(
      function ( degree )
        local indices, diagram, maps;

        if right then
            indices := _complexes_TensorIndices( A, B, degree );
            diagram := _complexes_TensorDiagram( cat, A, B, degree );
        else
            indices := _complexes_TensorIndices( B, A, degree );
            diagram := _complexes_TensorDiagram( cat, B, A, degree );
        fi;
        if IsEmpty( indices ) then
            return ZeroMorphism( cat, T[degree], C[degree] );
        fi;
        maps := List( [ 1 .. Length( indices ) ],
          function ( pos )
            local i, n, hom_indices, hom_diagram, projection, component, adjunct;
            if right then
                i := indices[pos];
                n := degree-i;
            else
                n := indices[pos];
                i := degree-n;
            fi;
            hom_indices := _complexes_InternalHomIndices( A, C, n );
            if not i in hom_indices then
                return ZeroMorphism( cat, diagram[pos], C[degree] );
            fi;
            hom_diagram := _complexes_InternalHomDiagram( cat, A, C, n );
            projection := ProjectionInFactorOfDirectSumWithGivenDirectSum( cat, hom_diagram, Position( hom_indices, i ), H[n] );
            component := PreCompose( cat, g[n], projection );
            if right then
                adjunct := InternalHomToTensorProductRightAdjunctMorphismWithGivenTensorProduct( cat, A[i], C[degree], component, diagram[pos] );
                return _complexes_KoszulSign( cat, i*n, adjunct );
            fi;
            return InternalHomToTensorProductLeftAdjunctMorphismWithGivenTensorProduct( cat, A[i], C[degree], component, diagram[pos] );
        end );
        return UniversalMorphismFromDirectSumWithGivenDirectSum( cat, diagram, C[degree], maps, T[degree] );
    end );
    return CreateComplexMorphism( ch_cat, T, components, C );
end );

BindGlobal( "_complexes_AddClosedMonoidalStructure",
  function ( ch_cat )
    local cat, operations;

    cat := UnderlyingCategory( ch_cat );
    operations := [ "InternalHomOnObjects", "InternalHomOnMorphismsWithGivenInternalHoms",
                    "TensorProductToInternalHomLeftAdjunctMorphismWithGivenInternalHom",
                    "TensorProductToInternalHomRightAdjunctMorphismWithGivenInternalHom",
                    "InternalHomToTensorProductLeftAdjunctMorphismWithGivenTensorProduct",
                    "InternalHomToTensorProductRightAdjunctMorphismWithGivenTensorProduct",
                    "UniversalMorphismIntoDirectSumWithGivenDirectSum", "UniversalMorphismFromDirectSumWithGivenDirectSum",
                    "ProjectionInFactorOfDirectSumWithGivenDirectSum", "InjectionOfCofactorOfDirectSumWithGivenDirectSum" ];
    if not HasIsClosedMonoidalCategory( cat ) or not IsClosedMonoidalCategory( cat ) or
       not HasIsAdditiveMonoidalCategory( ch_cat ) or not IsAdditiveMonoidalCategory( ch_cat ) or
       not ForAll( operations, op -> CanCompute( cat, op ) ) then
        return;
    fi;

    SetIsClosedMonoidalCategory( ch_cat, true );
    if HasIsSymmetricMonoidalCategory( ch_cat ) and IsSymmetricMonoidalCategory( ch_cat ) then
        SetIsSymmetricClosedMonoidalCategory( ch_cat, true );
    fi;
    AddInternalHomOnObjects( ch_cat, _complexes_InternalHomOnObjects );
    AddInternalHomOnMorphismsWithGivenInternalHoms( ch_cat, _complexes_InternalHomOnMorphisms );
    AddTensorProductToInternalHomLeftAdjunctMorphismWithGivenInternalHom( ch_cat,
      { ch_cat, B, A, f, H } -> _complexes_TensorToHomAdjunct( ch_cat, A, B, f, H, false ) );
    AddTensorProductToInternalHomRightAdjunctMorphismWithGivenInternalHom( ch_cat,
      { ch_cat, A, B, f, H } -> _complexes_TensorToHomAdjunct( ch_cat, A, B, f, H, true ) );
    AddInternalHomToTensorProductLeftAdjunctMorphismWithGivenTensorProduct( ch_cat,
      { ch_cat, A, C, g, T } -> _complexes_HomToTensorAdjunct( ch_cat, A, C, g, T, false ) );
    AddInternalHomToTensorProductRightAdjunctMorphismWithGivenTensorProduct( ch_cat,
      { ch_cat, A, C, g, T } -> _complexes_HomToTensorAdjunct( ch_cat, A, C, g, T, true ) );
end );
