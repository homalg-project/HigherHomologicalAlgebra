# SPDX-License-Identifier: GPL-2.0-or-later

BindGlobal( "STABLE_CATEGORIES_ADD_EXACT_STRUCTURE", function ( C, inflation, deflation )
    if IsFinalized( C ) or ( HasIsExactCategory( C ) and IsExactCategory( C ) ) then
        Error( "choose one exact structure before finalization" );
    fi;
    if not ( HasIsAdditiveCategory( C ) and IsAdditiveCategory( C ) ) then
        Error( "expected an additive category" );
    fi;
    SetIsExactCategory( C, true );
    AddIsInflation( C, { cat, a } -> inflation( cat, a ) );
    AddIsDeflation( C, { cat, a } -> deflation( cat, a ) );
    AddExactKernelEmbedding( C, { cat, a } -> KernelEmbedding( cat, a ) );
    AddExactCokernelProjection( C, { cat, a } -> CokernelProjection( cat, a ) );
end );

InstallMethod( AddExactStructureFromAbelianCategory, [ IsCapCategory ],
  function ( C )
    if not ( HasIsAbelianCategory( C ) and IsAbelianCategory( C ) ) then
        Error( "expected an abelian category" );
    fi;
    STABLE_CATEGORIES_ADD_EXACT_STRUCTURE( C, IsMonomorphism, IsEpimorphism );
end );

InstallMethod( AddFrobeniusStructure, [ IsCapCategory, IsFunction, IsFunction ],
  function ( C, i, p )
    if IsFinalized( C ) or not ( HasIsExactCategory( C ) and IsExactCategory( C ) ) or
       ( HasIsFrobeniusCategory( C ) and IsFrobeniusCategory( C ) ) then
        Error( "choose a Frobenius structure once on an unfinalized exact category" );
    fi;
    SetIsFrobeniusCategory( C, true );
    AddInflationIntoSomeExactInjectiveObject( C, { cat, X } -> i( X ) );
    AddDeflationFromSomeExactProjectiveObject( C, { cat, X } -> p( X ) );
end );

InstallMethod( AddSplitExactStructure, [ IsCapCategory ],
  function ( C )
    STABLE_CATEGORIES_ADD_EXACT_STRUCTURE( C, IsSplitMonomorphism, IsSplitEpimorphism );
    AddFrobeniusStructure( C, IdentityMorphism, IdentityMorphism );
    AddIsExactProjectiveObject( C, { cat, X } -> true );
    AddIsExactInjectiveObject( C, { cat, X } -> true );
    AddIsLiftableAlongDeflationFromSomeExactProjectiveObject( C, { cat, f } -> true );
    AddIsColiftableAlongInflationIntoSomeExactInjectiveObject( C, { cat, f } -> true );
    AddColiftAlongInflationIntoSomeExactInjectiveObject( C, { cat, f } -> f );
    AddLiftAlongDeflationFromSomeExactProjectiveObject( C, { cat, f } -> f );
    AddExactProjectiveLift( C, { cat, f, e } -> PreCompose( cat, f, PreInverseForMorphisms( cat, e ) ) );
    AddExactInjectiveColift( C, { cat, j, f } -> PreCompose( cat, PostInverseForMorphisms( cat, j ), f ) );
end );

AddDerivationToCAP( ExactKernelObject, "ExactKernelObject using ExactKernelEmbedding",
    [ [ ExactKernelEmbedding, 1 ] ],
    { C, e } -> Source( ExactKernelEmbedding( C, e ) )
    : CategoryFilter := IsExactCategory );

AddDerivationToCAP( ExactCokernelObject, "ExactCokernelObject using ExactCokernelProjection",
    [ [ ExactCokernelProjection, 1 ] ],
    { C, j } -> Target( ExactCokernelProjection( C, j ) )
    : CategoryFilter := IsExactCategory );

AddDerivationToCAP( LiftAlongInflation, "LiftAlongInflation using LiftAlongMonomorphism",
    [ [ LiftAlongMonomorphism, 1 ] ],
    { C, j, f } -> LiftAlongMonomorphism( C, j, f )
    : CategoryFilter := IsExactCategory );

AddDerivationToCAP( ColiftAlongDeflation, "ColiftAlongDeflation using ColiftAlongEpimorphism",
    [ [ ColiftAlongEpimorphism, 1 ] ],
    { C, e, f } -> ColiftAlongEpimorphism( C, e, f )
    : CategoryFilter := IsExactCategory );

AddDerivationToCAP( ExactKernelLift, "ExactKernelLift using LiftAlongInflation",
    [ [ LiftAlongInflation, 1 ], [ ExactKernelEmbedding, 1 ] ],
    { C, e, f } -> LiftAlongInflation( C, ExactKernelEmbedding( C, e ), f )
    : CategoryFilter := IsExactCategory );

AddDerivationToCAP( ExactCokernelColift, "ExactCokernelColift using ColiftAlongDeflation",
    [ [ ColiftAlongDeflation, 1 ], [ ExactCokernelProjection, 1 ] ],
    { C, j, f } -> ColiftAlongDeflation( C, ExactCokernelProjection( C, j ), f )
    : CategoryFilter := IsExactCategory );

AddDerivationToCAP( IsExactProjectiveObject, "IsExactProjectiveObject using IsSplitEpimorphism",
    [ [ IsSplitEpimorphism, 1 ], [ DeflationFromSomeExactProjectiveObject, 1 ] ],
    { C, X } -> IsSplitEpimorphism( C, DeflationFromSomeExactProjectiveObject( C, X ) )
    : CategoryFilter := IsExactCategory );

AddDerivationToCAP( IsExactInjectiveObject, "IsExactInjectiveObject using IsSplitMonomorphism",
    [ [ IsSplitMonomorphism, 1 ], [ InflationIntoSomeExactInjectiveObject, 1 ] ],
    { C, X } -> IsSplitMonomorphism( C, InflationIntoSomeExactInjectiveObject( C, X ) )
    : CategoryFilter := IsExactCategory );

AddDerivationToCAP( ExactProjectiveLift, "ExactProjectiveLift using Lift",
    [ [ Lift, 1 ] ],
    { C, f, e } -> Lift( C, f, e )
    : CategoryFilter := IsExactCategory );

AddDerivationToCAP( ExactInjectiveColift, "ExactInjectiveColift using Colift",
    [ [ Colift, 1 ] ],
    { C, j, f } -> Colift( C, j, f )
    : CategoryFilter := IsExactCategory );

AddDerivationToCAP( IsLiftableAlongDeflationFromSomeExactProjectiveObject, "IsLiftableAlongDeflationFromSomeExactProjectiveObject using IsLiftable",
    [ [ IsLiftable, 1 ], [ DeflationFromSomeExactProjectiveObject, 1 ] ],
    { C, f } -> IsLiftable( C, f, DeflationFromSomeExactProjectiveObject( C, Target( f ) ) )
    : CategoryFilter := IsExactCategory );

AddDerivationToCAP( IsColiftableAlongInflationIntoSomeExactInjectiveObject, "IsColiftableAlongInflationIntoSomeExactInjectiveObject using IsColiftable",
    [ [ IsColiftable, 1 ], [ InflationIntoSomeExactInjectiveObject, 1 ] ],
    { C, f } -> IsColiftable( C, InflationIntoSomeExactInjectiveObject( C, Source( f ) ), f )
    : CategoryFilter := IsExactCategory );

AddDerivationToCAP( LiftAlongDeflationFromSomeExactProjectiveObject, "LiftAlongDeflationFromSomeExactProjectiveObject using Lift",
    [ [ Lift, 1 ], [ DeflationFromSomeExactProjectiveObject, 1 ] ],
    { C, f } -> Lift( C, f, DeflationFromSomeExactProjectiveObject( C, Target( f ) ) )
    : CategoryFilter := IsExactCategory );

AddDerivationToCAP( ColiftAlongInflationIntoSomeExactInjectiveObject, "ColiftAlongInflationIntoSomeExactInjectiveObject using Colift",
    [ [ Colift, 1 ], [ InflationIntoSomeExactInjectiveObject, 1 ] ],
    { C, f } -> Colift( C, InflationIntoSomeExactInjectiveObject( C, Source( f ) ), f )
    : CategoryFilter := IsExactCategory );

AddDerivationToCAP( IsConflationPair, "Compare with the chosen kernel of the deflation",
    [ [ IsEqualForObjects, 1 ], [ IsInflation, 1 ], [ IsDeflation, 1 ], [ IsZeroForMorphisms, 1 ], [ PreCompose, 1 ], [ IsIsomorphism, 1 ], [ ExactKernelLift, 1 ] ],
    { C, j, e } -> IsEqualForObjects( C, Target( j ), Source( e ) ) and IsInflation( C, j ) and IsDeflation( C, e )
        and IsZeroForMorphisms( C, PreCompose( C, j, e ) ) and IsIsomorphism( C, ExactKernelLift( C, e, j ) )
    : CategoryFilter := IsExactCategory );

# Use the admissible cokernel of (a,-b).
AddDerivationToCAP( ExactPushout, "ExactPushout via ExactCokernelObject",
    [ [ ExactCokernelObject, 1 ], [ UniversalMorphismIntoDirectSum, 1 ], [ AdditiveInverseForMorphisms, 1 ] ],
    { C, a, b } -> ExactCokernelObject( C,
        UniversalMorphismIntoDirectSum( C, [ Target( a ), Target( b ) ], Source( a ),
            [ a, AdditiveInverseForMorphisms( C, b ) ] ) )
    : CategoryFilter := IsExactCategory );

AddDerivationToCAP( InjectionOfFirstCofactorOfExactPushout, "First leg via the admissible cokernel",
    [ [ PreCompose, 1 ], [ InjectionOfCofactorOfDirectSum, 1 ], [ ExactCokernelProjection, 1 ], [ UniversalMorphismIntoDirectSum, 1 ], [ AdditiveInverseForMorphisms, 1 ] ],
    { C, a, b } -> PreCompose( C,
        InjectionOfCofactorOfDirectSum( C, [ Target( a ), Target( b ) ], 1 ),
        ExactCokernelProjection( C, UniversalMorphismIntoDirectSum( C, [ Target( a ), Target( b ) ], Source( a ),
            [ a, AdditiveInverseForMorphisms( C, b ) ] ) ) )
    : CategoryFilter := IsExactCategory );

AddDerivationToCAP( InjectionOfSecondCofactorOfExactPushout, "Second leg via the admissible cokernel",
    [ [ PreCompose, 1 ], [ InjectionOfCofactorOfDirectSum, 1 ], [ ExactCokernelProjection, 1 ], [ UniversalMorphismIntoDirectSum, 1 ], [ AdditiveInverseForMorphisms, 1 ] ],
    { C, a, b } -> PreCompose( C,
        InjectionOfCofactorOfDirectSum( C, [ Target( a ), Target( b ) ], 2 ),
        ExactCokernelProjection( C, UniversalMorphismIntoDirectSum( C, [ Target( a ), Target( b ) ], Source( a ),
            [ a, AdditiveInverseForMorphisms( C, b ) ] ) ) )
    : CategoryFilter := IsExactCategory );

AddDerivationToCAP( UniversalMorphismFromExactPushout, "Factor the compatible pair through the universal square",
    [ [ ExactCokernelColift, 1 ], [ UniversalMorphismIntoDirectSum, 1 ], [ AdditiveInverseForMorphisms, 1 ], [ UniversalMorphismFromDirectSum, 1 ] ],
    { C, a, b, u, v } -> ExactCokernelColift( C,
        UniversalMorphismIntoDirectSum( C, [ Target( a ), Target( b ) ], Source( a ),
            [ a, AdditiveInverseForMorphisms( C, b ) ] ),
        UniversalMorphismFromDirectSum( C, [ Target( a ), Target( b ) ], Target( u ), [ u, v ] ) )
    : CategoryFilter := IsExactCategory );

# Use the admissible kernel of [a,-b].
AddDerivationToCAP( ExactFiberProduct, "ExactFiberProduct via ExactKernelObject",
    [ [ ExactKernelObject, 1 ], [ UniversalMorphismFromDirectSum, 1 ], [ AdditiveInverseForMorphisms, 1 ] ],
    { C, a, b } -> ExactKernelObject( C,
        UniversalMorphismFromDirectSum( C, [ Source( a ), Source( b ) ], Target( a ),
            [ a, AdditiveInverseForMorphisms( C, b ) ] ) )
    : CategoryFilter := IsExactCategory );

AddDerivationToCAP( ProjectionInFirstFactorOfExactFiberProduct, "First leg via the admissible kernel",
    [ [ PreCompose, 1 ], [ ExactKernelEmbedding, 1 ], [ UniversalMorphismFromDirectSum, 1 ], [ AdditiveInverseForMorphisms, 1 ], [ ProjectionInFactorOfDirectSum, 1 ] ],
    { C, a, b } -> PreCompose( C,
        ExactKernelEmbedding( C, UniversalMorphismFromDirectSum( C, [ Source( a ), Source( b ) ], Target( a ),
            [ a, AdditiveInverseForMorphisms( C, b ) ] ) ),
        ProjectionInFactorOfDirectSum( C, [ Source( a ), Source( b ) ], 1 ) )
    : CategoryFilter := IsExactCategory );

AddDerivationToCAP( ProjectionInSecondFactorOfExactFiberProduct, "Second leg via the admissible kernel",
    [ [ PreCompose, 1 ], [ ExactKernelEmbedding, 1 ], [ UniversalMorphismFromDirectSum, 1 ], [ AdditiveInverseForMorphisms, 1 ], [ ProjectionInFactorOfDirectSum, 1 ] ],
    { C, a, b } -> PreCompose( C,
        ExactKernelEmbedding( C, UniversalMorphismFromDirectSum( C, [ Source( a ), Source( b ) ], Target( a ),
            [ a, AdditiveInverseForMorphisms( C, b ) ] ) ),
        ProjectionInFactorOfDirectSum( C, [ Source( a ), Source( b ) ], 2 ) )
    : CategoryFilter := IsExactCategory );

AddDerivationToCAP( UniversalMorphismIntoExactFiberProduct, "Factor the compatible pair through the universal square",
    [ [ ExactKernelLift, 1 ], [ UniversalMorphismFromDirectSum, 1 ], [ AdditiveInverseForMorphisms, 1 ], [ UniversalMorphismIntoDirectSum, 1 ] ],
    { C, a, b, u, v } -> ExactKernelLift( C,
        UniversalMorphismFromDirectSum( C, [ Source( a ), Source( b ) ], Target( a ),
            [ a, AdditiveInverseForMorphisms( C, b ) ] ),
        UniversalMorphismIntoDirectSum( C, [ Source( a ), Source( b ) ], Source( u ), [ u, v ] ) )
    : CategoryFilter := IsExactCategory );
