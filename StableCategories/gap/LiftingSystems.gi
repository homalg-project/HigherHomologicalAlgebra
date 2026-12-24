# SPDX-License-Identifier: GPL-2.0-or-later

# Each side is independent. Having enough projectives or injectives suffices.
AddDerivationToCAP( MorphismFromLiftingObject, "Use the chosen projective deflation",
    [ [ DeflationFromSomeExactProjectiveObject, 1 ] ],
    { C, A } -> DeflationFromSomeExactProjectiveObject( C, A )
    : CategoryFilter := IsExactCategory );

AddDerivationToCAP( MorphismToColiftingObject, "Use the chosen injective inflation",
    [ [ InflationIntoSomeExactInjectiveObject, 1 ] ],
    { C, A } -> InflationIntoSomeExactInjectiveObject( C, A )
    : CategoryFilter := IsExactCategory );

AddDerivationToCAP( LiftingObject, "Source of the right approximation",
    [ [ MorphismFromLiftingObject, 1 ] ],
    { C, A } -> Source( MorphismFromLiftingObject( C, A ) ) );

AddDerivationToCAP( ColiftingObject, "Target of the left approximation",
    [ [ MorphismToColiftingObject, 1 ] ],
    { C, A } -> Target( MorphismToColiftingObject( C, A ) ) );

# The default membership tests take the retract closure of the chosen class.
AddDerivationToCAP( IsLiftingObject, "Test splitting of the right approximation",
    [ [ MorphismFromLiftingObject, 1 ], [ IsSplitEpimorphism, 1 ] ],
    { C, A } -> IsSplitEpimorphism( C, MorphismFromLiftingObject( C, A ) ) );

AddDerivationToCAP( IsColiftingObject, "Test splitting of the left approximation",
    [ [ MorphismToColiftingObject, 1 ], [ IsSplitMonomorphism, 1 ] ],
    { C, A } -> IsSplitMonomorphism( C, MorphismToColiftingObject( C, A ) ) );

AddDerivationToCAP( SectionOfMorphismFromLiftingObject, "Split the right approximation",
    [ [ MorphismFromLiftingObject, 1 ], [ PreInverseForMorphisms, 1 ] ],
    { C, A } -> PreInverseForMorphisms( C, MorphismFromLiftingObject( C, A ) ) );

AddDerivationToCAP( RetractionOfMorphismToColiftingObject, "Split the left approximation",
    [ [ MorphismToColiftingObject, 1 ], [ PostInverseForMorphisms, 1 ] ],
    { C, A } -> PostInverseForMorphisms( C, MorphismToColiftingObject( C, A ) ) );

AddDerivationToCAP( IsLiftableAlongMorphismFromLiftingObject, "Test factorization through a right approximation",
    [ [ MorphismFromLiftingObject, 1 ], [ IsLiftable, 1 ] ],
    { C, f } -> IsLiftable( C, f, MorphismFromLiftingObject( C, Target( f ) ) ) );

AddDerivationToCAP( IsColiftableAlongMorphismToColiftingObject, "Test factorization through a left approximation",
    [ [ MorphismToColiftingObject, 1 ], [ IsColiftable, 1 ] ],
    { C, f } -> IsColiftable( C, MorphismToColiftingObject( C, Source( f ) ), f ) );

AddDerivationToCAP( WitnessForBeingLiftableAlongMorphismFromLiftingObject, "Lift along the target approximation",
    [ [ MorphismFromLiftingObject, 1 ], [ Lift, 1 ] ],
    { C, f } -> Lift( C, f, MorphismFromLiftingObject( C, Target( f ) ) ) );

AddDerivationToCAP( WitnessForBeingColiftableAlongMorphismToColiftingObject, "Extend across the source approximation",
    [ [ MorphismToColiftingObject, 1 ], [ Colift, 1 ] ],
    { C, f } -> Colift( C, MorphismToColiftingObject( C, Source( f ) ), f ) );

AddDerivationToCAP( LiftingMorphism, "Complete the right approximation square",
    [ [ MorphismFromLiftingObject, 1 ], [ PreCompose, 1 ], [ WitnessForBeingLiftableAlongMorphismFromLiftingObject, 1 ] ],
    { C, f } -> WitnessForBeingLiftableAlongMorphismFromLiftingObject( C,
        PreCompose( C, MorphismFromLiftingObject( C, Source( f ) ), f ) ) );

AddDerivationToCAP( ColiftingMorphism, "Complete the left approximation square",
    [ [ MorphismToColiftingObject, 1 ], [ PreCompose, 1 ], [ WitnessForBeingColiftableAlongMorphismToColiftingObject, 1 ] ],
    { C, f } -> WitnessForBeingColiftableAlongMorphismToColiftingObject( C,
        PreCompose( C, f, MorphismToColiftingObject( C, Target( f ) ) ) ) );
