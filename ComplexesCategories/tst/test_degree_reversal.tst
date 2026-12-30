# SPDX-License-Identifier: GPL-2.0-or-later
#
# Degree reversal between chains and cochains
# The functor reverses degrees without changing the differential maps.
# Start with a chain complex in degrees one, two and three, with vector
# spaces of distinct dimensions and two nonzero differentials.

gap> START_TEST( "test_degree_reversal.tst" );

gap> LoadPackage( "ComplexesCategories", false );;

gap> LoadPackage( "LinearAlgebraForCAP", false );;

gap> A := MatrixCategory( HomalgFieldOfRationals( ) );;

gap> cochains := ComplexesCategoryByCochains( A );;

gap> G := EquivalenceToChainCategory( cochains );;

gap> chains := RangeOfFunctor( G );;

gap> F := EquivalenceToCochainCategory( chains );;

gap> IsIdenticalObj( SourceOfFunctor( G ), cochains );
true

gap> IsIdenticalObj( G, EquivalenceToChainCategory( cochains ) );
true

gap> IsIdenticalObj( G, ReinterpretationFunctor( chains ) );
true

gap> IsIdenticalObj( F, EquivalenceToCochainCategory( chains ) );
true

gap> IsIdenticalObj( SourceOfFunctor( F ), RangeOfFunctor( G ) );
true

gap> IsIdenticalObj( RangeOfFunctor( F ), SourceOfFunctor( G ) );
true

gap> IsIdenticalObj( EquivalenceToChainCategory( RangeOfFunctor( F ) ), G );
true

gap> IsIdenticalObj( EquivalenceToCochainCategory( RangeOfFunctor( G ) ), F );
true

gap> a1 := 1 / A;;

gap> a2 := 2 / A;;

gap> a3 := 3 / A;;

gap> d2 := VectorSpaceMorphism( a2, [ [ 0 ], [ 1 ] ], a1 );;

gap> d3 := VectorSpaceMorphism( a3, [ [ 1, 0 ], [ 0, 0 ], [ 0, 0 ] ], a2 );;

gap> IsZeroForMorphisms( PreCompose( d3, d2 ) );
true

gap> cx := CreateComplex( chains, [ d2, d3 ], 2 );;

gap> IsWellDefined( cx );
true

gap> LowerBound( cx ) = 1 and UpperBound( cx ) = 3;
true

gap> fcx := F( cx );;

gap> IsWellDefined( fcx );
true

gap> LowerBound( fcx ) = -3 and UpperBound( fcx ) = -1;
true

gap> IsEqualForObjects( fcx[-3], a3 );
true

gap> IsEqualForObjects( fcx[-2], a2 );
true

gap> IsEqualForObjects( fcx[-1], a1 );
true

gap> IsCongruentForMorphisms( fcx^-3, d3 );
true

gap> IsCongruentForMorphisms( fcx^-2, d2 );
true

gap> IsZeroForMorphisms( PreCompose( fcx^-3, fcx^-2 ) );
true

gap> IsEqualForObjects( G( fcx ), cx );
true

# Use a chain map whose three components are different. This makes the
# reversal visible on morphisms as well. Composition is in execution order.
gap> f1 := VectorSpaceMorphism( a1, [ [ 5 ] ], a1 );;

gap> f2 := VectorSpaceMorphism( a2, [ [ 2, 0 ], [ 0, 5 ] ], a2 );;

gap> f3 := VectorSpaceMorphism( a3, [ [ 2, 0, 0 ], [ 0, 3, 0 ], [ 0, 0, 4 ] ], a3 );;

gap> phi := CreateComplexMorphism( chains, cx, [ f1, f2, f3 ], 1, cx );;

gap> IsWellDefined( phi );
true

gap> fphi := F( phi );;

gap> IsWellDefined( fphi );
true

gap> IsCongruentForMorphisms( fphi[-3], f3 );
true

gap> IsCongruentForMorphisms( fphi[-2], f2 );
true

gap> IsCongruentForMorphisms( fphi[-1], f1 );
true

gap> IsCongruentForMorphisms( G( fphi ), phi );
true

gap> gamma := 3 * IdentityMorphism( cx );;

gap> IsCongruentForMorphisms( F( IdentityMorphism( cx ) ), IdentityMorphism( fcx ) );
true

gap> IsCongruentForMorphisms( F( PreCompose( phi, gamma ) ), PreCompose( fphi, F( gamma ) ) );
true

gap> IsCongruentForMorphisms( F( phi + gamma ), fphi + F( gamma ) );
true

gap> IsZeroForMorphisms( F( ZeroMorphism( cx, cx ) ) );
true

# Construct a cochain complex directly in degrees four, five and six.
# Applying the inverse functor gives a chain complex in negative degrees.
gap> cy := CreateComplex( cochains, [ d3, d2 ], 4 );;

gap> IsWellDefined( cy );
true

gap> gcy := G( cy );;

gap> IsWellDefined( gcy );
true

gap> LowerBound( gcy ) = -6 and UpperBound( gcy ) = -4;
true

gap> IsEqualForObjects( gcy[-6], a1 );
true

gap> IsEqualForObjects( gcy[-5], a2 );
true

gap> IsEqualForObjects( gcy[-4], a3 );
true

gap> IsCongruentForMorphisms( gcy^-4, d3 );
true

gap> IsCongruentForMorphisms( gcy^-5, d2 );
true

gap> IsEqualForObjects( F( gcy ), cy );
true

gap> psi := CreateComplexMorphism( cochains, cy, [ f3, f2, f1 ], 4, cy );;

gap> IsWellDefined( psi ) and IsWellDefined( G( psi ) );
true

gap> IsCongruentForMorphisms( G( psi )[-4], f3 );
true

gap> IsCongruentForMorphisms( G( psi )[-5], f2 );
true

gap> IsCongruentForMorphisms( G( psi )[-6], f1 );
true

gap> IsCongruentForMorphisms( F( G( psi ) ), psi );
true

gap> tau := 2 * IdentityMorphism( cy );;

gap> IsCongruentForMorphisms( G( IdentityMorphism( cy ) ), IdentityMorphism( gcy ) );
true

gap> IsCongruentForMorphisms( G( PreCompose( psi, tau ) ), PreCompose( G( psi ), G( tau ) ) );
true

gap> IsCongruentForMorphisms( G( psi + tau ), G( psi ) + G( tau ) );
true

gap> IsZeroForMorphisms( G( ZeroMorphism( cy, cy ) ) );
true

# Homology in chain degree three becomes cohomology in degree minus three.
# The comparison also agrees on the induced morphism.
gap> IsEqualForObjects( CohomologyAt( fcx, -3 ), 2 / A );
true

gap> IsEqualForObjects( CohomologyAt( fcx, -3 ), HomologyAt( cx, 3 ) );
true

gap> IsZeroForObjects( CohomologyAt( fcx, -2 ) );
true

gap> IsZeroForObjects( CohomologyAt( fcx, -1 ) );
true

gap> IsCongruentForMorphisms( CohomologyFunctorialAt( fphi, -3 ), HomologyFunctorialAt( phi, 3 ) );
true

# Conversely, cohomology in degree four becomes homology in degree minus four.
gap> IsEqualForObjects( HomologyAt( gcy, -4 ), 2 / A );
true

gap> IsEqualForObjects( HomologyAt( gcy, -4 ), CohomologyAt( cy, 4 ) );
true

gap> IsZeroForObjects( HomologyAt( gcy, -5 ) );
true

gap> IsZeroForObjects( HomologyAt( gcy, -6 ) );
true

gap> IsCongruentForMorphisms( HomologyFunctorialAt( G( psi ), -4 ), CohomologyFunctorialAt( psi, 4 ) );
true

# Stalks illustrate negative, zero and positive degrees, using the
# existing complex constructor.
gap> negative := CreateComplex( chains, a1, -2 );;

gap> positive := CreateComplex( chains, a1, 3 );;

gap> middle := CreateComplex( chains, a1, 0 );;

gap> LowerBound( F( negative ) ) = 2 and UpperBound( F( negative ) ) = 2;
true

gap> LowerBound( F( positive ) ) = -3 and UpperBound( F( positive ) ) = -3;
true

gap> LowerBound( F( middle ) ) = 0 and UpperBound( F( middle ) ) = 0;
true

gap> IsEqualForObjects( F( negative )[2], a1 );
true

gap> IsEqualForObjects( F( positive )[-3], a1 );
true

gap> IsEqualForObjects( F( middle )[0], a1 );
true

gap> IsEqualForObjects( G( F( negative ) ), negative );
true

gap> IsEqualForObjects( G( F( positive ) ), positive );
true

gap> IsEqualForObjects( G( F( middle ) ), middle );
true

gap> IsZeroForObjects( F( ZeroObject( chains ) ) );
true

gap> IsZeroForObjects( G( ZeroObject( cochains ) ) );
true

# Start directly with cochain stalks in negative, positive and zero degrees.
gap> negative_cochain := CreateComplex( cochains, a1, -2 );;

gap> positive_cochain := CreateComplex( cochains, a1, 3 );;

gap> middle_cochain := CreateComplex( cochains, a1, 0 );;

gap> LowerBound( G( negative_cochain ) ) = 2 and UpperBound( G( negative_cochain ) ) = 2;
true

gap> LowerBound( G( positive_cochain ) ) = -3 and UpperBound( G( positive_cochain ) ) = -3;
true

gap> LowerBound( G( middle_cochain ) ) = 0 and UpperBound( G( middle_cochain ) ) = 0;
true

gap> IsEqualForObjects( G( negative_cochain )[2], a1 );
true

gap> IsEqualForObjects( G( positive_cochain )[-3], a1 );
true

gap> IsEqualForObjects( G( middle_cochain )[0], a1 );
true

gap> IsEqualForObjects( F( G( negative_cochain ) ), negative_cochain );
true

gap> IsEqualForObjects( F( G( positive_cochain ) ), positive_cochain );
true

gap> IsEqualForObjects( F( G( middle_cochain ) ), middle_cochain );
true

# The two interfaces also work when starting with chains over a different
# additive base category, before constructing either named equivalence.
gap> B := CategoryOfRows( HomalgFieldOfRationals( ) );;

gap> row_chains := ComplexesCategoryByChains( B );;

gap> row_F := EquivalenceToCochainCategory( row_chains );;

gap> row_G := EquivalenceToChainCategory( RangeOfFunctor( row_F ) );;

gap> IsIdenticalObj( SourceOfFunctor( row_F ), RangeOfFunctor( row_G ) );
true

gap> IsIdenticalObj( RangeOfFunctor( row_F ), SourceOfFunctor( row_G ) );
true

gap> row_stalk := CreateComplex( row_chains, CategoryOfRowsObject( 1, B ), -1 );;

gap> IsEqualForObjects( row_G( row_F( row_stalk ) ), row_stalk );
true

gap> row_map := 2 * IdentityMorphism( row_stalk );;

gap> IsCongruentForMorphisms( row_G( row_F( row_map ) ), row_map );
true

gap> STOP_TEST( "test_degree_reversal.tst", 1 );
