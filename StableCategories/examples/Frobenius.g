# SPDX-License-Identifier: GPL-2.0-or-later

#! @BeginChunk FrobeniusModules
#! @BeginExample
LoadPackage( "FunctorCategories", false );;
LoadPackage( "StableCategories", false );;
k := HomalgFieldOfRationals( );;
B := k[PathCategory( FinQuiver( "frobManual(v)[x:v->v]" ) )];;
A := AlgebroidFromDataTables( B / [ B.x^2 ] );;
C := PreSheaves( A : check_admissibility := true, FinalizeCategory := false );;
AddExactStructureFromAbelianCategory( C );
AddFrobeniusStructure( C, MonomorphismIntoInjectiveEnvelopeObject,
                      EpimorphismFromProjectiveCoverObject );
Finalize( C );;
#! @EndExample
#! @EndChunk

#! @BeginChunk FrobeniusApproximations
#! @BeginExample
V := 1 / Target( C );;
M := CreatePreSheafByValues( C, Pair( [ V ], [ ZeroMorphism( V, V ) ] ) );;
p := DeflationFromSomeExactProjectiveObject( M );;
i := InflationIntoSomeExactInjectiveObject( M );;
[ IsSplitEpimorphism( p ), IsSplitMonomorphism( i ) ];
#! [ false, false ]
#! @EndExample
#! @EndChunk

#! @BeginChunk FrobeniusQuotient
#! @BeginExample
S := StableCategoryOfFrobeniusCategory( C );;
#! @EndExample
#! @EndChunk

#! @BeginChunk FrobeniusWitnesses
#! @BeginExample
f := PreCompose( p, i );;
g := ZeroMorphism( Source( f ), Target( f ) );;
d := f - g;;
[ IsZeroForMorphisms( d ), IsZeroForMorphisms( d / S ) ];
#! [ false, true ]
l := LiftAlongDeflationFromSomeExactProjectiveObject( d );;
h := ColiftAlongInflationIntoSomeExactInjectiveObject( d );;
pY := DeflationFromSomeExactProjectiveObject( Target( d ) );;
iX := InflationIntoSomeExactInjectiveObject( Source( d ) );;
IsCongruentForMorphisms( PreCompose( l, pY ), d );
#! true
IsCongruentForMorphisms( PreCompose( iX, h ), d );
#! true
#! @EndExample
#! @EndChunk

#! @BeginChunk SimpleAndCover
#! @BeginExample
P := Source( p );;
[ IsZeroForObjects( M / S ), IsZeroForObjects( P / S ) ];
#! [ false, true ]
#! @EndExample
#! @EndChunk
