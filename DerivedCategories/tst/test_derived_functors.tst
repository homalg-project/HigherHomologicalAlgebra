# SPDX-License-Identifier: GPL-2.0-or-later
# Total left and right derived functors reuse finite resolutions and roof descent.

gap> START_TEST( "test_derived_functors.tst" );

gap> LoadPackage( "FreydCategoriesForCAP", false );;

gap> LoadPackage( "DerivedCategories", false );;

# The derived identity uses an actual two-term projective resolution of Z/5.
gap> zz := HomalgRingOfIntegers( );;

gap> rows := CategoryOfRows( zz );;

gap> A := FreydCategory( rows );;

gap> m := FreydCategoryObject( HomalgMatrix( [ [ 5 ] ], 1, 1, zz ) / rows );;

gap> F := IdentityFunctor( A );;

gap> LF := LeftDerivedFunctorByCochains( F );;

gap> D := SourceOfFunctor( LF );;

gap> x := StalkFunctor( D, 0 )( m );;

gap> lx := LF( x );;

gap> H := CohomologyFunctor( RangeOfFunctor( LF ), 0 );;

gap> Hm1 := CohomologyFunctor( RangeOfFunctor( LF ), -1 );;

gap> Assert( 0, IsIdenticalObj( LF, LeftDerivedFunctorByCochains( F ) ) and LowerBound( lx ) = -1 and UpperBound( lx ) = 0 and IsWellDefined( lx ) );

gap> Assert( 0, not IsZeroForObjects( H( lx ) ) and IsZeroForObjects( Hm1( lx ) ) );

# This denominator is a quasi-isomorphism without a homotopy inverse.
gap> epsilon := ApplyNaturalTransformation( ProjectiveResolutionAugmentation( A ), m );;

gap> q := 2 * epsilon;;

gap> r := 3 * epsilon;;

gap> Assert( 0, IsQuasiIsomorphism( q ) and not IsIsomorphism( q ) );

gap> f := MorphismConstructor( D, x, [ q, r ], x );;

gap> f2 := MorphismConstructor( D, x, [ 2 * q, 2 * r ], x );;

gap> Assert( 0, IsWellDefined( LF( f ) ) and IsCongruentForMorphisms( H( LF( f ) ), 4 * IdentityMorphism( H( lx ) ) ) );

gap> Assert( 0, IsCongruentForMorphisms( LF( f ), LF( f2 ) ) and IsCongruentForMorphisms( LF( IdentityMorphism( x ) ), IdentityMorphism( lx ) ) );

gap> Assert( 0, IsCongruentForMorphisms( LF( PreCompose( f, f ) ), PreCompose( LF( f ), LF( f ) ) ) );

# Exactness is not assumed: Hom(Z/5,-) vanishes on the free resolution terms.
# It is left exact, so its projective derivation need not recover it in degree zero.
gap> hom := CovariantHomFunctor( m );;

gap> Lhom := LeftDerivedFunctorByCochains( hom );;

gap> Assert( 0, not IsZeroForObjects( hom( m ) ) and IsZeroForObjects( Lhom( x ) ) );

# A covariant Hom functor on rational vector spaces tests the injective direction.
gap> B := CategoryOfRows( HomalgFieldOfRationals( ) );;

gap> b := 1 / B;;

gap> G := CovariantHomFunctor( 2 / B );;

gap> RG := RightDerivedFunctorByCochains( G );;

gap> T := StalkFunctor( SourceOfFunctor( RG ), 0 );;

gap> y := T( b );;

gap> ry := RG( y );;

gap> J := CohomologyFunctor( RangeOfFunctor( RG ), 0 );;

gap> Assert( 0, IsIdenticalObj( RG, RightDerivedFunctorByCochains( G ) ) and IsWellDefined( ry ) and IsEqualForObjects( J( ry ), G( b ) ) );

gap> u := IdentityMorphism( UnderlyingCell( y ) );;

gap> g := MorphismConstructor( SourceOfFunctor( RG ), y, [ 2 * u, 3 * u ], y );;

gap> g2 := MorphismConstructor( SourceOfFunctor( RG ), y, [ 4 * u, 6 * u ], y );;

gap> Assert( 0, IsWellDefined( RG( g ) ) and IsCongruentForMorphisms( J( RG( g ) ), 3/2 * IdentityMorphism( J( ry ) ) ) );

gap> Assert( 0, IsCongruentForMorphisms( RG( g ), RG( g2 ) ) and IsCongruentForMorphisms( RG( IdentityMorphism( y ) ), IdentityMorphism( ry ) ) );

gap> Assert( 0, IsCongruentForMorphisms( RG( PreCompose( g, g ) ), PreCompose( RG( g ), RG( g ) ) ) );

gap> STOP_TEST( "test_derived_functors.tst", 1 );
