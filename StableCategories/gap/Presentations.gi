# SPDX-License-Identifier: GPL-2.0-or-later
# The vertices are ordered as in the diagrams. The quiver arrows point
# backwards because PreSheaves is contravariant.

DeclareAttribute( "FreydPresentationCategory", IsCapCategory );
DeclareAttribute( "AdelmanPresentationCategory", IsCapCategory );
DeclareOperation( "FreydCategoryAsStableCategory", [ IsCapCategory, IsString ] );
DeclareOperation( "AdelmanCategoryAsStableCategory", [ IsCapCategory, IsString ] );
DeclareAttribute( "FreydCategoryAsStableCategory", IsCapCategory );
DeclareAttribute( "AdelmanCategoryAsStableCategory", IsCapCategory );
DeclareProperty( "IsStableFreydModel", IsStableCategory );
DeclareProperty( "IsStableAdelmanModel", IsStableCategory );
DeclareAttribute( "StableFreydEquivalence", IsStableCategory );
DeclareAttribute( "StableAdelmanEquivalence", IsStableCategory );
DeclareAttribute( "InverseOfStablePresentationEquivalence", IsCapFunctor );

InstallMethod( InverseForMorphisms, [ IsCapFunctor and HasInverseOfStablePresentationEquivalence ],
    InverseOfStablePresentationEquivalence );

BindGlobal( "STABLE_CATEGORIES_ARROW", function ( C, a )
    return CreatePreSheafByValues( C, Pair( [ Source( a ), Target( a ) ], [ a ] ) );
end );

BindGlobal( "STABLE_CATEGORIES_PAIR", function ( C, a, b )
    return CreatePreSheafByValues( C, Pair( [ Source( a ), Target( a ), Target( b ) ], [ a, b ] ) );
end );

BindGlobal( "STABLE_CATEGORIES_FREYD_KERNEL", function ( b )
    if CanCompute( CapCategory( b ), "KernelEmbedding" ) then
        return KernelEmbedding( b );
    fi;
    return WeakKernelEmbedding( b );
end );

InstallMethod( FreydPresentationCategory, [ IsCapCategory ],
  function ( V )
    local C, is_split, zero_test;
    C := PreSheaves( PathCategory( FinQuiver( "stableFreyd(r,m)[a:m->r]" ) ), V : FinalizeCategory := false );
    AddMorphismToColiftingObject( C, function ( cat, X )
        local a, id, i, Y;
        a := ValuesOfPreSheaf( X )[2][1];
        id := IdentityMorphism( Target( a ) );
        i := InjectionOfCofactorOfDirectSum( [ Source( a ), Target( a ) ], 1 );
        Y := STABLE_CATEGORIES_ARROW( cat, UniversalMorphismFromDirectSum( [ a, id ] ) );
        return CreatePreSheafMorphismByValues( cat, X, [ i, id ], Y );
    end );

    # The distinguished objects on both sides are the split epimorphisms.
    is_split := { cat, X } -> IsSplitEpimorphism( ValuesOfPreSheaf( X )[2][1] );
    if CanCompute( V, "IsSplitEpimorphism" ) then
        AddIsColiftingObject( C, is_split );
    fi;

    # For a square (u,v): a -> b, both factorizations reduce to v = w b.
    # This also works when arbitrary lifts of presheaves are unavailable.
    zero_test := { cat, f } -> IsLiftable( ValuesOnAllObjects( f )[2], ValuesOfPreSheaf( Target( f ) )[2][1] );
    if CanCompute( V, "IsLiftable" ) then
        AddIsColiftableAlongMorphismToColiftingObject( C, zero_test );
    fi;
    if CanCompute( V, "Lift" ) then
        AddWitnessForBeingColiftableAlongMorphismToColiftingObject( C, function ( cat, f )
            local uv, b, w;
            uv := ValuesOnAllObjects( f );
            b := ValuesOfPreSheaf( Target( f ) )[2][1];
            w := Lift( uv[2], b );
            return CreatePreSheafMorphismByValues( cat, ColiftingObject( Source( f ) ),
                [ UniversalMorphismFromDirectSum( [ uv[1], w ] ), uv[2] ], Target( f ) );
        end );
    fi;

    if CanCompute( V, "KernelEmbedding" ) or CanCompute( V, "WeakKernelEmbedding" ) then
        if CanCompute( V, "IsSplitEpimorphism" ) then
            AddIsLiftingObject( C, is_split );
        fi;
        AddMorphismFromLiftingObject( C, function ( cat, X )
            local a, j, r, Y;
            a := ValuesOfPreSheaf( X )[2][1];
            # Only existence of a factorization of u-aw is needed.
            j := STABLE_CATEGORIES_FREYD_KERNEL( a );
            r := ProjectionInFactorOfDirectSum( [ Source( a ), Source( j ) ], 1 );
            Y := STABLE_CATEGORIES_ARROW( cat, r );
            return CreatePreSheafMorphismByValues( cat, Y,
                [ UniversalMorphismFromDirectSum( [ IdentityMorphism( Source( a ) ), j ] ), a ], X );
        end );
        if CanCompute( V, "IsLiftable" ) then
            AddIsLiftableAlongMorphismFromLiftingObject( C, zero_test );
        fi;
        if CanCompute( V, "Lift" ) then
            AddWitnessForBeingLiftableAlongMorphismFromLiftingObject( C, function ( cat, f )
                local a, b, uv, w, aw, t;
                a := ValuesOfPreSheaf( Source( f ) )[2][1];
                b := ValuesOfPreSheaf( Target( f ) )[2][1];
                uv := ValuesOnAllObjects( f );
                w := Lift( uv[2], b );
                aw := PreCompose( a, w );
                # (u - aw) b = 0, so a weak kernel suffices.
                t := Lift( uv[1] - aw, STABLE_CATEGORIES_FREYD_KERNEL( b ) );
                return CreatePreSheafMorphismByValues( cat, Source( f ),
                    [ UniversalMorphismIntoDirectSum( [ aw, t ] ), w ], LiftingObject( Target( f ) ) );
            end );
        fi;
    fi;
    Finalize( C );
    return C;
end );

InstallMethod( AdelmanPresentationCategory, [ IsCapCategory ],
  function ( V )
    local C;
    C := PreSheaves( PathCategory( FinQuiver( "stableAdelman(r,m,n)[a:m->r,b:n->m]" ) ), V : FinalizeCategory := false );

    # X = (R --a--> M --b--> N). Keep both copies of N so that
    # a factorization can use w-yd and yd separately even when ab <> 0.
    AddMorphismToColiftingObject( C, function ( cat, X )
        local d, a, b, R, M, N, i, v, r, s, Y, j;
        d := ValuesOfPreSheaf( X )[2];
        a := d[1];
        b := d[2];
        R := Source( a );
        M := Target( a );
        N := Target( b );
        i := InjectionOfCofactorOfDirectSum( [ R, M ], 1 );
        v := UniversalMorphismIntoDirectSum( [ IdentityMorphism( M ), b ] );
        r := UniversalMorphismFromDirectSum( [ PreCompose( a, v ),
            InjectionOfCofactorOfDirectSum( [ M, N ], 1 ) ] );
        j := UniversalMorphismIntoDirectSum( [ IdentityMorphism( N ), IdentityMorphism( N ) ] );
        s := DirectSumFunctorial( [ b, IdentityMorphism( N ) ] );
        Y := STABLE_CATEGORIES_PAIR( cat, r, s );
        return CreatePreSheafMorphismByValues( cat, X, [ i, v, j ], Y );
    end );

    # Dually, the two copies of R accommodate ax and u-ax.
    AddMorphismFromLiftingObject( C, function ( cat, X )
        local d, a, b, R, M, N, p, v, r, s, Y, j;
        d := ValuesOfPreSheaf( X )[2];
        a := d[1];
        b := d[2];
        R := Source( a );
        M := Target( a );
        N := Target( b );
        p := ProjectionInFactorOfDirectSum( [ N, M ], 1 );
        v := UniversalMorphismFromDirectSum( [ a, IdentityMorphism( M ) ] );
        j := UniversalMorphismFromDirectSum( [ IdentityMorphism( R ), IdentityMorphism( R ) ] );
        r := DirectSumFunctorial( [ IdentityMorphism( R ), a ] );
        s := UniversalMorphismIntoDirectSum( [ PreCompose( v, b ),
            ProjectionInFactorOfDirectSum( [ R, M ], 2 ) ] );
        Y := STABLE_CATEGORIES_PAIR( cat, r, s );
        return CreatePreSheafMorphismByValues( cat, Y, [ j, v, p ], X );
    end );
    Finalize( C );
    return C;
end );

BindGlobal( "STABLE_CATEGORIES_PRESENTATION_QUOTIENT", function ( C, side )
    if side = "colifting" then
        return StableCategoryByClassOfColiftingObjects( C );
    elif side = "lifting" then
        return StableCategoryByClassOfLiftingObjects( C );
    fi;
    Error( "expected lifting or colifting" );
end );

InstallMethod( FreydCategoryAsStableCategory, [ IsCapCategory, IsString ],
  function ( V, side )
    local S;
    if side = "lifting" and not ( CanCompute( V, "KernelEmbedding" ) or CanCompute( V, "WeakKernelEmbedding" ) ) then
        Error( "the right approximation for Freyd presentations requires weak kernels" );
    fi;
    S := STABLE_CATEGORIES_PRESENTATION_QUOTIENT( FreydPresentationCategory( V ), side );
    SetIsStableFreydModel( S, true );
    return S;
end );

InstallMethod( AdelmanCategoryAsStableCategory, [ IsCapCategory, IsString ],
  function ( V, side )
    local S;
    S := STABLE_CATEGORIES_PRESENTATION_QUOTIENT( AdelmanPresentationCategory( V ), side );
    SetIsStableAdelmanModel( S, true );
    return S;
end );

InstallMethod( FreydCategoryAsStableCategory, [ IsCapCategory ],
    V -> FreydCategoryAsStableCategory( V, "colifting" ) );
InstallMethod( AdelmanCategoryAsStableCategory, [ IsCapCategory ],
    V -> AdelmanCategoryAsStableCategory( V, "colifting" ) );

BindGlobal( "STABLE_CATEGORIES_PRESENTATION_EQUIVALENCE", function ( S, D, object, morphism, diagram, components )
    local C, F, G;
    C := AmbientCategory( S );
    F := CapFunctor( Concatenation( "From stable diagrams to ", Name( D ) ), S, D );
    AddObjectFunction( F, X -> object( ValuesOfPreSheaf( UnderlyingCell( X ) )[2] ) );
    AddMorphismFunction( F, { X, f, Y } -> morphism( X, ValuesOnAllObjects( UnderlyingCell( f ) )[2], Y ) );
    G := CapFunctor( Concatenation( "To stable diagrams from ", Name( D ) ), D, S );
    AddObjectFunction( G, X -> diagram( C, X ) / S );
    AddMorphismFunction( G, { X, f, Y } -> StableCategoryMorphism( X,
        CreatePreSheafMorphismByValues( C, UnderlyingCell( X ), components( f ), UnderlyingCell( Y ) ), Y ) );
    SetInverseOfStablePresentationEquivalence( F, G );
    SetInverseOfStablePresentationEquivalence( G, F );
    return F;
end );

InstallMethod( StableFreydEquivalence, [ IsStableCategory and IsStableFreydModel ],
    S -> STABLE_CATEGORIES_PRESENTATION_EQUIVALENCE( S, FreydCategory( Target( AmbientCategory( S ) ) ),
        d -> FreydCategoryObject( d[1] ), FreydCategoryMorphism,
        { C, X } -> STABLE_CATEGORIES_ARROW( C, RelationMorphism( X ) ),
        f -> [ MorphismWitness( f ), UnderlyingMorphism( f ) ] ) );

InstallMethod( StableAdelmanEquivalence, [ IsStableCategory and IsStableAdelmanModel ],
    S -> STABLE_CATEGORIES_PRESENTATION_EQUIVALENCE( S, AdelmanCategory( Target( AmbientCategory( S ) ) ),
        d -> AdelmanCategoryObject( d[1], d[2] ), AdelmanCategoryMorphism,
        { C, X } -> STABLE_CATEGORIES_PAIR( C, RelationMorphism( X ), CorelationMorphism( X ) ),
        f -> [ RelationWitness( f ), UnderlyingMorphism( f ), CorelationWitness( f ) ] ) );
