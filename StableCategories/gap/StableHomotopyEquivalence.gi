# SPDX-License-Identifier: GPL-2.0-or-later

DeclareAttribute( "StableHomotopyEquivalence", IsStableCategory );
DeclareAttribute( "InverseOfStableHomotopyEquivalence", IsCapFunctor );

InstallMethod( InverseForMorphisms, [ IsCapFunctor and HasInverseOfStableHomotopyEquivalence ],
    InverseOfStableHomotopyEquivalence );

InstallMethod( StableHomotopyEquivalence, [ IsStableCategory and IsStableCategoryFromExactStructure ],
  function ( S )
    local D, K, comparison, make_functor, F, G;

    D := AmbientCategory( S );
    if not ( HasIsDegreewiseSplitExactCategory( D ) and IsDegreewiseSplitExactCategory( D ) ) then
        Error( "expected the degreewise split exact structure on cochain complexes" );
    fi;
    K := HomotopyCategoryByCochains( UnderlyingCategory( D ) );
    if not IsIdenticalObj( AmbientCategory( K ), D ) then
        Error( "the two quotients must have the same ambient category" );
    fi;

    # The degreewise split projection r has kernel i. Descend r and
    # the cokernel projection along each other to obtain inverse maps.
    comparison := function ( X, W, reverse )
        local i, r;
        i := InflationIntoSomeExactInjectiveObject( X );
        r := CreateComplexMorphism( D, Target( i ),
            n -> UniversalMorphismFromDirectSum( [ IdentityMorphism( X[n+1] ), -(X^n) ] ), W );
        if reverse then
            return ColiftAlongDeflation( r, ExactCokernelProjection( i ) );
        fi;
        return ExactCokernelColift( i, r );
    end;

    make_functor := function ( name, A, B, reverse )
        local H;
        H := CapFunctor( name, A, B );
        AddObjectFunction( H, X -> UnderlyingCell( X ) / B );
        AddMorphismFunction( H, { s, f, t } -> MorphismConstructor( B, s, UnderlyingCell( f ), t ) );
        SetShiftComparisonByComponents( H, function ( s, X, t )
            local W;
            if reverse then
                W := UnderlyingCell( s );
            else
                W := UnderlyingCell( t );
            fi;
            return MorphismConstructor( B, s, comparison( UnderlyingCell( X ), W, reverse ), t );
        end );
        return H;
    end;

    F := make_functor( "From stable cochains to the homotopy category", S, K, false );
    G := make_functor( "From the homotopy category to stable cochains", K, S, true );
    SetInverseOfStableHomotopyEquivalence( F, G );
    SetInverseOfStableHomotopyEquivalence( G, F );
    return F;
end );
