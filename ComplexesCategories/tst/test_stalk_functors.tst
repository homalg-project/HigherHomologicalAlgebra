# SPDX-License-Identifier: GPL-2.0-or-later
#
# Stalk and (co)homology functors
# Work over rational vector spaces. Composition is written in execution
# order using PreCompose. Each calculation below uses explicit degrees.

gap> START_TEST( "test_stalk_functors.tst" );

gap> LoadPackage( "ComplexesCategories", false );;

gap> LoadPackage( "LinearAlgebraForCAP", false );;

gap> A := MatrixCategory( HomalgFieldOfRationals( ) );;

gap> a := 2 / A;;

gap> f := 2 * IdentityMorphism( a );;

gap> g := 3 * IdentityMorphism( a );;

gap> chains := ComplexesCategoryByChains( A );;

gap> cochains := ComplexesCategoryByCochains( A );;


# A stalk in degree minus two in the category of chains. Its
# homology recovers the original vector space and its morphisms.
gap> S := StalkFunctor( chains, -2 );;

gap> H := HomologyFunctor( chains, -2 );;

gap> sa := S( a );;

gap> sf := S( f );;

gap> IsIdenticalObj( S, StalkFunctor( chains, -2 ) );
true

gap> IsIdenticalObj( H, HomologyFunctor( chains, -2 ) );
true

gap> LowerBound( sa ) = -2 and UpperBound( sa ) = -2;
true

gap> IsWellDefined( sa ) and IsWellDefined( sf );
true

gap> IsEqualForObjects( sa[-2], a );
true

gap> IsZeroForObjects( sa[-3] ) and IsZeroForObjects( sa[-1] );
true

gap> IsZeroForMorphisms( sa^-2 ) and IsZeroForMorphisms( sa^-3 );
true

gap> IsCongruentForMorphisms( sf[-2], f );
true

gap> IsCongruentForMorphisms( S( IdentityMorphism( a ) ), IdentityMorphism( sa ) );
true

gap> IsCongruentForMorphisms( S( PreCompose( f, g ) ), PreCompose( sf, S( g ) ) );
true

gap> IsEqualForObjects( H( sa ), a );
true

gap> IsCongruentForMorphisms( H( sf ), f );
true

gap> IsZeroForObjects( HomologyFunctor( chains, -1 )( sa ) );
true

gap> IsZeroForObjects( S( ZeroObject( A ) ) );
true

gap> IsZeroForMorphisms( H( S( ZeroMorphism( a, a ) ) ) );
true


# A stalk in degree zero in the category of chains. Its
# homology recovers the original vector space and its morphisms.
gap> S := StalkFunctor( chains, 0 );;

gap> H := HomologyFunctor( chains, 0 );;

gap> sa := S( a );;

gap> sf := S( f );;

gap> IsIdenticalObj( S, StalkFunctor( chains, 0 ) );
true

gap> IsIdenticalObj( H, HomologyFunctor( chains, 0 ) );
true

gap> LowerBound( sa ) = 0 and UpperBound( sa ) = 0;
true

gap> IsWellDefined( sa ) and IsWellDefined( sf );
true

gap> IsEqualForObjects( sa[0], a );
true

gap> IsZeroForObjects( sa[-1] ) and IsZeroForObjects( sa[1] );
true

gap> IsZeroForMorphisms( sa^0 ) and IsZeroForMorphisms( sa^-1 );
true

gap> IsCongruentForMorphisms( sf[0], f );
true

gap> IsCongruentForMorphisms( S( IdentityMorphism( a ) ), IdentityMorphism( sa ) );
true

gap> IsCongruentForMorphisms( S( PreCompose( f, g ) ), PreCompose( sf, S( g ) ) );
true

gap> IsEqualForObjects( H( sa ), a );
true

gap> IsCongruentForMorphisms( H( sf ), f );
true

gap> IsZeroForObjects( HomologyFunctor( chains, 1 )( sa ) );
true

gap> IsZeroForObjects( S( ZeroObject( A ) ) );
true

gap> IsZeroForMorphisms( H( S( ZeroMorphism( a, a ) ) ) );
true

gap> I := InclusionFunctorIntoComplexesCategoryByChains( A );;

gap> IsEqualForObjects( I( a ), sa );
true

gap> IsCongruentForMorphisms( I( f ), sf );
true


# A stalk in degree three in the category of chains. Its
# homology recovers the original vector space and its morphisms.
gap> S := StalkFunctor( chains, 3 );;

gap> H := HomologyFunctor( chains, 3 );;

gap> sa := S( a );;

gap> sf := S( f );;

gap> IsIdenticalObj( S, StalkFunctor( chains, 3 ) );
true

gap> IsIdenticalObj( H, HomologyFunctor( chains, 3 ) );
true

gap> LowerBound( sa ) = 3 and UpperBound( sa ) = 3;
true

gap> IsWellDefined( sa ) and IsWellDefined( sf );
true

gap> IsEqualForObjects( sa[3], a );
true

gap> IsZeroForObjects( sa[2] ) and IsZeroForObjects( sa[4] );
true

gap> IsZeroForMorphisms( sa^3 ) and IsZeroForMorphisms( sa^2 );
true

gap> IsCongruentForMorphisms( sf[3], f );
true

gap> IsCongruentForMorphisms( S( IdentityMorphism( a ) ), IdentityMorphism( sa ) );
true

gap> IsCongruentForMorphisms( S( PreCompose( f, g ) ), PreCompose( sf, S( g ) ) );
true

gap> IsEqualForObjects( H( sa ), a );
true

gap> IsCongruentForMorphisms( H( sf ), f );
true

gap> IsZeroForObjects( HomologyFunctor( chains, 4 )( sa ) );
true

gap> IsZeroForObjects( S( ZeroObject( A ) ) );
true

gap> IsZeroForMorphisms( H( S( ZeroMorphism( a, a ) ) ) );
true


# A stalk in degree minus two in the category of cochains. Its
# cohomology recovers the original vector space and its morphisms.
gap> S := StalkFunctor( cochains, -2 );;

gap> H := CohomologyFunctor( cochains, -2 );;

gap> sa := S( a );;

gap> sf := S( f );;

gap> IsIdenticalObj( S, StalkFunctor( cochains, -2 ) );
true

gap> IsIdenticalObj( H, CohomologyFunctor( cochains, -2 ) );
true

gap> LowerBound( sa ) = -2 and UpperBound( sa ) = -2;
true

gap> IsWellDefined( sa ) and IsWellDefined( sf );
true

gap> IsEqualForObjects( sa[-2], a );
true

gap> IsZeroForObjects( sa[-3] ) and IsZeroForObjects( sa[-1] );
true

gap> IsZeroForMorphisms( sa^-2 ) and IsZeroForMorphisms( sa^-3 );
true

gap> IsCongruentForMorphisms( sf[-2], f );
true

gap> IsCongruentForMorphisms( S( IdentityMorphism( a ) ), IdentityMorphism( sa ) );
true

gap> IsCongruentForMorphisms( S( PreCompose( f, g ) ), PreCompose( sf, S( g ) ) );
true

gap> IsEqualForObjects( H( sa ), a );
true

gap> IsCongruentForMorphisms( H( sf ), f );
true

gap> IsZeroForObjects( CohomologyFunctor( cochains, -1 )( sa ) );
true

gap> IsZeroForObjects( S( ZeroObject( A ) ) );
true

gap> IsZeroForMorphisms( H( S( ZeroMorphism( a, a ) ) ) );
true


# A stalk in degree zero in the category of cochains. Its
# cohomology recovers the original vector space and its morphisms.
gap> S := StalkFunctor( cochains, 0 );;

gap> H := CohomologyFunctor( cochains, 0 );;

gap> sa := S( a );;

gap> sf := S( f );;

gap> IsIdenticalObj( S, StalkFunctor( cochains, 0 ) );
true

gap> IsIdenticalObj( H, CohomologyFunctor( cochains, 0 ) );
true

gap> LowerBound( sa ) = 0 and UpperBound( sa ) = 0;
true

gap> IsWellDefined( sa ) and IsWellDefined( sf );
true

gap> IsEqualForObjects( sa[0], a );
true

gap> IsZeroForObjects( sa[-1] ) and IsZeroForObjects( sa[1] );
true

gap> IsZeroForMorphisms( sa^0 ) and IsZeroForMorphisms( sa^-1 );
true

gap> IsCongruentForMorphisms( sf[0], f );
true

gap> IsCongruentForMorphisms( S( IdentityMorphism( a ) ), IdentityMorphism( sa ) );
true

gap> IsCongruentForMorphisms( S( PreCompose( f, g ) ), PreCompose( sf, S( g ) ) );
true

gap> IsEqualForObjects( H( sa ), a );
true

gap> IsCongruentForMorphisms( H( sf ), f );
true

gap> IsZeroForObjects( CohomologyFunctor( cochains, 1 )( sa ) );
true

gap> IsZeroForObjects( S( ZeroObject( A ) ) );
true

gap> IsZeroForMorphisms( H( S( ZeroMorphism( a, a ) ) ) );
true

gap> I := InclusionFunctorIntoComplexesCategoryByCochains( A );;

gap> IsEqualForObjects( I( a ), sa );
true

gap> IsCongruentForMorphisms( I( f ), sf );
true


# A stalk in degree three in the category of cochains. Its
# cohomology recovers the original vector space and its morphisms.
gap> S := StalkFunctor( cochains, 3 );;

gap> H := CohomologyFunctor( cochains, 3 );;

gap> sa := S( a );;

gap> sf := S( f );;

gap> IsIdenticalObj( S, StalkFunctor( cochains, 3 ) );
true

gap> IsIdenticalObj( H, CohomologyFunctor( cochains, 3 ) );
true

gap> LowerBound( sa ) = 3 and UpperBound( sa ) = 3;
true

gap> IsWellDefined( sa ) and IsWellDefined( sf );
true

gap> IsEqualForObjects( sa[3], a );
true

gap> IsZeroForObjects( sa[2] ) and IsZeroForObjects( sa[4] );
true

gap> IsZeroForMorphisms( sa^3 ) and IsZeroForMorphisms( sa^2 );
true

gap> IsCongruentForMorphisms( sf[3], f );
true

gap> IsCongruentForMorphisms( S( IdentityMorphism( a ) ), IdentityMorphism( sa ) );
true

gap> IsCongruentForMorphisms( S( PreCompose( f, g ) ), PreCompose( sf, S( g ) ) );
true

gap> IsEqualForObjects( H( sa ), a );
true

gap> IsCongruentForMorphisms( H( sf ), f );
true

gap> IsZeroForObjects( CohomologyFunctor( cochains, 4 )( sa ) );
true

gap> IsZeroForObjects( S( ZeroObject( A ) ) );
true

gap> IsZeroForMorphisms( H( S( ZeroMorphism( a, a ) ) ) );
true


# The next differential is a rank-one endomorphism of a two-dimensional
# vector space. Its kernel and cokernel are one-dimensional.
gap> p := ProjectionInFactorOfDirectSum( [ 1 / A, 1 / A ], 1 );;

gap> j := InjectionOfCofactorOfDirectSum( [ 1 / A, 1 / A ], 1 );;

gap> d := PreCompose( p, j );;


# With chains, the two nonzero terms lie in degrees -3 and -2.
# The induced maps preserve identities, composition and zero morphisms.
gap> cx := CreateComplex( chains, [ d ], -2 );;

gap> f := 2 * IdentityMorphism( cx );;

gap> g := 3 * IdentityMorphism( cx );;

gap> LowerBound( cx ) = -3 and UpperBound( cx ) = -2;
true

gap> IsWellDefined( cx ) and not IsZeroForMorphisms( cx^-2 );
true

gap> H := HomologyFunctor( chains, -3 );;

gap> IsEqualForObjects( H( cx ), 1 / A );
true

gap> IsWellDefined( H( f ) );
true

gap> IsCongruentForMorphisms( H( f ), 2 * IdentityMorphism( H( cx ) ) );
true

gap> IsCongruentForMorphisms( H( IdentityMorphism( cx ) ), IdentityMorphism( H( cx ) ) );
true

gap> IsCongruentForMorphisms( H( PreCompose( f, g ) ), PreCompose( H( f ), H( g ) ) );
true

gap> IsZeroForMorphisms( H( ZeroMorphism( cx, cx ) ) );
true

gap> H := HomologyFunctor( chains, -2 );;

gap> IsEqualForObjects( H( cx ), 1 / A );
true

gap> IsWellDefined( H( f ) );
true

gap> IsCongruentForMorphisms( H( f ), 2 * IdentityMorphism( H( cx ) ) );
true

gap> IsCongruentForMorphisms( H( IdentityMorphism( cx ) ), IdentityMorphism( H( cx ) ) );
true

gap> IsCongruentForMorphisms( H( PreCompose( f, g ) ), PreCompose( H( f ), H( g ) ) );
true

gap> IsZeroForMorphisms( H( ZeroMorphism( cx, cx ) ) );
true

gap> IsZeroForObjects( HomologyFunctor( chains, -4 )( cx ) );
true

gap> IsZeroForObjects( HomologyFunctor( chains, -1 )( cx ) );
true


# With cochains, the two nonzero terms lie in degrees -2 and -1.
# The induced maps preserve identities, composition and zero morphisms.
gap> cx := CreateComplex( cochains, [ d ], -2 );;

gap> f := 2 * IdentityMorphism( cx );;

gap> g := 3 * IdentityMorphism( cx );;

gap> LowerBound( cx ) = -2 and UpperBound( cx ) = -1;
true

gap> IsWellDefined( cx ) and not IsZeroForMorphisms( cx^-2 );
true

gap> H := CohomologyFunctor( cochains, -2 );;

gap> IsEqualForObjects( H( cx ), 1 / A );
true

gap> IsWellDefined( H( f ) );
true

gap> IsCongruentForMorphisms( H( f ), 2 * IdentityMorphism( H( cx ) ) );
true

gap> IsCongruentForMorphisms( H( IdentityMorphism( cx ) ), IdentityMorphism( H( cx ) ) );
true

gap> IsCongruentForMorphisms( H( PreCompose( f, g ) ), PreCompose( H( f ), H( g ) ) );
true

gap> IsZeroForMorphisms( H( ZeroMorphism( cx, cx ) ) );
true

gap> H := CohomologyFunctor( cochains, -1 );;

gap> IsEqualForObjects( H( cx ), 1 / A );
true

gap> IsWellDefined( H( f ) );
true

gap> IsCongruentForMorphisms( H( f ), 2 * IdentityMorphism( H( cx ) ) );
true

gap> IsCongruentForMorphisms( H( IdentityMorphism( cx ) ), IdentityMorphism( H( cx ) ) );
true

gap> IsCongruentForMorphisms( H( PreCompose( f, g ) ), PreCompose( H( f ), H( g ) ) );
true

gap> IsZeroForMorphisms( H( ZeroMorphism( cx, cx ) ) );
true

gap> IsZeroForObjects( CohomologyFunctor( cochains, -3 )( cx ) );
true

gap> IsZeroForObjects( CohomologyFunctor( cochains, 0 )( cx ) );
true


gap> STOP_TEST( "test_stalk_functors.tst", 1 );
