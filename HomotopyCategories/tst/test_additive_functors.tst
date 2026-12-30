# SPDX-License-Identifier: GPL-2.0-or-later
# Additive extensions preserve homotopies, signed shifts and cone triangles.

gap> START_TEST( "test_additive_functors.tst" );

gap> LoadPackage( "HomotopyCategories", false );;

gap> LoadPackage( "FreydCategoriesForCAP", false );;

gap> A := CategoryOfRows( HomalgFieldOfRationals( ) );;

gap> F := EmbeddingFunctorIntoFreydCategory( A );;

gap> KF := ExtendFunctorToHomotopyCategoriesByCochains( F );;

gap> K := SourceOfFunctor( KF );;

gap> d := HomalgMatrix( [ [ 0, 0, 0 ], [ 0, 0, 0 ], [ 0, 0, 1 ] ], 3, 3, UnderlyingRing( A ) ) / A;;

gap> p := HomalgMatrix( [ [ 1, 0, 0 ], [ 0, 0, 0 ], [ 0, 0, 0 ] ], 3, 3, UnderlyingRing( A ) ) / A;;

gap> q := HomalgMatrix( [ [ 1, 0, 0 ], [ 0, 1, 0 ], [ 0, 0, 0 ] ], 3, 3, UnderlyingRing( A ) ) / A;;

gap> x := CreateComplex( K, [ d ], 0 );;

gap> f := CreateComplexMorphism( K, x, [ p, p ], 0, x );;

gap> v := CreateComplexMorphism( K, x, [ q, q ], 0, x );;

# Removing the contractible summand changes the representative, not its class.
gap> Assert( 0, not IsEqualForMorphisms( UnderlyingCell( v ), UnderlyingCell( IdentityMorphism( x ) ) ) and IsCongruentForMorphisms( v, IdentityMorphism( x ) ) );

gap> Assert( 0, IsCongruentForMorphisms( KF( v ), IdentityMorphism( KF( x ) ) ) and IsWellDefined( KF( f ) ) );

gap> Assert( 0, IsCongruentForMorphisms( KF( PreCompose( f, v ) ), PreCompose( KF( f ), KF( v ) ) ) );

# The comparison uses the signed shifted differential in both its endpoints.
gap> chi := CommutativityNaturalTransformationWithShiftFunctor( KF );;

gap> chi_x := ApplyNaturalTransformation( chi, x );;

gap> Assert( 0, IsIdenticalObj( KF, ExtendFunctorToHomotopyCategoriesByCochains( F ) ) and IsIsomorphism( chi_x ) and IsWellDefined( chi_x ) );

gap> Assert( 0, IsCongruentForMorphisms( PreCompose( KF( ShiftOfMorphism( f ) ), chi_x ), PreCompose( chi_x, ShiftOfMorphism( KF( f ) ) ) ) );

gap> triangles := ExtendFunctorToCategoryOfTriangles( KF );;

gap> triangle := StandardExactTriangle( f );;

gap> Assert( 0, IsWellDefined( triangles( triangle ) ) and IsWellDefined( triangles( IdentityMorphism( triangle ) ) ) );

# Repeat the essential shift and triangle checks in the chain convention.
gap> chain_F := ExtendFunctorToHomotopyCategoriesByChains( F );;

gap> reversal := EquivalenceToChainCategory( K );;

gap> y := reversal( x );;

gap> g := reversal( f );;

gap> psi := CommutativityNaturalTransformationWithShiftFunctor( chain_F );;

gap> psi_y := ApplyNaturalTransformation( psi, y );;

gap> Assert( 0, IsWellDefined( chain_F( g ) ) and IsWellDefined( psi_y ) and IsIsomorphism( psi_y ) );

gap> Assert( 0, IsCongruentForMorphisms( PreCompose( chain_F( ShiftOfMorphism( g ) ), psi_y ), PreCompose( psi_y, ShiftOfMorphism( chain_F( g ) ) ) ) );

gap> chain_triangles := ExtendFunctorToCategoryOfTriangles( chain_F );;

gap> Assert( 0, IsWellDefined( chain_triangles( StandardExactTriangle( g ) ) ) );

# CAP's canonical-zero natural isomorphism extends degreewise and respects shifts.
gap> eta := NaturalIsomorphismFromIdentityToCanonicalizeZeroObjects( A );;

gap> keta := ExtendNaturalTransformationToHomotopyCategoriesByCochains( eta );;

gap> alpha := CommutativityNaturalTransformationWithShiftFunctor( Source( keta ) );;

gap> beta := CommutativityNaturalTransformationWithShiftFunctor( Range( keta ) );;

gap> eta_x := ApplyNaturalTransformation( keta, x );;

gap> Assert( 0, IsWellDefined( eta_x ) and IsWellDefined( ApplyNaturalTransformation( keta, StalkFunctor( K, 0 )( ZeroObject( A ) ) ) ) );

gap> Assert( 0, IsCongruentForMorphisms( PreCompose( ApplyFunctor( Source( keta ), f ), eta_x ), PreCompose( eta_x, ApplyFunctor( Range( keta ), f ) ) ) );

gap> Assert( 0, IsCongruentForMorphisms( PreCompose( ApplyNaturalTransformation( keta, ShiftOfObject( x ) ), ApplyNaturalTransformation( beta, x ) ), PreCompose( ApplyNaturalTransformation( alpha, x ), ShiftOfMorphism( eta_x ) ) ) );

gap> ceta := ExtendNaturalTransformationToHomotopyCategoriesByChains( eta );;

gap> ca := CommutativityNaturalTransformationWithShiftFunctor( Source( ceta ) );;

gap> cb := CommutativityNaturalTransformationWithShiftFunctor( Range( ceta ) );;

gap> Assert( 0, IsWellDefined( ApplyNaturalTransformation( ceta, y ) ) and IsCongruentForMorphisms( PreCompose( ApplyNaturalTransformation( ceta, ShiftOfObject( y ) ), ApplyNaturalTransformation( cb, y ) ), PreCompose( ApplyNaturalTransformation( ca, y ), ShiftOfMorphism( ApplyNaturalTransformation( ceta, y ) ) ) ) );

gap> STOP_TEST( "test_additive_functors.tst", 1 );
