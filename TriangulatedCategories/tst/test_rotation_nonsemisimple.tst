# SPDX-License-Identifier: GPL-2.0-or-later
# Work in K^b(fpmod(Z)) using Freyd(Rows(Z)).
# The differential 3 : Z -> Z is a nonsplit monomorphism.

gap> START_TEST( "test_rotation_nonsemisimple.tst" );

gap> LoadPackage( "HomotopyCategories", false );;

gap> LoadPackage( "FreydCategoriesForCAP", false );;

gap> R := HomalgRingOfIntegers( );;

gap> rows := CategoryOfRows( R );;

gap> A := FreydCategory( rows );;

gap> z := AsFreydCategoryObject( 1 / rows );;

gap> d := FreydCategoryMorphism( z, HomalgMatrix( [ [ 3 ] ], 1, 1, R ) / rows, z );;

gap> Assert( 0, IsMonomorphism( d ) and not IsSplitMonomorphism( d ) );;

gap> K := HomotopyCategoryByCochains( A );;

gap> x := CreateComplex( K, [ d ], 0 );;

gap> s := StandardExactTriangle( ZeroMorphism( K, x, ShiftOfObject( x ) ) );;

gap> q := InverseRotation( s : compute_witnesses := true );;

gap> Assert( 0, not IsStandardExactTriangle( q ) and not IsZeroForMorphisms( x^0 ) );;

gap> t := Rotation( q );;

gap> st := StandardExactTriangle( t );;

# Modulo 3 this is a shear. Its defect is square-zero only up to homotopy.
gap> u := HomalgMatrix( [ [ 4, 1 ], [ 0, 4 ] ], 2, 2, R ) / rows;;

gap> c := CreateComplexMorphism( K, t[ 2 ],
>     [ FreydCategoryMorphism( t[ 2 ][-1], u, st[ 2 ][-1] ),
>       FreydCategoryMorphism( t[ 2 ][0], u, st[ 2 ][0] ) ], -1, st[ 2 ] );;

gap> w := MorphismOfExactTriangles( t, IdentityMorphism( t[ 0 ] ), IdentityMorphism( t[ 1 ] ), c, st );;

gap> e := c - IdentityMorphism( t[ 2 ] );;

gap> e2 := PreCompose( e, e );;

gap> Assert( 0, IsWellDefined( w ) and not IsZeroForMorphisms( t[ 2 ]^-1 )
>     and not IsZeroForMorphisms( e ) and IsZeroForMorphisms( e2 )
>     and not IsZeroForMorphisms( UnderlyingCell( e2 ) ) );;

gap> SetWitnessIsomorphismIntoStandardExactTriangle( t, w );;

gap> Assert( 0, IsIdenticalObj( t, Rotation( q : compute_witnesses := true ) )
>     and IsIdenticalObj( w, WitnessIsomorphismIntoStandardExactTriangle( t ) ) );;

gap> v := WitnessIsomorphismFromStandardExactTriangle( t );;

gap> Assert( 0, IsWellDefined( v )
>     and IsCongruentForMorphisms( PreCompose( w, v ), IdentityMorphism( t ) )
>     and IsCongruentForMorphisms( PreCompose( v, w ), IdentityMorphism( st ) ) );;

# The returned inverse is a homotopy inverse, not a strict inverse of chain maps.
gap> Assert( 0, not IsEqualForMorphisms( UnderlyingCell( PreCompose( w, v )[ 2 ] ),
>     UnderlyingCell( IdentityMorphism( t[ 2 ] ) ) ) );;

gap> STOP_TEST( "test_rotation_nonsemisimple.tst", 1 );
