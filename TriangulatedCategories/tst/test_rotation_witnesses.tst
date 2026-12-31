# SPDX-License-Identifier: GPL-2.0-or-later
# Rotations, late witness requests and inverse correction in K^b(Rows(Q)).

gap> START_TEST( "test_rotation_witnesses.tst" );

gap> LoadPackage( "HomotopyCategories", false );;

gap> A := CategoryOfRows( HomalgFieldOfRationals( ) );;

gap> K := HomotopyCategoryByCochains( A );;

gap> x := StalkFunctor( K, 1 )( 1 / A );;

gap> y := StalkFunctor( K, 0 )( 1 / A );;

gap> s := StandardExactTriangle( ZeroMorphism( K, x, y ) );;

# A later call fills the witnesses on the cached rotation in either direction.
gap> r := Rotation( s );;

gap> q := InverseRotation( s );;

gap> Assert( 0, HasRotation( s ) and HasInverseRotation( s ) and not HasWitnessIsomorphismIntoStandardExactTriangle( r ) and not HasWitnessIsomorphismFromStandardExactTriangle( q ) );;

# Shifting also works before any comparison witnesses have been requested.
gap> sr := Shift( r, 1 );;

gap> Assert( 0, IsCongruentForMorphisms( sr ^ 2, -Shift( r ^ 2, 1 ) ) and IsCongruentForMorphisms( Shift( r, -2 ) ^ 2, Shift( r ^ 2, -2 ) ) );;

gap> Assert( 0, IsIdenticalObj( r, Rotation( s : compute_witnesses := true ) ) and IsIdenticalObj( q, InverseRotation( s : compute_witnesses := true ) ) );;

gap> Assert( 0, HasWitnessIsomorphismIntoStandardExactTriangle( r ) and HasWitnessIsomorphismFromStandardExactTriangle( r ) and HasWitnessIsomorphismIntoStandardExactTriangle( q ) and HasWitnessIsomorphismFromStandardExactTriangle( q ) );;

gap> w := WitnessIsomorphismIntoStandardExactTriangle( r );;

gap> v := WitnessIsomorphismFromStandardExactTriangle( r );;

gap> Assert( 0, IsWellDefined( w ) and IsWellDefined( v ) and IsCongruentForMorphisms( PreCompose( w, v ), IdentityMorphism( r ) ) and IsCongruentForMorphisms( PreCompose( v, w ), IdentityMorphism( Range( w ) ) ) );;

gap> w := WitnessIsomorphismIntoStandardExactTriangle( q );;

gap> v := WitnessIsomorphismFromStandardExactTriangle( q );;

gap> Assert( 0, IsWellDefined( w ) and IsWellDefined( v ) and IsCongruentForMorphisms( PreCompose( w, v ), IdentityMorphism( q ) ) and IsCongruentForMorphisms( PreCompose( v, w ), IdentityMorphism( Range( w ) ) ) );;

# The nonstandard inputs q and r rotate back to s. Their cone is Q^2 in degree 0.
# A shear fixes the two outside vertices but changes the comparison witness.
gap> Assert( 0, not IsStandardExactTriangle( q ) and not IsStandardExactTriangle( r ) );;

gap> u := HomalgMatrix( [ [ 1, 1 ], [ 0, 1 ] ], 2, 2, UnderlyingRing( A ) ) / A;;

gap> t := Rotation( q );;

gap> st := StandardExactTriangle( t );;

gap> c := CreateComplexMorphism( K, t[ 2 ], [ u ], 0, st[ 2 ] );;

gap> w := MorphismOfExactTriangles( t, IdentityMorphism( t[ 0 ] ), IdentityMorphism( t[ 1 ] ), c, st );;

gap> Assert( 0, IsWellDefined( w ) and not IsCongruentForMorphisms( c, IdentityMorphism( t[ 2 ] ) ) );;

gap> SetWitnessIsomorphismIntoStandardExactTriangle( t, w );;

gap> Assert( 0, IsIdenticalObj( t, Rotation( q : compute_witnesses := true ) ) and IsIdenticalObj( w, WitnessIsomorphismIntoStandardExactTriangle( t ) ) );;

gap> v := WitnessIsomorphismFromStandardExactTriangle( t );;

gap> Assert( 0, IsWellDefined( v ) and IsCongruentForMorphisms( PreCompose( w, v ), IdentityMorphism( t ) ) and IsCongruentForMorphisms( PreCompose( v, w ), IdentityMorphism( st ) ) );;

# Dually preserve an already chosen comparison out of the standard triangle.
gap> t := InverseRotation( r );;

gap> st := StandardExactTriangle( t );;

gap> c := CreateComplexMorphism( K, st[ 2 ], [ u ], 0, t[ 2 ] );;

gap> v := MorphismOfExactTriangles( st, IdentityMorphism( t[ 0 ] ), IdentityMorphism( t[ 1 ] ), c, t );;

gap> Assert( 0, IsWellDefined( v ) );;

gap> SetWitnessIsomorphismFromStandardExactTriangle( t, v );;

gap> Assert( 0, IsIdenticalObj( t, InverseRotation( r : compute_witnesses := true ) ) and IsIdenticalObj( v, WitnessIsomorphismFromStandardExactTriangle( t ) ) );;

gap> w := WitnessIsomorphismIntoStandardExactTriangle( t );;

gap> Assert( 0, IsWellDefined( w ) and IsCongruentForMorphisms( PreCompose( w, v ), IdentityMorphism( t ) ) and IsCongruentForMorphisms( PreCompose( v, w ), IdentityMorphism( st ) ) );;

# The existing functors request both witnesses for nonstandard inputs as well.
gap> rho := RotationFunctor( CapCategory( s ), true );;

gap> t := rho( r );;

gap> w := WitnessIsomorphismIntoStandardExactTriangle( t );;

gap> v := WitnessIsomorphismFromStandardExactTriangle( t );;

gap> Assert( 0, IsWellDefined( rho( IdentityMorphism( r ) ) ) and IsCongruentForMorphisms( PreCompose( w, v ), IdentityMorphism( t ) ) and IsCongruentForMorphisms( PreCompose( v, w ), IdentityMorphism( Range( w ) ) ) );;

gap> rho := InverseRotationFunctor( CapCategory( s ), true );;

gap> t := rho( q );;

gap> w := WitnessIsomorphismIntoStandardExactTriangle( t );;

gap> v := WitnessIsomorphismFromStandardExactTriangle( t );;

gap> Assert( 0, IsWellDefined( rho( IdentityMorphism( q ) ) ) and IsCongruentForMorphisms( PreCompose( w, v ), IdentityMorphism( t ) ) and IsCongruentForMorphisms( PreCompose( v, w ), IdentityMorphism( Range( w ) ) ) );;

gap> STOP_TEST( "test_rotation_witnesses.tst", 1 );
