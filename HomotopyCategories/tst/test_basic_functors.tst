# SPDX-License-Identifier: GPL-2.0-or-later
# Stalks, their inverse equivalences, degree reversal and homotopy invariance.

gap> START_TEST( "test_basic_functors.tst" );

gap> LoadPackage( "HomotopyCategories", false );;

gap> LoadPackage( "LinearAlgebraForCAP", false );;

gap> A := MatrixCategory( HomalgFieldOfRationals( ) );;

gap> C := HomotopyCategoryByCochains( A );;

gap> K := HomotopyCategoryByChains( A );;

gap> a := 1 / A;;

gap> f := 2 * IdentityMorphism( a );;

gap> S := StalkFunctor( C, 2 );;

gap> T := StalkFunctor( K, -2 );;

gap> H := CohomologyFunctor( C, 2 );;

gap> J := HomologyFunctor( K, -2 );;

gap> Assert( 0, IsIdenticalObj( S, StalkFunctor( C, 2 ) ) and IsIdenticalObj( H, CohomologyFunctor( C, 2 ) ) );

gap> Assert( 0, IsWellDefined( S( f ) ) and IsWellDefined( T( f ) ) );

gap> Assert( 0, IsCongruentForMorphisms( H( S( f ) ), f ) and IsCongruentForMorphisms( J( T( f ) ), f ) );

gap> Assert( 0, IsCongruentForMorphisms( S( PreCompose( f, f ) ), PreCompose( S( f ), S( f ) ) ) );

# Restrict to actual stalks and evaluate back, in both conventions.
gap> stalk_equivalence := StalkEquivalence( C, 2 );;

gap> stalk_inverse := InverseStalkEquivalence( C, 2 );;

gap> Assert( 0, IsEqualForObjects( stalk_inverse( stalk_equivalence( a ) ), a ) and IsCongruentForMorphisms( stalk_inverse( stalk_equivalence( f ) ), f ) );

gap> Assert( 0, IsCongruentForMorphisms( stalk_equivalence( stalk_inverse( stalk_equivalence( f ) ) ), stalk_equivalence( f ) ) );

gap> Assert( 0, IsWellDefined( stalk_equivalence( ZeroObject( A ) ) ) );

gap> chain_equivalence := StalkEquivalence( K, -2 );;

gap> chain_inverse := InverseStalkEquivalence( K, -2 );;

gap> Assert( 0, IsCongruentForMorphisms( chain_inverse( chain_equivalence( f ) ), f ) );

# The named degree-reversal functors recover homotopy classes in both orders.
gap> F := EquivalenceToCochainCategory( K );;

gap> G := EquivalenceToChainCategory( C );;

gap> Assert( 0, IsIdenticalObj( RangeOfFunctor( F ), C ) and IsIdenticalObj( RangeOfFunctor( G ), K ) );

gap> Assert( 0, IsCongruentForMorphisms( G( F( T( f ) ) ), T( f ) ) and IsCongruentForMorphisms( F( G( S( f ) ) ), S( f ) ) );

# A two-term complex with one contractible summand and nonzero cohomology.
# Its identity and the projection onto the other summand are distinct cochain
# maps but homotopic. Their induced maps on cohomology are equal and nonzero.
gap> b := 2 / A;;

gap> d := VectorSpaceMorphism( b, [ [ 0, 0 ], [ 0, 1 ] ], b );;

gap> q := VectorSpaceMorphism( b, [ [ 1, 0 ], [ 0, 0 ] ], b );;

gap> cx := CreateComplex( C, [ d ], 0 );;

gap> u := IdentityMorphism( cx );;

gap> v := CreateComplexMorphism( C, cx, [ q, q ], 0, cx );;

gap> Assert( 0, IsWellDefined( v ) and not IsEqualForMorphisms( UnderlyingCell( u ), UnderlyingCell( v ) ) );

gap> Assert( 0, IsCongruentForMorphisms( u, v ) );

gap> H0 := CohomologyFunctor( C, 0 );;

gap> Assert( 0, IsCongruentForMorphisms( H0( u ), H0( v ) ) and not IsZeroForMorphisms( H0( u ) ) );

gap> J0 := HomologyFunctor( K, 0 );;

gap> Assert( 0, IsCongruentForMorphisms( G( u ), G( v ) ) );

gap> Assert( 0, IsCongruentForMorphisms( J0( G( u ) ), J0( G( v ) ) ) and not IsZeroForMorphisms( J0( G( u ) ) ) );

gap> STOP_TEST( "test_basic_functors.tst", 1 );
