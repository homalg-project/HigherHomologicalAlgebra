# SPDX-License-Identifier: GPL-2.0-or-later

#! @BeginChunk IdentityInTwoQuotients
#! @BeginExample
LoadPackage( "IO_ForHomalg", false );
#! true
# homalg also installs a method for the wrapped shift operation.
oldDebugLevel := InfoLevel( InfoDebug );;
SetInfoLevel( InfoDebug, 0 );
LoadPackage( "FunctorCategories", false );
#! true
SetInfoLevel( InfoDebug, oldDebugLevel );
LoadPackage( "StableCategories", false );;
V := MatrixCategory( HomalgFieldOfRationals( ) );;
lineObj := 1 / V;;
f := IdentityMorphism( lineObj );;
zeroIdeal := StableCategory( V, IsZeroForMorphisms );;
allMaps := StableCategoryByClassOfLiftingObjects( V, IdentityMorphism );;
[ IsZeroForMorphisms( f / zeroIdeal ), IsZeroForMorphisms( f / allMaps ) ];
#! [ false, true ]
#! @EndExample
#! @EndChunk

#! @BeginChunk InstallBothApproximations
#! @BeginExample
k := HomalgFieldOfRationals( );;
B := k[PathCategory( FinQuiver( "approx(s,t)[a:s->t]" ) )];;
A := AlgebroidFromDataTables( B );;
C := PreSheaves( A : check_admissibility := true, FinalizeCategory := false );;
AddMorphismFromLiftingObject( C,
    { cat, X } -> EpimorphismFromProjectiveCoverObject( X ) );
AddMorphismToColiftingObject( C,
    { cat, X } -> MonomorphismIntoInjectiveEnvelopeObject( X ) );
Finalize( C );;
L := StableCategoryByClassOfLiftingObjects( C );;
J := StableCategoryByClassOfColiftingObjects( C );;
#! @EndExample
#! @EndChunk

#! @BeginChunk CheckBothFactorizations
#! @BeginExample
P := IndecomposableProjectiveObjects( C )[1];;
f := MorphismToColiftingObject( P );;
u := LiftingMorphism( f );;
v := ColiftingMorphism( f );;
[ IsLiftableAlongMorphismFromLiftingObject( f ),
  IsColiftableAlongMorphismToColiftingObject( f ) ];
#! [ true, true ]
l := WitnessForBeingLiftableAlongMorphismFromLiftingObject( f );;
h := WitnessForBeingColiftableAlongMorphismToColiftingObject( f );;
p := MorphismFromLiftingObject( Target( f ) );;
IsCongruentForMorphisms( PreCompose( l, p ), f );
#! true
IsCongruentForMorphisms( PreCompose( f, h ), f );
#! true
#! @EndExample
#! @EndChunk
