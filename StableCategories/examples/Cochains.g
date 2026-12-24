# SPDX-License-Identifier: GPL-2.0-or-later

#! @BeginChunk CochainCategories
#! @BeginExample
LoadPackage( "FunctorCategories", false );;
LoadPackage( "StableCategories", false );;
LoadPackage( "HomotopyCategories", false );;
k := HomalgFieldOfRationals( );;
B := k[PathCategory( FinQuiver( "cochainManual(v)[x:v->v]" ) )];;
A := AlgebroidFromDataTables( B / [ B.x^2 ] );;
C := PreSheaves( A : check_admissibility := true );;
D := ComplexesCategoryByCochains( C : FinalizeCategory := false );;
AddDegreewiseSplitExactStructure( D );
Finalize( D );;
S := StableCategoryOfFrobeniusCategory( D );;
K := HomotopyCategoryByCochains( C );;
IsIdenticalObj( AmbientCategory( K ), D );
#! true
#! @EndExample
#! @EndChunk

#! @BeginChunk TwoTermComplex
#! @BeginExample
V := 1 / Target( C );;
M := CreatePreSheafByValues( C, Pair( [ V ], [ ZeroMorphism( V, V ) ] ) );;
P := IndecomposableProjectiveObjects( C )[1];;
top := BasisOfExternalHom( P, M )[1];;
socle := BasisOfExternalHom( M, P )[1];;
x := PreCompose( top, socle );;
T := CreateComplex( D, [ x ], 0 );;
f := CreateComplexMorphism( D, T, [ x, x ], 0, T );;
g := CreateComplexMorphism( D, T, [ x, ZeroMorphism( P, P ) ], 0, T );;
ForAll( [ 0, 1 ], n -> IsZeroForMorphisms( CohomologyFunctorialAt( g, n ) ) );
#! true
[ IsZeroForMorphisms( f / S ), IsZeroForMorphisms( g / S ) ];
#! [ true, false ]
#! @EndExample
#! @EndChunk

#! @BeginChunk CochainEquivalence
#! @BeginExample
F := StableHomotopyEquivalence( S );;
G := InverseForMorphisms( F );;
eta := CommutativityNaturalTransformationWithShiftFunctor( F );;
eps := CommutativityNaturalTransformationWithShiftFunctor( G );;
TF := ExtendFunctorToCategoryOfTriangles( F );;
TG := ExtendFunctorToCategoryOfTriangles( G );;
IsCongruentForMorphisms( F( g / S ), g / K );
#! true
IsCongruentForMorphisms( G( g / K ), g / S );
#! true
#! @EndExample
#! @EndChunk
