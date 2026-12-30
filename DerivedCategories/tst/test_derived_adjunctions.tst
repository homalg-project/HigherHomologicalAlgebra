# SPDX-License-Identifier: GPL-2.0-or-later
# The degreewise and derived unit and counit satisfy the adjunction laws.

gap> START_TEST( "test_derived_adjunctions.tst" );

gap> LoadPackage( "FreydCategoriesForCAP", false );;

gap> LoadPackage( "DerivedCategories", false );;

gap> A := CategoryOfRows( HomalgFieldOfRationals( ) );;

gap> F := IdentityFunctor( A );;

# Use CAP's existing identity components to specify the ordinary identity adjunction.
gap> components := NaturalTransformationOperation( NaturalIsomorphismFromIdentityToCanonicalizeZeroMorphisms( A ) );;

gap> eta := NaturalTransformation( F, PreCompose( F, F ) );;

gap> AddNaturalTransformationFunction( eta, components );

gap> epsilon := NaturalTransformation( PreCompose( F, F ), F );;

gap> AddNaturalTransformationFunction( epsilon, components );

# The complex has a contractible summand and nonzero cohomology in degrees -1,0.
gap> KF := ExtendFunctorToHomotopyCategoriesByCochains( F );;

gap> K := SourceOfFunctor( KF );;

gap> c := CreateComplex( K, [ HomalgMatrix( [ [ 0, 0 ], [ 0, 1 ] ], 2, 2, UnderlyingRing( A ) ) / A ], -1 );;

gap> p := HomalgMatrix( [ [ 1, 0 ], [ 0, 0 ] ], 2, 2, UnderlyingRing( A ) ) / A;;

gap> phi := CreateComplexMorphism( K, c, [ p, p ], -1, c );;

gap> keta := ExtendNaturalTransformationToHomotopyCategoriesByCochains( eta );;

gap> kepsilon := ExtendNaturalTransformationToHomotopyCategoriesByCochains( epsilon );;

gap> Assert( 0, IsWellDefined( ApplyNaturalTransformation( keta, c ) ) and IsWellDefined( ApplyNaturalTransformation( kepsilon, c ) ) );

gap> Assert( 0, IsCongruentForMorphisms( PreCompose( KF( ApplyNaturalTransformation( keta, c ) ), ApplyNaturalTransformation( kepsilon, KF( c ) ) ), IdentityMorphism( KF( c ) ) ) );

gap> Assert( 0, IsCongruentForMorphisms( PreCompose( ApplyNaturalTransformation( keta, KF( c ) ), KF( ApplyNaturalTransformation( kepsilon, c ) ) ), IdentityMorphism( KF( c ) ) ) );

# Derive the adjunction using the existing projective and injective replacements.
gap> L := LeftDerivedFunctorByCochains( F );;

gap> R := RightDerivedFunctorByCochains( F );;

gap> unit := UnitOfDerivedAdjunctionByCochains( F, F, eta );;

gap> counit := CounitOfDerivedAdjunctionByCochains( F, F, epsilon );;

gap> D := SourceOfFunctor( L );;

gap> x := ObjectConstructor( D, c );;

gap> unit_x := ApplyNaturalTransformation( unit, x );;

gap> counit_x := ApplyNaturalTransformation( counit, x );;

gap> Assert( 0, IsIdenticalObj( unit, UnitOfDerivedAdjunctionByCochains( F, F, eta ) ) and IsIdenticalObj( counit, CounitOfDerivedAdjunctionByCochains( F, F, epsilon ) ) );

gap> Assert( 0, not IsZeroForObjects( x ) and IsWellDefined( unit_x ) and IsWellDefined( counit_x ) );

# Check naturality on a roof whose denominator is twice the identity.
gap> f := MorphismConstructor( D, x, [ 2 * IdentityMorphism( c ), 3 * phi ], x );;

gap> Assert( 0, IsWellDefined( f ) and IsCongruentForMorphisms( PreCompose( f, unit_x ), PreCompose( unit_x, ApplyFunctor( Range( unit ), f ) ) ) );

gap> Assert( 0, IsCongruentForMorphisms( PreCompose( ApplyFunctor( Source( counit ), f ), counit_x ), PreCompose( counit_x, f ) ) );

# The two triangle identities, with composition in execution order.
gap> left_triangle := PreCompose( L( unit_x ), ApplyNaturalTransformation( counit, L( x ) ) );;

gap> right_triangle := PreCompose( ApplyNaturalTransformation( unit, R( x ) ), R( counit_x ) );;

gap> Assert( 0, IsWellDefined( left_triangle ) and IsCongruentForMorphisms( left_triangle, IdentityMorphism( L( x ) ) ) );

gap> Assert( 0, IsWellDefined( right_triangle ) and IsCongruentForMorphisms( right_triangle, IdentityMorphism( R( x ) ) ) );

gap> STOP_TEST( "test_derived_adjunctions.tst", 1 );
