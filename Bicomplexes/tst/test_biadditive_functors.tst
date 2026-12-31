# SPDX-License-Identifier: GPL-2.0-or-later
# Totalize tensor products using the generic biadditive extension.

gap> START_TEST( "test_biadditive_functors.tst" );

gap> LoadPackage( "Bicomplexes", false );;

gap> LoadPackage( "LinearAlgebraForCAP", false );;

gap> A := CategoryOfRows( HomalgFieldOfRationals( ) );;

gap> k := UnderlyingRing( A );;

gap> F := CapFunctor( "Tensor product", [ A, A ], A );;

gap> AddObjectFunction( F, TensorProductOnObjects );;

gap> AddMorphismFunction( F, TensorProductOnMorphismsWithGivenTensorProducts );;

gap> G := ExtendBiadditiveFunctorToComplexesByCochains( F );;

gap> P := SourceOfFunctor( G );;

gap> C := Components( P )[1];;

# Both mixed paths are nonzero; the odd negative column supplies the minus sign.
gap> x := CreateComplex( C, [ IdentityMorphism( 1 / A ) ], -1 );;

gap> y := CreateComplex( C, [ IdentityMorphism( 1 / A ) ], 0 );;

gap> pair := ProductCategoryObject( P, [ x, y ] );;

gap> t := G( pair );;

gap> Assert( 0, IsIdenticalObj( G, ExtendBiadditiveFunctorToComplexesByCochains( F ) ) and IsWellDefined( t ) );;

gap> Assert( 0, IsEqualForMorphisms( t^-1, HomalgMatrix( [ [ -1, 1 ] ], 1, 2, k ) / A ) and IsEqualForMorphisms( t^0, HomalgMatrix( [ [ 1 ], [ 1 ] ], 2, 1, k ) / A ) );;

# Maps are totalized in both variables and preserve identities and composition.
gap> f := CreateComplexMorphism( C, x, [ 2 * IdentityMorphism( 1 / A ), 2 * IdentityMorphism( 1 / A ) ], -1, x );;

gap> g := CreateComplexMorphism( C, y, [ 3 * IdentityMorphism( 1 / A ), 3 * IdentityMorphism( 1 / A ) ], 0, y );;

gap> a := ProductCategoryMorphism( P, [ f, g ] );;

gap> b := G( a );;

gap> Assert( 0, IsWellDefined( b ) and IsEqualForMorphisms( b[0], 6 * IdentityMorphism( t[0] ) ) );;

gap> Assert( 0, IsEqualForMorphisms( G( IdentityMorphism( pair ) ), IdentityMorphism( t ) ) and IsEqualForMorphisms( G( PreCompose( a, a ) ), PreCompose( b, b ) ) );;

# Stalks add their degrees and recover the original functor.
gap> stalks := ProductCategoryObject( P, [ StalkFunctor( C, -2 )( 2 / A ), StalkFunctor( C, 3 )( 3 / A ) ] );;

gap> s := G( stalks );;

gap> Assert( 0, IsWellDefined( s ) and LowerBound( s ) = 1 and UpperBound( s ) = 1 and IsEqualForObjects( s[1], ApplyFunctor( F, 2 / A, 3 / A ) ) );;

gap> Assert( 0, IsZeroForObjects( G( ProductCategoryObject( P, [ ZeroObject( C ), y ] ) ) ) );;

# Repeat the essential sign and map checks in the chain convention.
gap> H := ExtendBiadditiveFunctorToComplexesByChains( F );;

gap> Q := SourceOfFunctor( H );;

gap> reversal := EquivalenceToChainCategory( C );;

gap> chain_pair := ProductCategoryObject( Q, [ reversal( x ), reversal( y ) ] );;

gap> u := H( chain_pair );;

gap> Assert( 0, IsIdenticalObj( H, ExtendBiadditiveFunctorToComplexesByChains( F ) ) and IsWellDefined( u ) );;

gap> Assert( 0, IsEqualForMorphisms( u^1, HomalgMatrix( [ [ 1, -1 ] ], 1, 2, k ) / A ) and IsEqualForMorphisms( u^0, HomalgMatrix( [ [ 1 ], [ 1 ] ], 2, 1, k ) / A ) );;

gap> c := ProductCategoryMorphism( Q, [ reversal( f ), reversal( g ) ] );;

gap> d := H( c );;

gap> Assert( 0, IsWellDefined( d ) and IsEqualForMorphisms( H( IdentityMorphism( chain_pair ) ), IdentityMorphism( u ) ) and IsEqualForMorphisms( H( PreCompose( c, c ) ), PreCompose( d, d ) ) );;

gap> STOP_TEST( "test_biadditive_functors.tst", 1 );
