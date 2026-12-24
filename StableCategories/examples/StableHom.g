# SPDX-License-Identifier: GPL-2.0-or-later

#! @BeginChunk StableHomModules
#! @BeginExample
LoadPackage( "FunctorCategories", false );;
LoadPackage( "StableCategories", false );;
k := HomalgFieldOfRationals( );;
B := k[PathCategory( FinQuiver( "homManual(v)[x:v->v]" ) )];;
A := AlgebroidFromDataTables( B / [ B.x^2 ] );;
C := PreSheaves( A : check_admissibility := true, FinalizeCategory := false );;
AddExactStructureFromAbelianCategory( C );
AddFrobeniusStructure( C, MonomorphismIntoInjectiveEnvelopeObject,
                      EpimorphismFromProjectiveCoverObject );
Finalize( C );;
S := StableCategoryOfFrobeniusCategory( C );;
V := 1 / Target( C );;
M := CreatePreSheafByValues( C, Pair( [ V ], [ ZeroMorphism( V, V ) ] ) );;
#! @EndExample
#! @EndChunk

#! @BeginChunk StableHomProjector
#! @BeginExample
P := Source( DeflationFromSomeExactProjectiveObject( M ) );;
MP := DirectSum( [ M, P ] );;
i := InjectionOfCofactorOfDirectSum( [ M, P ], 1 );;
p := ProjectionInFactorOfDirectSum( [ M, P ], 1 );;
f := PreCompose( p, i ) / S;;
[ Length( BasisOfExternalHom( MP, MP ) ),
  Length( BasisOfExternalHom( MP / S, MP / S ) ) ];
#! [ 5, 1 ]
#! @EndExample
#! @EndChunk

#! @BeginChunk InterpretStableProjector
#! @BeginExample
src := Source( f );;
dst := Target( f );;
r := StableHomRelation( src, dst );;
q := StableHomProjection( src, dst );;
IsZeroForMorphisms( PreCompose( r, q ) );
#! true
IsEqualForObjects( Target( q ), HomomorphismStructureOnObjects( src, dst ) );
#! true
v := InterpretMorphismAsMorphismFromDistinguishedObjectToHomomorphismStructure(
         f );;
g := InterpretMorphismFromDistinguishedObjectToHomomorphismStructureAsMorphism(
         src, dst, v );;
IsCongruentForMorphisms( f, g );
#! true
#! @EndExample
#! @EndChunk
