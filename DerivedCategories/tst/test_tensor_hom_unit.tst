# SPDX-License-Identifier: GPL-2.0-or-later
# The tensor-Hom unit must also be defined on the zero presheaf.

gap> START_TEST( "test_tensor_hom_unit.tst" );

# FunctorCategories is optional; its QPA backend need not be installed.
#@if TestPackageAvailability( "FunctorCategories", "" ) <> fail

gap> LoadPackage( "FunctorCategories", false );;

gap> LoadPackage( "DerivedCategories", false );;

gap> k := HomalgFieldOfRationals( );;

gap> B := AlgebroidFromDataTables( k[PathCategory( FinQuiver( "q(v)[]" ) )] );;

gap> Assert( 0, IsAdmissibleAlgebroid( B ) );

gap> PSh := PreSheaves( B );;

gap> p := YonedaEmbeddingOfSourceCategory( PSh )( B.v );;

gap> seq := CreateStrongExceptionalSequence( [ p ] );;

gap> unit := UnitOfTensorHomAdjunction( seq );;

gap> z := ZeroObject( SourceOfFunctor( Source( unit ) ) );;

gap> Assert( 0, IsWellDefined( ApplyNaturalTransformation( unit, z ) ) and IsZeroForMorphisms( ApplyNaturalTransformation( unit, z ) ) );

gap> p2 := YonedaEmbeddingOfSourceCategory( SourceOfFunctor( Source( unit ) ) )( AbstractionAlgebroid( seq ).E1 );;

gap> Assert( 0, IsWellDefined( ApplyNaturalTransformation( unit, p2 ) ) and IsIsomorphism( ApplyNaturalTransformation( unit, p2 ) ) );

#@fi

gap> STOP_TEST( "test_tensor_hom_unit.tst", 1 );
