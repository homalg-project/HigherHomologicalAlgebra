# SPDX-License-Identifier: GPL-2.0-or-later
#! @Chapter Computational checks

#! @Section Bounded Cochains
#! @ExampleSession
#! gap> LoadPackage( "HomotopyCategories", false );;
#! gap> LoadPackage( "StableCategories", false );;
#! gap> # Finite-dimensional modules over the dual numbers.
#! gap> k := HomalgFieldOfRationals( );;
#! gap> B := k[PathCategory( FinQuiver( "co(v)[x:v->v]" ) )];;
#! gap> A := AlgebroidFromDataTables( B / [ B.x^2 ] );;
#! gap> C := PreSheaves( A : check_admissibility := true );;
#! gap> D := ComplexesCategoryByCochains( C : FinalizeCategory := false );;
#! gap> AddDegreewiseSplitExactStructure( D );
#! gap> Finalize( D );;
#! gap> S := StableCategoryOfFrobeniusCategory( D );;
#! gap> K := HomotopyCategoryByCochains( C );;
#! gap> IsIdenticalObj( AmbientCategory( K ), D );
#! true
#! gap> eq := IsCongruentForMorphisms;;
#! gap> # Multiplication by x up to a nonzero scalar, via the simple M.
#! gap> V := 1 / Target( C );;
#! gap> M := CreatePreSheafByValues( C, Pair( [ V ], [ ZeroMorphism( V, V ) ] ) );;
#! gap> P := IndecomposableProjectiveObjects( C )[1];;
#! gap> top := BasisOfExternalHom( P, M )[1];;
#! gap> socle := BasisOfExternalHom( M, P )[1];;
#! gap> x := PreCompose( top, socle );;
#! gap> not IsZeroForMorphisms( x ) and IsZeroForMorphisms( PreCompose( x, x ) );
#! true
#! gap> IsEpimorphism( top ) and not IsDeflation( CreateComplexMorphism( D, top, 0 ) );
#! true
#! gap> # T is concentrated in degrees 0 and 1. The homotopy h^1 = id_P
#! gap> # gives f = dh + hd, whereas g induces zero on cohomology only.
#! gap> T := CreateComplex( D, [ x ], 0 );;
#! gap> f := CreateComplexMorphism( D, T, [ x, x ], 0, T );;
#! gap> g := CreateComplexMorphism( D, T, [ x, ZeroMorphism( P, P ) ], 0, T );;
#! gap> IsWellDefined( f ) and IsWellDefined( g );
#! true
#! gap> not IsZeroForMorphisms( f ) and not IsZeroForMorphisms( g );
#! true
#! gap> eq( f[0], PreCompose( T^0, IdentityMorphism( P ) ) );
#! true
#! gap> eq( f[1], PreCompose( IdentityMorphism( P ), T^0 ) );
#! true
#! gap> ForAll( [ 0, 1 ], n -> IsZeroForMorphisms( CohomologyFunctorialAt( g, n ) ) );
#! true
#! gap> # StableCategories computes factorizations through sums of disks.
#! gap> # These are split degree by degree, but not as cochain maps.
#! gap> i := InflationIntoSomeExactInjectiveObject( T );;
#! gap> p := DeflationFromSomeExactProjectiveObject( T );;
#! gap> IsWellDefined( i ) and IsWellDefined( p );
#! true
#! gap> IsInflation( i ) and not IsSplitMonomorphism( i );
#! true
#! gap> IsDeflation( p ) and not IsSplitEpimorphism( p );
#! true
#! gap> IsConflationPair( i, ExactCokernelProjection( i ) );
#! true
#! gap> IsConflationPair( ExactKernelEmbedding( p ), p );
#! true
#! gap> a := LiftAlongDeflationFromSomeExactProjectiveObject( f );;
#! gap> b := ColiftAlongInflationIntoSomeExactInjectiveObject( f );;
#! gap> eq( PreCompose( a, p ), f ) and eq( PreCompose( i, b ), f );
#! true
#! gap> # Independently check the witness returned by HomotopyCategories.
#! gap> IsHomotopicToZeroMorphism( f ) and not IsHomotopicToZeroMorphism( g );
#! true
#! gap> h := WitnessForBeingHomotopicToZeroMorphism( f / K );;
#! gap> for n in [ 0, 1 ] do
#! >     Assert( 0, eq( f[n], PreCompose( h[n], T^(n-1) ) + PreCompose( T^n, h[n+1] ) ) );
#! > od;
#! gap> Length( BasisOfExternalHom( T, T ) ) = 3;
#! true
#! gap> for Q in [ S, K ] do
#! >     Assert( 0, IsZeroForMorphisms( f / Q ) and not IsZeroForMorphisms( g / Q ) );
#! >     Assert( 0, eq( (g + f) / Q, g / Q ) );
#! >     Assert( 0, IsZeroForObjects( Source( p ) / Q ) and IsZeroForObjects( Target( i ) / Q ) );
#! >     Assert( 0, Length( BasisOfExternalHom( T / Q, T / Q ) ) = 2 );
#! > od;
#! gap> F := StableHomotopyEquivalence( S );;
#! gap> G := InverseForMorphisms( F );;
#! gap> IsIdenticalObj( InverseForMorphisms( G ), F );
#! true
#! gap> eq( F( (g + f) / S ), g / K ) and eq( G( (g + f) / K ), g / S );
#! true
#! gap> eta := CommutativityNaturalTransformationWithShiftFunctor( F );;
#! gap> eps := CommutativityNaturalTransformationWithShiftFunctor( G );;
#! gap> L := CreateComplex( D, P, 0 );;
#! gap> a := CreateComplexMorphism( D, T, [ IdentityMorphism( P ) ], 0, L );;
#! gap> IsWellDefined( a );
#! true
#! gap> for v in [ g, a, g + f ] do
#! >     for b in [ [ F, G, eta, v / S ], [ G, F, eps, v / K ] ] do
#! >         H := b[1];
#! >         R := b[2];
#! >         e := b[3];
#! >         w := b[4];
#! >         objX := Source( w );
#! >         Y := Target( w );
#! >         Assert( 0, eq( H( IdentityMorphism( objX ) ), IdentityMorphism( H( objX ) ) ) );
#! >         Assert( 0, IsEqualForObjects( R( H( objX ) ), objX ) and eq( R( H( w ) ), w ) );
#! >         Assert( 0, eq( PreCompose( H( ShiftOfMorphism( w ) ), e( Y ) ),
#! >             PreCompose( e( objX ), ShiftOfMorphism( H( w ) ) ) ) );
#! >         Assert( 0, eq( PreCompose( R( e( objX ) ),
#! >             CommutativityNaturalTransformationWithShiftFunctor( R )( H( objX ) ) ),
#! >             IdentityMorphism( ShiftOfObject( objX ) ) ) );
#! >     od;
#! > od;
#! gap> # Compare suspension with the signed shift. On I(T)^n the map
#! gap> # (a,b) -> a - d^n b annihilates i, so descends to its cokernel.
#! gap> J := Target( i );;
#! gap> W := UnderlyingCell( ShiftOfObject( T / K ) );;
#! gap> r := CreateComplexMorphism( D, J,
#! >     n -> UniversalMorphismFromDirectSum( [ IdentityMorphism( T[n+1] ), -(T^n) ] ), W );;
#! gap> sigma := ExactCokernelColift( i, r );;
#! gap> eq( sigma, UnderlyingCell( eta( T / S ) ) );
#! true
#! gap> eq( PreCompose( sigma, UnderlyingCell( eps( T / K ) ) ), IdentityMorphism( Source( sigma ) ) );
#! true
#! gap> eq( PreCompose( UnderlyingCell( eps( T / K ) ), sigma ), IdentityMorphism( W ) );
#! true
#! gap> IsEqualForObjects( Source( sigma ), UnderlyingCell( ShiftOfObject( T / S ) ) );
#! true
#! gap> IsWellDefined( sigma ) and IsIsomorphism( sigma );
#! true
#! gap> # The compatible pair ((a,b) -> (a-db,g b), y -> (0,y))
#! gap> # identifies the exact pushout with the ordinary mapping cone of g.
#! gap> objZ := UnderlyingCell( StandardConeObject( g / K ) );;
#! gap> j := UnderlyingCell( MorphismIntoStandardConeObject( g / K ) );;
#! gap> q := UnderlyingCell( MorphismFromStandardConeObject( g / K ) );;
#! gap> l := CreateComplexMorphism( D, J, n -> UniversalMorphismIntoDirectSum( [ r[n],
#! >     PreCompose( ProjectionInFactorOfDirectSum( [ T[n+1], T[n] ], 2 ), g[n] ) ] ), objZ );;
#! gap> u := UniversalMorphismFromExactPushout( i, g, l, j );;
#! gap> IsEqualForObjects( Source( u ), UnderlyingCell( StandardConeObject( g / S ) ) );
#! true
#! gap> IsWellDefined( u ) and IsIsomorphism( u );
#! true
#! gap> eq( PreCompose( UnderlyingCell( MorphismIntoStandardConeObject( g / S ) ), u ), j );
#! true
#! gap> Assert( 0, eq( PreCompose( u, q ),
#! >     PreCompose( UnderlyingCell( MorphismFromStandardConeObject( g / S ) ), sigma ) ) );;
#! gap> # Recover a degreewise split conflation and its triangle.
#! gap> tri := ConflationFromExactTriangle( StandardExactTriangle( g / S ) );;
#! gap> IsConflationPair( tri.inflation, tri.deflation );
#! true
#! gap> IsWellDefined( tri.toOriginal ) and IsWellDefined( tri.fromOriginal );
#! true
#! gap> eq( PreCompose( tri.toOriginal, tri.fromOriginal ), IdentityMorphism( tri.triangle ) );
#! true
#! gap> # Compare CAP's transported triangles with the standard ones.
#! gap> tri := ExtendFunctorToCategoryOfTriangles( F )( StandardExactTriangle( g / S ) );;
#! gap> eq( tri^0, g / K );
#! true
#! gap> eq( PreCompose( tri^1, u / K ), j / K );
#! true
#! gap> eq( PreCompose( u / K, q / K ), tri^2 );
#! true
#! gap> tri := ExtendFunctorToCategoryOfTriangles( G )( StandardExactTriangle( g / K ) );;
#! gap> eq( tri^0, g / S );
#! true
#! gap> eq( PreCompose( MorphismIntoStandardConeObject( g / S ), u / S ), tri^1 );
#! true
#! gap> eq( PreCompose( u / S, tri^2 ), MorphismFromStandardConeObject( g / S ) );
#! true
#! @EndExampleSession

#! @Section Exact Structures
#! @ExampleSession
#! gap> LoadPackage( "StableCategories", false );;
#! gap> k := HomalgFieldOfRationals( );;
#! gap> eq := IsCongruentForMorphisms;;
#! gap> # Distinct presentations avoid sharing a cached CAP category.
#! gap> for split in [ false, true ] do
#! >     if split then
#! >         B := k[PathCategory( FinQuiver( "split(s)[x:s->s]" ) )];
#! >     else
#! >         B := k[PathCategory( FinQuiver( "usual(u)[x:u->u]" ) )];
#! >     fi;
#! >     A := AlgebroidFromDataTables( B / [ B.x^2 ] );
#! >     C := PreSheaves( A : check_admissibility := true, FinalizeCategory := false );
#! >     if split then
#! >         AddSplitExactStructure( C );
#! >     else
#! >         AddExactStructureFromAbelianCategory( C );
#! >         AddFrobeniusStructure( C, MonomorphismIntoInjectiveEnvelopeObject, EpimorphismFromProjectiveCoverObject );
#! >     fi;
#! >     Finalize( C );
#! >     Assert( 0, IsExactCategory( C ) and IsFrobeniusCategory( C ) );
#! >     Assert( 0, CanCompute( C, "ExactPushout" ) and CanCompute( C, "ExactFiberProduct" ) );
#! >     V := 1 / Target( C );
#! >     M := CreatePreSheafByValues( C, Pair( [ V ], [ ZeroMorphism( V, V ) ] ) );
#! >     # The nonsplit self-extension is short exact in the ambient abelian category.
#! >     e := EpimorphismFromProjectiveCoverObject( M );
#! >     j := KernelEmbedding( e );
#! >     Assert( 0, IsMonomorphism( j ) and IsEpimorphism( e ) );
#! >     Assert( 0, IsInflation( j ) = (not split) and IsDeflation( e ) = (not split) );
#! >     Assert( 0, IsConflationPair( j, e ) = (not split) );
#! >     Assert( 0, IsExactProjectiveObject( M ) = split and IsExactInjectiveObject( M ) = split );
#! >     Assert( 0, IsExactProjectiveObject( Source( e ) ) and IsExactInjectiveObject( Source( e ) ) );
#! >     Assert( 0, IsConflationPair( Opposite( e ), Opposite( j ) ) = (not split) );
#! >     j := InflationIntoSomeExactInjectiveObject( M );
#! >     e := DeflationFromSomeExactProjectiveObject( M );
#! >     Assert( 0, IsConflationPair( j, ExactCokernelProjection( j ) ) );
#! >     Assert( 0, IsConflationPair( ExactKernelEmbedding( e ), e ) );
#! >     Assert( 0, not IsConflationPair( IdentityMorphism( M ), IdentityMorphism( M ) ) );
#! >     Assert( 0, IsLiftableAlongDeflationFromSomeExactProjectiveObject( e ) );
#! >     Assert( 0, IsColiftableAlongInflationIntoSomeExactInjectiveObject( j ) );
#! >     Assert( 0, eq( PreCompose( LiftAlongDeflationFromSomeExactProjectiveObject( e ), e ), e ) );
#! >     Assert( 0, eq( PreCompose( j, ColiftAlongInflationIntoSomeExactInjectiveObject( j ) ), j ) );
#! >     u := InjectionOfFirstCofactorOfExactPushout( j, j );
#! >     v := InjectionOfSecondCofactorOfExactPushout( j, j );
#! >     Assert( 0, IsInflation( v ) and eq( PreCompose( j, u ), PreCompose( j, v ) ) );
#! >     t := UniversalMorphismFromExactPushout( j, j, u, v );
#! >     Assert( 0, eq( t, IdentityMorphism( ExactPushout( j, j ) ) ) );
#! >     a := ProjectionInFirstFactorOfExactFiberProduct( e, e );
#! >     b := ProjectionInSecondFactorOfExactFiberProduct( e, e );
#! >     Assert( 0, IsDeflation( b ) and eq( PreCompose( a, e ), PreCompose( b, e ) ) );
#! >     t := UniversalMorphismIntoExactFiberProduct( e, e, a, b );
#! >     Assert( 0, eq( t, IdentityMorphism( ExactFiberProduct( e, e ) ) ) );
#! >     # Both approximation systems are derived from the exact structure.
#! >     L := StableCategoryByClassOfLiftingObjects( C );
#! >     J := StableCategoryByClassOfColiftingObjects( C );
#! >     P := LiftingObject( M );
#! >     I := ColiftingObject( M );
#! >     Assert( 0, IsEqualForObjects( P, Source( e ) ) and IsEqualForObjects( I, Target( j ) ) );
#! >     Assert( 0, eq( MorphismFromLiftingObjectWithGivenLiftingObject( M, P ), e ) );
#! >     Assert( 0, eq( MorphismToColiftingObjectWithGivenColiftingObject( M, I ), j ) );
#! >     Assert( 0, eq( PreCompose( SectionOfMorphismFromLiftingObject( P ),
#! >         MorphismFromLiftingObject( P ) ), IdentityMorphism( P ) ) );
#! >     Assert( 0, eq( PreCompose( MorphismToColiftingObject( I ),
#! >         RetractionOfMorphismToColiftingObject( I ) ), IdentityMorphism( I ) ) );
#! >     Assert( 0, IsZeroForObjects( M / L ) = split and IsZeroForObjects( M / J ) = split );
#! >     Assert( 0, IsZeroForMorphisms( e / L ) and IsZeroForMorphisms( j / J ) );
#! >     S := StableCategoryOfFrobeniusCategory( C );
#! >     Assert( 0, IsZeroForObjects( M / S ) = split );
#! >     if split then
#! >         Assert( 0, IsEmpty( BasisOfExternalHom( M / S, M / S ) ) );
#! >     else
#! >         Assert( 0, Length( BasisOfExternalHom( M / S, M / S ) ) = 1 );
#! >     fi;
#! >     Assert( 0, IsZeroForObjects( StandardConeObject( IdentityMorphism( M / S ) ) ) );
#! > od;
#! @EndExampleSession

#! @Section Triangle Witnesses
#! @ExampleSession
#! gap> LoadPackage( "StableCategories", false );;
#! gap> k := HomalgFieldOfRationals( );;
#! gap> B := k[PathCategory( FinQuiver( "tri(v)[x:v->v]" ) )];;
#! gap> A := AlgebroidFromDataTables( B / [ B.x^3 ] );;
#! gap> C := PreSheaves( A : check_admissibility := true, FinalizeCategory := false );;
#! gap> AddExactStructureFromAbelianCategory( C );
#! gap> AddFrobeniusStructure( C, MonomorphismIntoInjectiveEnvelopeObject, EpimorphismFromProjectiveCoverObject );
#! gap> Finalize( C );;
#! gap> V := 1 / Target( C );;
#! gap> M := CreatePreSheafByValues( C, Pair( [ V ], [ ZeroMorphism( V, V ) ] ) );;
#! gap> S := StableCategoryOfFrobeniusCategory( C );;
#! gap> objX := M / S;;
#! gap> Y := InverseShiftOfObject( objX );;
#! gap> f := BasisOfExternalHom( Y, objX )[1];;
#! gap> g := BasisOfExternalHom( objX, Y )[1];;
#! gap> eq := IsCongruentForMorphisms;;
#! gap> j := MorphismIntoStandardConeObject;;
#! gap> q := MorphismFromStandardConeObject;;
#! gap> # Compare (a,b,c) to the standard triangle of a, in both directions.
#! gap> check := function ( a, b, c, into, from )
#! >     Assert( 0, IsWellDefined( into ) and IsWellDefined( from ) );
#! >     Assert( 0, eq( PreCompose( into, from ), IdentityMorphism( Target( b ) ) ) );
#! >     Assert( 0, eq( PreCompose( from, into ), IdentityMorphism( StandardConeObject( a ) ) ) );
#! >     Assert( 0, eq( PreCompose( b, into ), j( a ) ) );
#! >     Assert( 0, eq( PreCompose( into, q( a ) ), c ) );
#! >     Assert( 0, eq( PreCompose( j( a ), from ), b ) );
#! >     Assert( 0, eq( PreCompose( from, c ), q( a ) ) );
#! > end;;
#! gap> # The identity triangle with a nonzero third object admits a
#! gap> # comparison with the standard cone, but that map is not invertible.
#! gap> # With all three arrows zero the comparison system has no solution.
#! gap> for a in [ IdentityMorphism( objX ), ZeroMorphism( objX, objX ) ] do
#! >     b := ZeroMorphism( objX, objX );
#! >     c := ZeroMorphism( objX, ShiftOfObject( objX ) );
#! >     Assert( 0, not IsExactTriangle( a, b, c ) );
#! >     Assert( 0, WitnessIsomorphismIntoStandardConeObject( a, b, c ) = fail );
#! >     Assert( 0, WitnessIsomorphismFromStandardConeObject( a, b, c ) = fail );
#! >     t := ExactTriangle( CategoryOfExactTriangles( S ), a, b, c );
#! >     Assert( 0, not IsWellDefined( t ) );
#! >     Assert( 0, ConflationFromExactTriangle( t ) = fail );
#! >     Assert( 0, WitnessIsomorphismIntoStandardExactTriangle( t ) = fail );
#! >     Assert( 0, WitnessIsomorphismFromStandardExactTriangle( t ) = fail );
#! > od;
#! gap> # Transport the standard triangle by minus the identity on the cone.
#! gap> a := ZeroMorphism( objX, objX );;
#! gap> b := -j( a );;
#! gap> c := -q( a );;
#! gap> IsExactTriangle( a, b, c );
#! true
#! gap> check( a, b, c, WitnessIsomorphismIntoStandardConeObject( a, b, c ),
#! >     WitnessIsomorphismFromStandardConeObject( a, b, c ) );;
#! gap> # The chosen injective conflation has connecting map -id, not +id.
#! gap> i := InflationIntoSomeExactInjectiveObject( M );;
#! gap> p := ExactCokernelProjection( i );;
#! gap> t := ExactTriangleFromConflation( S, i, p );;
#! gap> eq( t^2, -IdentityMorphism( ShiftOfObject( objX ) ) );
#! true
#! gap> eq( t^2, ConnectingMorphismOfConflation( S, i, p ) );
#! true
#! gap> IsExactTriangle( t^0, t^1, t^2 );
#! true
#! gap> m := MorphismOfExactTrianglesFromMorphismOfConflations( t, -IdentityMorphism( M ),
#! >     -IdentityMorphism( Target( i ) ), -IdentityMorphism( Target( p ) ), t );;
#! gap> IsWellDefined( m );
#! true
#! gap> for original in [ t, StandardExactTriangle( f ), ExactTriangle( CategoryOfExactTriangles( S ), a, b, c ) ] do
#! >     data := ConflationFromExactTriangle( original );
#! >     Assert( 0, IsConflationPair( data.inflation, data.deflation ) );
#! >     Assert( 0, IsWellDefined( data.toOriginal ) and IsWellDefined( data.fromOriginal ) );
#! >     Assert( 0, eq( PreCompose( data.toOriginal, data.fromOriginal ), IdentityMorphism( data.triangle ) ) );
#! >     Assert( 0, eq( PreCompose( data.fromOriginal, data.toOriginal ), IdentityMorphism( original ) ) );
#! >     check( data.triangle^0, data.triangle^1, data.triangle^2,
#! >         WitnessIsomorphismIntoStandardExactTriangle( data.triangle )[2],
#! >         WitnessIsomorphismFromStandardExactTriangle( data.triangle )[2] );
#! > od;
#! gap> # For the nonsplit extension of the simple by itself over Q[x]/(x^3),
#! gap> # all three stable arrows are nonzero. Compare with the unsigned map
#! gap> # induced on cokernels by the extension into the injective envelope.
#! gap> i := UnderlyingCell( g );;
#! gap> p := ExactCokernelProjection( i );;
#! gap> t := ExactTriangleFromConflation( S, i, p );;
#! gap> a := InflationIntoSomeExactInjectiveObject( Source( i ) );;
#! gap> b := ExactInjectiveColift( i, a );;
#! gap> c := ColiftAlongDeflation( p, PreCompose( b, ExactCokernelProjection( a ) ) ) / S;;
#! gap> not IsZeroForMorphisms( t^0 ) and not IsZeroForMorphisms( t^1 );
#! true
#! gap> eq( t^2, -c ) and not eq( t^2, c );
#! true
#! gap> check( t^0, t^1, t^2, WitnessIsomorphismIntoStandardExactTriangle( t )[2],
#! >     WitnessIsomorphismFromStandardExactTriangle( t )[2] );;
#! gap> # The split extension has zero connecting class.
#! gap> i := InjectionOfCofactorOfDirectSum( [ M, M ], 1 );;
#! gap> p := ProjectionInFactorOfDirectSum( [ M, M ], 2 );;
#! gap> IsZeroForMorphisms( ConnectingMorphismOfConflation( S, i, p ) );
#! true
#! gap> rotate := function ( a )
#! >     check( j( a ), q( a ), -ShiftOfMorphism( a ),
#! >         WitnessIsomorphismIntoStandardConeObjectByRotationAxiom( a ),
#! >         WitnessIsomorphismFromStandardConeObjectByRotationAxiom( a ) );
#! >     check( DomainMorphismByInverseRotationAxiom( a ), a, MorphismFromConeObjectByInverseRotationAxiom( a ),
#! >         WitnessIsomorphismIntoStandardConeObjectByInverseRotationAxiom( a ),
#! >         WitnessIsomorphismFromStandardConeObjectByInverseRotationAxiom( a ) );
#! > end;;
#! gap> octahedron := function ( a, b, c )
#! >     local u, v, w;
#! >     u := DomainMorphismByOctahedralAxiom( a, b, c );
#! >     v := MorphismIntoConeObjectByOctahedralAxiom( a, b, c );
#! >     w := MorphismFromConeObjectByOctahedralAxiom( a, b, c );
#! >     Assert( 0, eq( PreCompose( j( a ), u ), PreCompose( b, j( c ) ) ) );
#! >     Assert( 0, eq( PreCompose( u, q( c ) ), q( a ) ) );
#! >     Assert( 0, eq( PreCompose( j( c ), v ), j( b ) ) );
#! >     Assert( 0, eq( PreCompose( v, q( b ) ), PreCompose( q( c ), ShiftOfMorphism( a ) ) ) );
#! >     Assert( 0, eq( w, PreCompose( q( b ), ShiftOfMorphism( j( a ) ) ) ) );
#! >     check( u, v, w,
#! >         WitnessIsomorphismIntoStandardConeObjectByOctahedralAxiom( a, b, c ),
#! >         WitnessIsomorphismFromStandardConeObjectByOctahedralAxiom( a, b, c ) );
#! > end;;
#! gap> not eq( ShiftOfMorphism( f ), -ShiftOfMorphism( f ) );
#! true
#! gap> rotate( f );
#! gap> rotate( g );
#! gap> rotate( IdentityMorphism( objX ) );
#! gap> h := PreCompose( f, g );;
#! gap> not IsZeroForMorphisms( UnderlyingCell( h ) );
#! true
#! gap> IsZeroForMorphisms( h );
#! true
#! gap> octahedron( f, g, h );
#! gap> octahedron( f, g, ZeroMorphism( Y, Y ) );
#! gap> # Nonzero connecting map and a non-strict shift adjunction.
#! gap> z := ZeroMorphism( objX, objX );;
#! gap> octahedron( z, z, z );
#! gap> not IsZeroForMorphisms( MorphismFromConeObjectByOctahedralAxiom( z, z, z ) );
#! true
#! gap> mixed := DirectSum( [ M, Source( EpimorphismFromProjectiveCoverObject( M ) ) ] ) / S;;
#! gap> rotate( ZeroMorphism( mixed, Y ) );
#! gap> # Exercise the public triangle constructors including their cached witnesses.
#! gap> for t in [ Rotation( StandardExactTriangle( f ) : compute_witnesses := true ),
#! >            InverseRotation( StandardExactTriangle( g ) : compute_witnesses := true ),
#! >            ExactTriangleByOctahedralAxiom( f, g, ZeroMorphism( Y, Y ) : compute_witnesses := true ) ] do
#! >     Assert( 0, HasWitnessIsomorphismIntoStandardExactTriangle( t ) );
#! >     Assert( 0, HasWitnessIsomorphismFromStandardExactTriangle( t ) );
#! >     Assert( 0, IsWellDefined( WitnessIsomorphismIntoStandardExactTriangle( t ) ) );
#! >     Assert( 0, IsWellDefined( WitnessIsomorphismFromStandardExactTriangle( t ) ) );
#! > od;
#! gap> # Transport along witnesses when the input triangle is not standard.
#! gap> t := Rotation( StandardExactTriangle( f ) : compute_witnesses := true );;
#! gap> for triangle in [ Rotation( t : compute_witnesses := true ),
#! >                InverseRotation( t : compute_witnesses := true ),
#! >                ExactTriangleByOctahedralAxiom( t, StandardExactTriangle( t ^ 1 ),
#! >                    StandardExactTriangle( PreCompose( t ^ 0, t ^ 1 ) ) : compute_witnesses := true ) ] do
#! >     Assert( 0, IsWellDefined( WitnessIsomorphismIntoStandardExactTriangle( triangle ) ) );
#! >     Assert( 0, IsWellDefined( WitnessIsomorphismFromStandardExactTriangle( triangle ) ) );
#! > od;
#! @EndExampleSession
