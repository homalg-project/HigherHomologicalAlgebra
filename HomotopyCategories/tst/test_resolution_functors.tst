# SPDX-License-Identifier: GPL-2.0-or-later
# Finite resolutions are functorial in homotopy categories.

gap> START_TEST( "test_resolution_functors.tst" );

gap> LoadPackage( "HomotopyCategories", false );;

gap> LoadPackage( "FreydCategoriesForCAP", false );;

gap> LoadPackage( "LinearAlgebraForCAP", false );;

# Z/2 has a nontrivial two-term projective resolution over Z.
gap> zz := HomalgRingOfIntegers( );;

gap> rows := CategoryOfRows( zz );;

gap> A := FreydCategory( rows );;

gap> s := FreydCategoryObject( HomalgMatrix( [ [ 2 ] ], 1, 1, zz ) / rows );;

gap> ss := DirectSum( s, s );;

gap> f := InjectionOfCofactorOfDirectSum( [ s, s ], 1 );;

gap> g := ProjectionInFactorOfDirectSum( [ s, s ], 1 );;

gap> P := ProjectiveResolutionFunctor( A );;

gap> ps := P( s );;

gap> Assert( 0, not IsProjective( s ) and LowerBound( ps ) = -1 and UpperBound( ps ) = 0 and IsWellDefined( ps ) );

gap> Assert( 0, IsIdenticalObj( P, ProjectiveResolutionFunctor( A ) ) and IsWellDefined( P( f ) ) );

gap> Assert( 0, IsCongruentForMorphisms( P( IdentityMorphism( s ) ), IdentityMorphism( ps ) ) );

gap> Assert( 0, IsCongruentForMorphisms( P( PreCompose( f, g ) ), PreCompose( P( f ), P( g ) ) ) );

# The augmentation is a quasi-isomorphism, natural in the ambient K^b(A).
gap> epsilon := ProjectiveResolutionAugmentation( A );;

gap> eps_s := ApplyNaturalTransformation( epsilon, s );;

gap> eps_ss := ApplyNaturalTransformation( epsilon, ss );;

gap> Assert( 0, IsWellDefined( eps_s ) and IsQuasiIsomorphism( eps_s ) );

gap> Assert( 0, IsCongruentForMorphisms( PreCompose( ApplyFunctor( Source( epsilon ), f ), eps_ss ), PreCompose( eps_s, ApplyFunctor( Range( epsilon ), f ) ) ) );

# Empty resolutions also give valid zero objects and maps.
gap> eps_zero := ApplyNaturalTransformation( epsilon, ZeroObject( A ) );;

gap> LP0 := LocalizationFunctorByProjectiveObjects( HomotopyCategoryByCochains( A ) );;

gap> empty := CreateComplex( HomotopyCategoryByCochains( A ), [ Objects( Source( eps_zero ) ), Differentials( Source( eps_zero ) ), 1, 0 ] );;

gap> Assert( 0, IsZeroForObjects( LP0( empty ) ) and IsWellDefined( LP0( IdentityMorphism( empty ) ) ) );

# The dual functor and its coaugmentation on finite-dimensional vector spaces.
gap> B := MatrixCategory( HomalgFieldOfRationals( ) );;

gap> t := 1 / B;;

gap> tt := DirectSum( t, t );;

gap> u := InjectionOfCofactorOfDirectSum( [ t, t ], 1 );;

gap> v := ProjectionInFactorOfDirectSum( [ t, t ], 1 );;

gap> I := InjectiveResolutionFunctor( B );;

gap> it := I( t );;

gap> Assert( 0, LowerBound( it ) = 0 and UpperBound( it ) = 0 and IsWellDefined( it ) );

gap> Assert( 0, IsIdenticalObj( I, InjectiveResolutionFunctor( B ) ) and IsWellDefined( I( u ) ) );

gap> Assert( 0, IsCongruentForMorphisms( I( IdentityMorphism( t ) ), IdentityMorphism( it ) ) );

gap> Assert( 0, IsCongruentForMorphisms( I( PreCompose( u, v ) ), PreCompose( I( u ), I( v ) ) ) );

gap> eta := InjectiveResolutionCoaugmentation( B );;

gap> eta_t := ApplyNaturalTransformation( eta, t );;

gap> eta_tt := ApplyNaturalTransformation( eta, tt );;

gap> Assert( 0, IsWellDefined( eta_t ) and IsQuasiIsomorphism( eta_t ) );

gap> Assert( 0, IsCongruentForMorphisms( PreCompose( ApplyFunctor( Source( eta ), u ), eta_tt ), PreCompose( eta_t, ApplyFunctor( Range( eta ), u ) ) ) );

# Chain localization keeps the chain convention and reflects resolution degrees.
gap> K := HomotopyCategoryByChains( A );;

gap> L := HomotopyCategoryByChains( B );;

gap> LP := LocalizationFunctorByProjectiveObjects( K );;

gap> LI := LocalizationFunctorByInjectiveObjects( L );;

gap> sf := StalkFunctor( K, 0 )( f );;

gap> tu := StalkFunctor( L, 0 )( u );;

gap> Assert( 0, IsHomotopyCategoryByChains( RangeOfFunctor( LP ) ) and IsWellDefined( LP( sf ) ) );

gap> Assert( 0, LowerBound( LP( Source( sf ) ) ) = 0 and UpperBound( LP( Source( sf ) ) ) = 1 );

gap> Assert( 0, IsHomotopyCategoryByChains( RangeOfFunctor( LI ) ) and IsWellDefined( LI( tu ) ) );

gap> Assert( 0, LowerBound( LI( Source( tu ) ) ) = 0 and UpperBound( LI( Source( tu ) ) ) = 0 );

gap> STOP_TEST( "test_resolution_functors.tst", 1 );
