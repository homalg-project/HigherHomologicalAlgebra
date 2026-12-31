# SPDX-License-Identifier: GPL-2.0-or-later
# Totalization respects homotopies in each variable over Rows(Z).

gap> START_TEST( "test_biadditive_functors.tst" );

gap> LoadPackage( "HomotopyCategories", false );;

gap> LoadPackage( "Bicomplexes", false );;

gap> LoadPackage( "LinearAlgebraForCAP", false );;

gap> A := CategoryOfRows( HomalgRingOfIntegers( ) );;

gap> F := CapFunctor( "Tensor product", [ A, A ], A );;

gap> AddObjectFunction( F, TensorProductOnObjects );;

gap> AddMorphismFunction( F, TensorProductOnMorphismsWithGivenTensorProducts );;

gap> G := ExtendBiadditiveFunctorToHomotopyCategoriesByCochains( F );;

gap> P := SourceOfFunctor( G );;

gap> K := Components( P )[1];;

gap> d := HomalgMatrix( [ [ 3 ] ], 1, 1, UnderlyingRing( A ) ) / A;;

gap> x := CreateComplex( K, [ d ], -1 );;

gap> y := CreateComplex( K, [ d ], 0 );;

# Multiplication by 4 and by 1 differ by the homotopy with component 1.
gap> f := CreateComplexMorphism( K, x, [ 4 * IdentityMorphism( 1 / A ), 4 * IdentityMorphism( 1 / A ) ], -1, x );;

gap> g := CreateComplexMorphism( K, y, [ 4 * IdentityMorphism( 1 / A ), 4 * IdentityMorphism( 1 / A ) ], 0, y );;

gap> pair := ProductCategoryObject( P, [ x, y ] );;

gap> z := G( pair );;

gap> u := G( ProductCategoryMorphism( P, [ f, IdentityMorphism( y ) ] ) );;

gap> v := G( ProductCategoryMorphism( P, [ IdentityMorphism( x ), g ] ) );;

gap> Assert( 0, IsIdenticalObj( G, ExtendBiadditiveFunctorToHomotopyCategoriesByCochains( F ) ) and IsWellDefined( z ) and not IsZeroForObjects( z ) );;

gap> Assert( 0, IsWellDefined( u ) and IsWellDefined( v )
>     and not IsEqualForMorphisms( UnderlyingCell( u ), UnderlyingCell( IdentityMorphism( z ) ) )
>     and not IsEqualForMorphisms( UnderlyingCell( v ), UnderlyingCell( IdentityMorphism( z ) ) )
>     and IsCongruentForMorphisms( u, IdentityMorphism( z ) )
>     and IsCongruentForMorphisms( v, IdentityMorphism( z ) ) );;

gap> a := ProductCategoryMorphism( P, [ f, g ] );;

gap> Assert( 0, IsEqualForMorphisms( UnderlyingCell( G( IdentityMorphism( pair ) ) ), UnderlyingCell( IdentityMorphism( z ) ) )
>     and IsEqualForMorphisms( UnderlyingCell( G( PreCompose( a, a ) ) ), UnderlyingCell( PreCompose( G( a ), G( a ) ) ) ) );;

# Repeat homotopy invariance in both variables for chains.
gap> H := ExtendBiadditiveFunctorToHomotopyCategoriesByChains( F );;

gap> Q := SourceOfFunctor( H );;

gap> reversal := EquivalenceToChainCategory( K );;

gap> cx := reversal( x );;

gap> cy := reversal( y );;

gap> cz := H( ProductCategoryObject( Q, [ cx, cy ] ) );;

gap> cu := H( ProductCategoryMorphism( Q, [ reversal( f ), IdentityMorphism( cy ) ] ) );;

gap> cv := H( ProductCategoryMorphism( Q, [ IdentityMorphism( cx ), reversal( g ) ] ) );;

gap> Assert( 0, IsIdenticalObj( H, ExtendBiadditiveFunctorToHomotopyCategoriesByChains( F ) ) and IsWellDefined( cz )
>     and IsWellDefined( cu ) and IsWellDefined( cv ) and not IsZeroForObjects( cz )
>     and IsCongruentForMorphisms( cu, IdentityMorphism( cz ) )
>     and IsCongruentForMorphisms( cv, IdentityMorphism( cz ) ) );;

gap> STOP_TEST( "test_biadditive_functors.tst", 1 );
