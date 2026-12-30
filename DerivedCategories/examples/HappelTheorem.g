# SPDX-License-Identifier: GPL-2.0-or-later
# Companion to HappelTheoremCurrentFunctors.ipynb.
# Run with Read("HappelTheoremCurrentFunctors.g") in a fresh GAP session.
# Uses the amended PR8; QPA2 is allowed for this reproduction, Hecke is excluded.
# The ordinary unit must support empty direct sums (zero resolution terms).

Assert( 0, LoadPackage( "FunctorCategories", false ) = true );;
Assert( 0, LoadPackage( "DerivedCategories", false ) = true );;

k := HomalgFieldOfRationals( );;

q := FinQuiver( "q(v1,v2,v3,v4)[a:v1->v2,b:v2->v4,c:v1->v3,d:v3->v4]" );;

kq := k[PathCategory( q )];;

A := AlgebroidFromDataTables( kq / [ PreCompose( kq.a, kq.b ) - PreCompose( kq.c, kq.d ) ] );;

Assert( 0, IsAdmissibleAlgebroid( A ) );

PSh := PreSheaves( A : overhead := false );;

yoneda := YonedaEmbeddingOfSourceCategory( PSh );;

P1 := yoneda( A.v1 );;

P2 := yoneda( A.v2 );;

P3 := yoneda( A.v3 );;

P4 := yoneda( A.v4 );;

AC := AdditiveClosure( A );;

add_yoneda := ExtendFunctorToAdditiveClosureOfSource( yoneda );;

delta := AdditiveClosureMorphism( [ A.v1 ] / AC, [ [ A.a, A.c ] ], [ A.v2, A.v3 ] / AC );;

M := CokernelObject( add_yoneda( delta ) );;

seq := CreateStrongExceptionalSequence( [ P2, P3, M, P4 ] );;

E_alg := AbstractionAlgebroid( seq );;

Print( "TILTING SETUP PASS; algebra dimension ", Dimension( A ), "; endomorphism dimension ", Dimension( E_alg ), "\n" );

T := TensorProductFunctorOfStrongExceptionalSequence( seq );;

H := HomFunctorOfStrongExceptionalSequence( seq );;

eta := UnitOfTensorHomAdjunction( seq );;

epsilon := CounitOfTensorHomAdjunction( seq );;

L := LeftDerivedFunctorByCochains( T );;

R := RightDerivedFunctorByCochains( H );;

unit := UnitOfDerivedAdjunctionByCochains( T, H, eta );;

counit := CounitOfDerivedAdjunctionByCochains( T, H, epsilon );;

DA := SourceOfFunctor( R );;

DE := SourceOfFunctor( L );;

x := StalkFunctor( DA, 0 )( P1 );;

Print( "DERIVED FUNCTORS CREATED\n" );

rx := R( x );;

Print( "R(P1) computed: ", LowerBound( rx ), "..", UpperBound( rx ), "\n" );

lx := L( rx );;

Print( "LR(P1) computed: ", LowerBound( lx ), "..", UpperBound( lx ), "\n" );

c := ApplyNaturalTransformation( counit, x );;

Assert( 0, IsWellDefined( c ) and IsIsomorphism( c ) );

Print( "DERIVED COUNIT P1 PASS\n" );

# Units and counits on the projective generators, and triangle identities.

y1 := StalkFunctor( DE, 0 )( YonedaEmbeddingOfSourceCategory( SourceOfFunctor( T ) )( E_alg.E1 ) );;

y2 := StalkFunctor( DE, 0 )( YonedaEmbeddingOfSourceCategory( SourceOfFunctor( T ) )( E_alg.E2 ) );;

y3 := StalkFunctor( DE, 0 )( YonedaEmbeddingOfSourceCategory( SourceOfFunctor( T ) )( E_alg.E3 ) );;

y4 := StalkFunctor( DE, 0 )( YonedaEmbeddingOfSourceCategory( SourceOfFunctor( T ) )( E_alg.E4 ) );;

u1 := ApplyNaturalTransformation( unit, y1 );;

u2 := ApplyNaturalTransformation( unit, y2 );;

u3 := ApplyNaturalTransformation( unit, y3 );;

u4 := ApplyNaturalTransformation( unit, y4 );;

Assert( 0, IsWellDefined( u1 ) and IsIsomorphism( u1 ) );

Assert( 0, IsWellDefined( u2 ) and IsIsomorphism( u2 ) );

Assert( 0, IsWellDefined( u3 ) and IsIsomorphism( u3 ) );

Assert( 0, IsWellDefined( u4 ) and IsIsomorphism( u4 ) );

Print( "DERIVED UNITS ON FOUR GENERATORS PASS\n" );

x2 := StalkFunctor( DA, 0 )( P2 );;

x3 := StalkFunctor( DA, 0 )( P3 );;

x4 := StalkFunctor( DA, 0 )( P4 );;

Assert( 0, IsIsomorphism( ApplyNaturalTransformation( counit, x2 ) ) );

Assert( 0, IsIsomorphism( ApplyNaturalTransformation( counit, x3 ) ) );

Assert( 0, IsIsomorphism( ApplyNaturalTransformation( counit, x4 ) ) );

Print( "DERIVED COUNIT ON FOUR GENERATORS PASS\n" );

left_triangle := PreCompose( L( u1 ), ApplyNaturalTransformation( counit, L( y1 ) ) );;

Assert( 0, IsWellDefined( left_triangle ) and IsCongruentForMorphisms( left_triangle, IdentityMorphism( L( y1 ) ) ) );

Print( "LEFT TRIANGLE PASS\n" );

right_triangle := PreCompose( ApplyNaturalTransformation( unit, rx ), R( c ) );;

Assert( 0, IsWellDefined( right_triangle ) and IsCongruentForMorphisms( right_triangle, IdentityMorphism( rx ) ) );

Print( "RIGHT TRIANGLE PASS\n" );

# Recover the original two-term model of representables.

PShE := SourceOfFunctor( T );;

projectives := LocalizationFunctorByProjectiveObjects( UnderlyingCategory( DE ) );;

inverse_yoneda := EquivalenceFromFullSubcategoryOfProjectivesObjectsIntoAdditiveClosureOfSource( PShE );;

to_additive := ExtendFunctorToHomotopyCategoriesByCochains( inverse_yoneda );;

model := to_additive( projectives( UnderlyingCell( rx ) ) );;

KE := CapCategory( model );;

ACE := DefiningCategory( KE );;

E1 := StalkFunctor( KE, 0 )( [ E_alg.E1 ] / ACE );;

E2 := StalkFunctor( KE, 0 )( [ E_alg.E2 ] / ACE );;

E3 := StalkFunctor( KE, 0 )( [ E_alg.E3 ] / ACE );;

E4 := StalkFunctor( KE, 0 )( [ E_alg.E4 ] / ACE );;

seq_model := CreateStrongExceptionalSequence( [ E1, E2, E3, E4 ] );;

replacement := ReplacementFunctor( seq_model );;

convolution := ConvolutionFunctor( seq_model );;

simplified := convolution( replacement( model ) );;

comparison := ApplyNaturalTransformation( CounitOfConvolutionReplacementAdjunction( seq_model ), model );;

Assert( 0, IsWellDefined( simplified ) and IsIsomorphism( comparison ) );

Print( "COMPACT MODEL PASS: ", LowerBound( simplified ), "..", UpperBound( simplified ), "\n" );

Display( simplified[0] );

Display( simplified[1] );

Display( simplified^0 );

YE := ExtendFunctorToHomotopyCategoriesByCochains( ExtendFunctorToAdditiveClosureOfSource( YonedaEmbeddingOfSourceCategory( PShE ) ) );;

back := ExtendFunctorToHomotopyCategoriesByCochains( T )( YE( simplified ) );;

Assert( 0, CohomologySupport( back ) = [ 0 ] );

h0 := CohomologyAt( back, 0 );;

iso := BasisOfExternalHom( h0, P1 )[1];;

Assert( 0, IsWellDefined( iso ) and IsIsomorphism( iso ) );

Print( "COMPACT MODEL RECOVERS P1\n" );

# The original presheaves and morphism, now using the generic derived counit.

V := Target( PSh );;

Fmod := CreatePreSheafByValues( PSh,
    [ 2 / V, 2 / V, 1 / V, 4 / V ],
    [ HomalgMatrix( [ [ 0, 1 ], [ 0, 0 ] ], 2, 2, k ) / V,
      HomalgMatrix( [ [ 0, 0 ], [ 1, 0 ], [ 0, 1 ], [ 0, 0 ] ], 4, 2, k ) / V,
      HomalgMatrix( [ [ 0, 1 ] ], 1, 2, k ) / V,
      HomalgMatrix( [ [ 0 ], [ 1 ], [ 0 ], [ 0 ] ], 4, 1, k ) / V ] );;

Gmod := CreatePreSheafByValues( PSh,
    [ 0 / V, 4 / V, 2 / V, 1 / V ],
    [ HomalgZeroMatrix( 4, 0, k ) / V,
      HomalgMatrix( [ [ 0, 1, 0, 0 ] ], 1, 4, k ) / V,
      HomalgZeroMatrix( 2, 0, k ) / V,
      HomalgMatrix( [ [ 1, 0 ] ], 1, 2, k ) / V ] );;

psi := CreatePreSheafMorphismByValues( PSh, Fmod,
    [ HomalgZeroMatrix( 2, 0, k ) / V,
      HomalgMatrix( [ [ 0, 1, 0, 0 ], [ 0, 0, 0, 0 ] ], 2, 4, k ) / V,
      HomalgMatrix( [ [ 1, 0 ] ], 1, 2, k ) / V,
      HomalgMatrix( [ [ 0 ], [ 1 ], [ 0 ], [ 0 ] ], 4, 1, k ) / V ], Gmod );;

Assert( 0, IsWellDefined( Fmod ) and IsWellDefined( Gmod ) and IsWellDefined( psi ) );

Assert( 0, IsCongruentForMorphisms( PreCompose( ApplyNaturalTransformation( epsilon, Fmod ), psi ), PreCompose( T( H( psi ) ), ApplyNaturalTransformation( epsilon, Gmod ) ) ) );

Print( "ORIGINAL ORDINARY NATURALITY PASS\n" );

f0 := StalkFunctor( DA, 0 )( Fmod );;

g0 := StalkFunctor( DA, 0 )( Gmod );;

psi0 := StalkFunctor( DA, 0 )( psi );;

cf := ApplyNaturalTransformation( counit, f0 );;

cg := ApplyNaturalTransformation( counit, g0 );;

Assert( 0, IsWellDefined( cf ) and IsIsomorphism( cf ) and IsWellDefined( cg ) and IsIsomorphism( cg ) );

Print( "ORIGINAL F AND G DERIVED COUNIT PASS\n" );

Assert( 0, not IsBound( GAPInfo.PackagesLoaded.hecke ) );

Print( "HAPPEL CURRENT FUNCTORS PASS\n" );
