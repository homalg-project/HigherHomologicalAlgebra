# SPDX-License-Identifier: GPL-2.0-or-later

InstallMethod( StableCategoryObject, [ IsStableCategory, IsCapCategoryObject ],
  function ( S, X )
    if not IsIdenticalObj( AmbientCategory( S ), CapCategory( X ) ) then
        Error( "object outside the ambient category" );
    fi;
    return ObjectConstructor( S, X );
end );

InstallMethod( StableCategoryMorphism, [ IsStableCategoryObject, IsCapCategoryMorphism, IsStableCategoryObject ],
  function ( X, f, Y )
    if not IsIdenticalObj( CapCategory( X ), CapCategory( Y ) ) or
       not IsIdenticalObj( AmbientCategory( CapCategory( X ) ), CapCategory( f ) ) or
       not IsEqualForObjects( UnderlyingCell( X ), Source( f ) ) or
       not IsEqualForObjects( UnderlyingCell( Y ), Target( f ) ) then
        Error( "incompatible representative of a stable morphism" );
    fi;
    return MorphismConstructor( CapCategory( X ), X, f, Y );
end );

InstallMethod( StableCategoryMorphism, [ IsStableCategory, IsCapCategoryMorphism ],
  { S, f } -> StableCategoryMorphism( StableCategoryObject( S, Source( f ) ), f,
                                    StableCategoryObject( S, Target( f ) ) ) );

InstallOtherMethod( \/, [ IsCapCategoryObject, IsStableCategory ],
  { X, S } -> StableCategoryObject( S, X ) );
InstallOtherMethod( \/, [ IsCapCategoryMorphism, IsStableCategory ],
  { f, S } -> StableCategoryMorphism( S, f ) );

BindGlobal( "STABLE_CATEGORIES_QUOTIENT", function ( C, test )
    local S;
    if not IsFinalized( C ) or not HasIsAdditiveCategory( C ) or not IsAdditiveCategory( C ) then
        Error( "expected a finalized additive category" );
    fi;
    S := QuotientCategory( rec(
        underlying_category := C,
        name := Concatenation( "StableCategory( ", Name( C ), " )" ),
        category_filter := IsStableCategory,
        category_object_filter := IsStableCategoryObject,
        category_morphism_filter := IsStableCategoryMorphism,
        congruence_func := test,
        nr_arguments_of_congruence_func := 1
    ) : FinalizeCategory := false );
    SetCongruencyTestFunction( S, test );
    AddIsZeroForMorphisms( S, { cat, f } -> test( UnderlyingCell( f ) ) );
    return S;
end );

InstallMethod( StableCategory, [ IsCapCategory, IsFunction ],
  function ( C, test )
    local S;
    S := STABLE_CATEGORIES_QUOTIENT( C, test );
    Finalize( S );
    return S;
end );

InstallMethod( StableHomRelation, [ IsStableCategoryObject, IsStableCategoryObject ],
  function ( X, Y )
    local S;
    S := CapCategory( X );
    if not IsIdenticalObj( S, CapCategory( Y ) ) then
        Error( "expected objects of the same stable category" );
    fi;
    if not HasStableHomRelationFunction( S ) then
        Error( "no induced Hom structure is installed on this stable category" );
    fi;
    return StableHomRelationFunction( S )( UnderlyingCell( X ), UnderlyingCell( Y ) );
end );

InstallMethod( StableHomProjection, [ IsStableCategoryObject, IsStableCategoryObject ],
    { X, Y } -> CokernelProjection( StableHomRelation( X, Y ) ) );

# Saleh, Chapter 4. The distinguished object must be a projective
# generator. Faithfulness of Hom(1,-) is a hypothesis on the input.
BindGlobal( "STABLE_CATEGORIES_ADD_HOM", function ( S, relation )
    local C, H, lift;
    C := AmbientCategory( S );
    if not HasRangeCategoryOfHomomorphismStructure( C ) then
        return;
    fi;
    H := RangeCategoryOfHomomorphismStructure( C );
    if not ( HasIsAbelianCategory( H ) and IsAbelianCategory( H ) and
             ForAll( [ "CokernelObject", "CokernelProjection", "CokernelProjectionWithGivenCokernelObject",
                       "CokernelColiftWithGivenCokernelObject", "PreCompose" ],
                 op -> CanCompute( H, op ) ) and
             CanCompute( C, "DistinguishedObjectOfHomomorphismStructure" ) and
             CanCompute( C, "HomomorphismStructureOnMorphisms" ) and
             CanCompute( C, "InterpretMorphismAsMorphismFromDistinguishedObjectToHomomorphismStructure" ) and
             CanCompute( C, "InterpretMorphismFromDistinguishedObjectToHomomorphismStructureAsMorphism" ) ) then
        return;
    fi;
    if not ( CanCompute( H, "IsProjective" ) and IsProjective( DistinguishedObjectOfHomomorphismStructure( C ) ) ) then
        return;
    fi;
    if CanCompute( H, "ProjectiveLift" ) then
        lift := ProjectiveLift;
    elif CanCompute( H, "Lift" ) then
        lift := Lift;
    else
        return;
    fi;
    SetStableHomRelationFunction( S, relation );
    SetRangeCategoryOfHomomorphismStructure( S, H );
    AddDistinguishedObjectOfHomomorphismStructure( S, cat -> DistinguishedObjectOfHomomorphismStructure( C ) );
    AddHomomorphismStructureOnObjects( S, { cat, X, Y } -> CokernelObject( StableHomRelation( X, Y ) ) );
    AddHomomorphismStructureOnMorphismsWithGivenObjects( S, function ( cat, U, f, g, V )
        local m, q;
        m := HomomorphismStructureOnMorphisms( UnderlyingCell( f ), UnderlyingCell( g ) );
        q := CokernelProjectionWithGivenCokernelObject( StableHomRelation( Source( f ), Target( g ) ), V );
        return CokernelColiftWithGivenCokernelObject( StableHomRelation( Target( f ), Source( g ) ),
            V, PreCompose( m, q ), U );
    end );
    AddInterpretMorphismAsMorphismFromDistinguishedObjectToHomomorphismStructure( S,
      function ( cat, f )
        local v;
        v := InterpretMorphismAsMorphismFromDistinguishedObjectToHomomorphismStructure( UnderlyingCell( f ) );
        return PreCompose( v, StableHomProjection( Source( f ), Target( f ) ) );
    end );
    AddInterpretMorphismFromDistinguishedObjectToHomomorphismStructureAsMorphism( S,
      function ( cat, X, Y, v )
        local w;
        w := lift( v, StableHomProjection( X, Y ) );
        return StableCategoryMorphism( X, InterpretMorphismFromDistinguishedObjectToHomomorphismStructureAsMorphism(
            UnderlyingCell( X ), UnderlyingCell( Y ), w ), Y );
    end );
end );

BindGlobal( "STABLE_CATEGORIES_BY_LIFTING", function ( C, approximation, predicate )
    local S;
    S := STABLE_CATEGORIES_QUOTIENT( C, predicate );
    STABLE_CATEGORIES_ADD_HOM( S, { X, Y } -> HomomorphismStructureOnMorphisms( IdentityMorphism( X ), approximation( Y ) ) );
    Finalize( S );
    return S;
end );

InstallMethod( StableCategoryByClassOfLiftingObjects, [ IsCapCategory ],
  function ( C )
    if not CanCompute( C, "MorphismFromLiftingObject" ) or not CanCompute( C, "IsLiftableAlongMorphismFromLiftingObject" ) then
        Error( "the lifting system requires MorphismFromLiftingObject and IsLiftableAlongMorphismFromLiftingObject" );
    fi;
    return STABLE_CATEGORIES_BY_LIFTING( C, MorphismFromLiftingObject, IsLiftableAlongMorphismFromLiftingObject );
end );

InstallMethod( StableCategoryByClassOfLiftingObjects, [ IsCapCategory, IsFunction ],
    { C, approximation } -> STABLE_CATEGORIES_BY_LIFTING( C, approximation, f -> IsLiftable( f, approximation( Target( f ) ) ) ) );

BindGlobal( "STABLE_CATEGORIES_BY_COLIFTING", function ( C, approximation, predicate )
    local S;
    S := STABLE_CATEGORIES_QUOTIENT( C, predicate );
    STABLE_CATEGORIES_ADD_HOM( S, { X, Y } -> HomomorphismStructureOnMorphisms( approximation( X ), IdentityMorphism( Y ) ) );
    Finalize( S );
    return S;
end );

InstallMethod( StableCategoryByClassOfColiftingObjects, [ IsCapCategory ],
  function ( C )
    if not CanCompute( C, "MorphismToColiftingObject" ) or not CanCompute( C, "IsColiftableAlongMorphismToColiftingObject" ) then
        Error( "the colifting system requires MorphismToColiftingObject and IsColiftableAlongMorphismToColiftingObject" );
    fi;
    return STABLE_CATEGORIES_BY_COLIFTING( C, MorphismToColiftingObject, IsColiftableAlongMorphismToColiftingObject );
end );

InstallMethod( StableCategoryByClassOfColiftingObjects, [ IsCapCategory, IsFunction ],
    { C, approximation } -> STABLE_CATEGORIES_BY_COLIFTING( C, approximation, f -> IsColiftable( approximation( Source( f ) ), f ) ) );

# The two entry points share the triangulated construction. The compatibility
# adapter leaves the original finalized category untouched.
BindGlobal( "STABLE_CATEGORIES_FROM_FROBENIUS_DATA", function ( C, i, p, E )
    local S, span;
    S := STABLE_CATEGORIES_QUOTIENT( C, E.isZero );
    STABLE_CATEGORIES_ADD_HOM( S, { X, Y } -> HomomorphismStructureOnMorphisms( IdentityMorphism( X ), p( Y ) ) );
    SetIsTriangulatedCategory( S, true );
    AddShiftOfObjectByInteger( S, function ( cat, X, n )
        local step;
        for step in [ 1 .. AbsInt( n ) ] do
            if n > 0 then
                X := ShiftOfObject( X );
            else
                X := InverseShiftOfObject( X );
            fi;
        od;
        return X;
    end );
    AddShiftOfMorphismByIntegerWithGivenObjects( S, function ( cat, X, f, n, Y )
        local step;
        for step in [ 1 .. AbsInt( n ) ] do
            if n > 0 then
                f := ShiftOfMorphism( f );
            else
                f := InverseShiftOfMorphism( f );
            fi;
        od;
        return StableCategoryMorphism( X, UnderlyingCell( f ), Y );
    end );

    # Compare the two conflations with common kernel Omega X.
    AddUnitOfShiftAdjunctionWithGivenObject( S, function ( cat, X, Y )
        local e, k, j;
        e := p( UnderlyingCell( X ) );
        k := E.ExactKernelEmbedding( e );
        j := i( Source( k ) );
        return StableCategoryMorphism( X, E.ColiftAlongDeflation( e, PreCompose( E.ExactInjectiveColift( k, j ), E.ExactCokernelProjection( j ) ) ), Y );
    end );
    AddInverseOfUnitOfShiftAdjunctionWithGivenObject( S, function ( cat, X, Y )
        local e, k, j;
        e := p( UnderlyingCell( X ) );
        k := E.ExactKernelEmbedding( e );
        j := i( Source( k ) );
        return StableCategoryMorphism( Y, E.ExactCokernelColift( j, PreCompose( E.ExactInjectiveColift( j, k ), e ) ), X );
    end );

    # Dually compare the two conflations with common cokernel Sigma X.
    AddCounitOfShiftAdjunctionWithGivenObject( S, function ( cat, X, Y )
        local j, q, e;
        j := i( UnderlyingCell( X ) );
        q := E.ExactCokernelProjection( j );
        e := p( Target( q ) );
        return StableCategoryMorphism( Y, E.LiftAlongInflation( j, PreCompose( E.ExactKernelEmbedding( e ), E.ExactProjectiveLift( e, q ) ) ), X );
    end );
    AddInverseOfCounitOfShiftAdjunctionWithGivenObject( S, function ( cat, X, Y )
        local j, q, e;
        j := i( UnderlyingCell( X ) );
        q := E.ExactCokernelProjection( j );
        e := p( Target( q ) );
        return StableCategoryMorphism( X, E.ExactKernelLift( e, PreCompose( j, E.ExactProjectiveLift( q, e ) ) ), Y );
    end );


    AddShiftOfObject( S, { cat, X } -> E.ExactCokernelObject( i( UnderlyingCell( X ) ) ) / cat );
    AddInverseShiftOfObject( S, { cat, X } -> E.ExactKernelObject( p( UnderlyingCell( X ) ) ) / cat );

    AddShiftOfMorphismWithGivenObjects( S, function ( cat, X, f, Y )
        local a, b, u;
        f := UnderlyingCell( f );
        a := i( Source( f ) );
        b := i( Target( f ) );
        u := E.ExactInjectiveColift( a, PreCompose( f, b ) );
        return StableCategoryMorphism( X, E.ExactCokernelColift( a, PreCompose( u, E.ExactCokernelProjection( b ) ) ), Y );
    end );
    AddInverseShiftOfMorphismWithGivenObjects( S, function ( cat, X, f, Y )
        local a, b, u;
        f := UnderlyingCell( f );
        a := p( Source( f ) );
        b := p( Target( f ) );
        u := E.ExactProjectiveLift( PreCompose( a, f ), b );
        return StableCategoryMorphism( X, E.ExactKernelLift( b, PreCompose( E.ExactKernelEmbedding( a ), u ) ), Y );
    end );

    # The pushout identifies i_X(x) with f(x).
    span := f -> [ i( Source( UnderlyingCell( f ) ) ), UnderlyingCell( f ) ];
    AddStandardConeObject( S, { cat, f } -> E.Pushout( span( f ) ) / cat );
    AddMorphismIntoStandardConeObjectWithGivenStandardConeObject( S,
      { cat, f, Z } -> StableCategoryMorphism( Target( f ), E.InjectionOfCofactorOfPushout( span( f ), 2 ), Z ) );
    AddMorphismFromStandardConeObjectWithGivenObjects( S, function ( cat, Z, f, X )
        local d, q;
        d := span( f );
        q := E.ExactCokernelProjection( d[1] );
        return StableCategoryMorphism( Z, E.UniversalMorphismFromPushout( d,
            [ q, ZeroMorphism( Target( d[2] ), Target( q ) ) ] ), X );
    end );
    # A square need only commute modulo projectives. Extend its defect
    # across the inflation so the corrected square commutes in C.
    AddMorphismBetweenStandardConeObjectsWithGivenObjects( S, function ( cat, Z, square, W )
        local d, e, u, v, defect, correction, extension, j, l, m;
        d := span( square[1] );
        e := span( square[4] );
        u := UnderlyingCell( square[2] );
        v := UnderlyingCell( square[3] );
        defect := PreCompose( d[2], v ) - PreCompose( u, e[2] );
        correction := E.extendZero( defect );
        extension := E.ExactInjectiveColift( d[1], PreCompose( u, e[1] ) );
        j := E.InjectionOfCofactorOfPushout( e, 1 );
        l := E.InjectionOfCofactorOfPushout( e, 2 );
        m := PreCompose( extension, j ) + PreCompose( correction, l );
        return StableCategoryMorphism( Z, E.UniversalMorphismFromPushout( d, [ m, PreCompose( v, l ) ] ), W );
    end );
    STABLE_CATEGORIES_ADD_TRIANGLE_WITNESSES( S, i, p, span, E );
    Finalize( S );
    return S;
end );

InstallMethod( UnitOfShiftAdjunction, [ IsStableCategoryObject ],
  X -> UnitOfShiftAdjunctionWithGivenObject( X, ShiftOfObject( InverseShiftOfObject( X ) ) ) );

InstallMethod( InverseOfUnitOfShiftAdjunction, [ IsStableCategoryObject ],
  X -> InverseOfUnitOfShiftAdjunctionWithGivenObject( X, ShiftOfObject( InverseShiftOfObject( X ) ) ) );

InstallMethod( CounitOfShiftAdjunction, [ IsStableCategoryObject ],
  X -> CounitOfShiftAdjunctionWithGivenObject( X, InverseShiftOfObject( ShiftOfObject( X ) ) ) );

InstallMethod( InverseOfCounitOfShiftAdjunction, [ IsStableCategoryObject ],
  X -> InverseOfCounitOfShiftAdjunctionWithGivenObject( X, InverseShiftOfObject( ShiftOfObject( X ) ) ) );

InstallMethod( StableCategoryOfFrobeniusCategory, [ IsCapCategory ],
  function ( C )
    local missing, E, S;
    if not IsFinalized( C ) or not ( HasIsFrobeniusCategory( C ) and IsFrobeniusCategory( C ) ) then
        Error( "expected a finalized Frobenius category" );
    fi;
    missing := Filtered( [
        "InflationIntoSomeExactInjectiveObject", "DeflationFromSomeExactProjectiveObject",
        "ExactKernelEmbedding", "ExactCokernelProjection", "ExactKernelObject", "ExactCokernelObject",
        "ExactKernelLift", "ExactCokernelColift", "LiftAlongInflation", "ColiftAlongDeflation",
        "ExactProjectiveLift", "ExactInjectiveColift", "ExactPushout", "InjectionOfFirstCofactorOfExactPushout",
        "InjectionOfSecondCofactorOfExactPushout", "UniversalMorphismFromExactPushout",
        "IsLiftableAlongDeflationFromSomeExactProjectiveObject", "ColiftAlongInflationIntoSomeExactInjectiveObject",
        "PreInverseForMorphisms", "UniversalMorphismFromDirectSum", "ComponentOfMorphismIntoDirectSum"
    ], name -> not CanCompute( C, name ) );
    if not IsEmpty( missing ) then
        Error( "missing operations for the stable category: ", missing );
    fi;
    E := rec(
        isConflation := IsConflationPair,
        isZero := IsLiftableAlongDeflationFromSomeExactProjectiveObject,
        extendZero := ColiftAlongInflationIntoSomeExactInjectiveObject,
        ExactKernelEmbedding := ExactKernelEmbedding,
        ExactCokernelProjection := ExactCokernelProjection,
        ExactKernelObject := ExactKernelObject,
        ExactCokernelObject := ExactCokernelObject,
        ExactKernelLift := ExactKernelLift,
        ExactCokernelColift := ExactCokernelColift,
        LiftAlongInflation := LiftAlongInflation,
        ColiftAlongDeflation := ColiftAlongDeflation,
        ExactProjectiveLift := ExactProjectiveLift,
        ExactInjectiveColift := ExactInjectiveColift,
        Pushout := d -> ExactPushout( d[1], d[2] ),
        InjectionOfCofactorOfPushout := function ( d, n )
            if n = 1 then
                return InjectionOfFirstCofactorOfExactPushout( d[1], d[2] );
            fi;
            return InjectionOfSecondCofactorOfExactPushout( d[1], d[2] );
        end,
        UniversalMorphismFromPushout := { d, t } -> UniversalMorphismFromExactPushout( d[1], d[2], t[1], t[2] ),
        section := PreInverseForMorphisms
    );
    S := STABLE_CATEGORIES_FROM_FROBENIUS_DATA( C, InflationIntoSomeExactInjectiveObject,
        DeflationFromSomeExactProjectiveObject, E );
    SetIsStableCategoryFromExactStructure( S, true );
    return S;
end );

InstallMethod( StableCategoryOfFrobeniusCategory, [ IsCapCategory, IsFunction, IsFunction ],
  function ( C, i, p )
    return STABLE_CATEGORIES_FROM_FROBENIUS_DATA( C, i, p, rec(
        isZero := f -> IsLiftable( f, p( Target( f ) ) ),
        extendZero := f -> Colift( i( Source( f ) ), f ),
        ExactKernelEmbedding := KernelEmbedding,
        ExactCokernelProjection := CokernelProjection,
        ExactKernelObject := KernelObject,
        ExactCokernelObject := CokernelObject,
        ExactKernelLift := KernelLift,
        ExactCokernelColift := CokernelColift,
        LiftAlongInflation := { j, f } -> Lift( f, j ),
        ColiftAlongDeflation := Colift,
        ExactProjectiveLift := Lift,
        ExactInjectiveColift := Colift,
        Pushout := Pushout,
        InjectionOfCofactorOfPushout := InjectionOfCofactorOfPushout,
        UniversalMorphismFromPushout := UniversalMorphismFromPushout,
        section := e -> Lift( IdentityMorphism( Target( e ) ), e )
    ) );
end );
