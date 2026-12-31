# SPDX-License-Identifier: GPL-2.0-or-later
# Stalks, cohomology and exact functors on derived cochain categories.

gap> START_TEST( "test_basic_functors.tst" );

gap> LoadPackage( "FreydCategoriesForCAP", false );;

gap> LoadPackage( "DerivedCategories", false );;

gap> k := HomalgFieldOfRationals( );;

gap> A := CategoryOfRows( k );;

gap> D := DerivedCategoryByCochains( A );;

gap> K := UnderlyingCategory( D );;

gap> a := 1 / A;;

gap> S := StalkFunctor( D, 0 );;

gap> H := CohomologyFunctor( D, 0 );;

gap> x := S( a );;

gap> Assert( 0, IsIdenticalObj( S, StalkFunctor( D, 0 ) ) and IsIdenticalObj( H, CohomologyFunctor( D, 0 ) ) );

gap> Assert( 0, IsWellDefined( S( 3 * IdentityMorphism( a ) ) ) and IsCongruentForMorphisms( H( S( 3 * IdentityMorphism( a ) ) ), 3 * IdentityMorphism( H( x ) ) ) );

gap> S2 := StalkFunctor( D, 2 );;

gap> H2 := CohomologyFunctor( D, 2 );;

gap> Assert( 0, LowerBound( S2( a ) ) = 2 and UpperBound( S2( a ) ) = 2 and not IsZeroForObjects( H2( S2( a ) ) ) and IsZeroForObjects( H( S2( a ) ) ) );

# The complex from Q to Q^2 in degrees -1,0 has differential [0,1].
# Projection onto the first coordinate is a quasi-isomorphism to a stalk.
# The denominator is twice this projection; the numerator is three times it.
gap> t := UnderlyingCell( x );;

gap> c := CreateComplex( K, [ HomalgMatrix( [ [ 0, 1 ] ], 1, 2, k ) / A ], -1 );;

gap> p := HomalgMatrix( [ [ 1 ], [ 0 ] ], 2, 1, k ) / A;;

gap> q := CreateComplexMorphism( K, c, [ ZeroMorphism( c[-1], t[-1] ), 2 * p ], -1, t );;

gap> r := CreateComplexMorphism( K, c, [ ZeroMorphism( c[-1], t[-1] ), 3 * p ], -1, t );;

gap> f := MorphismConstructor( D, x, [ q, r ], x );;

gap> Assert( 0, LowerBound( Source( q ) ) = -1 and LowerBound( Range( q ) ) = 0 and IsQuasiIsomorphism( q ) and IsWellDefined( f ) );

gap> Assert( 0, IsCongruentForMorphisms( H( f ), 3/2 * IdentityMorphism( H( x ) ) ) );

# Scaling both legs gives an equivalent roof. Cohomology also respects composition.
gap> f2 := MorphismConstructor( D, x, [ 2 * q, 2 * r ], x );;

gap> Assert( 0, IsCongruentForMorphisms( f, f2 ) and IsCongruentForMorphisms( H( f ), H( f2 ) ) );

gap> ff := PreCompose( f, f );;

gap> Assert( 0, IsWellDefined( ff ) and IsCongruentForMorphisms( H( ff ), PreCompose( H( f ), H( f ) ) ) );

# Over Q the Freyd embedding is exact. Descent applies it to both roof legs.
gap> F := EmbeddingFunctorIntoFreydCategory( A );;

gap> DF := ExtendExactFunctorToDerivedCategoriesByCochains( F );;

gap> KF := ExtendFunctorToHomotopyCategoriesByCochains( F );;

gap> image := DF( f );;

gap> pair := DefiningPairOfMorphisms( image );;

gap> Assert( 0, IsIdenticalObj( DF, ExtendExactFunctorToDerivedCategoriesByCochains( F ) ) and IsWellDefined( image ) );

gap> Assert( 0, IsCongruentForMorphisms( pair[1], KF( q ) ) and IsCongruentForMorphisms( pair[2], KF( r ) ) );

gap> J := CohomologyFunctor( RangeOfFunctor( DF ), 0 );;

gap> Assert( 0, IsCongruentForMorphisms( J( image ), 3/2 * IdentityMorphism( J( DF( x ) ) ) ) );

gap> Assert( 0, IsCongruentForMorphisms( DF( IdentityMorphism( x ) ), IdentityMorphism( DF( x ) ) ) and IsCongruentForMorphisms( image, DF( f2 ) ) );

gap> Assert( 0, IsCongruentForMorphisms( DF( ff ), PreCompose( image, image ) ) );

gap> STOP_TEST( "test_basic_functors.tst", 1 );
