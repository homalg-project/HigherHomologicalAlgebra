# SPDX-License-Identifier: GPL-2.0-or-later
#! @Chapter Computational checks

#! @Section Adelman
#! @ExampleSession
#! gap> LoadPackage( "FreydCategoriesForCAP", false );;
#! gap> LoadPackage( "StableCategories", false );;
#! gap> V := MatrixCategory( HomalgFieldOfRationals( ) );;
#! gap> S := AdelmanCategoryAsStableCategory( V, "lifting" );;
#! gap> T := AdelmanCategoryAsStableCategory( V );;
#! gap> C := AmbientCategory( S );;
#! gap> IsIdenticalObj( C, AmbientCategory( T ) );
#! true
#! gap> eq := IsCongruentForMorphisms;;
#! gap> U := 1 / V;;
#! gap> id := IdentityMorphism( U );;
#! gap> z := ZeroMorphism( U, U );;
#! gap> d := [ U, U, U ];;
#! gap> i := n -> InjectionOfCofactorOfDirectSum( d, n );;
#! gap> p := n -> ProjectionInFactorOfDirectSum( d, n );;
#! gap> diagram := { a, b } -> CreatePreSheafByValues( C,
#! >     Pair( [ Source( a ), Target( a ), Target( b ) ], [ a, b ] ) );;
#! gap> # objX is a complex. Y has nonzero composite, as allowed by Adelman.
#! gap> a := i( 1 );;
#! gap> b := p( 2 );;
#! gap> objX := diagram( a, b );;
#! gap> Y := diagram( a, p( 1 ) );;
#! gap> IsWellDefined( objX ) and IsWellDefined( Y ) and eq( PreCompose( a, p( 1 ) ), id );
#! true
#! gap> # This middle map needs both summands of the Adelman ideal.
#! gap> m := PreCompose( p( 1 ), a ) + PreCompose( b, i( 2 ) );;
#! gap> not IsLiftable( m, a ) and not IsColiftable( b, m );
#! true
#! gap> f := CreatePreSheafMorphismByValues( C, objX, [ id, m, id ], objX );;
#! gap> g := IdentityMorphism( objX );;
#! gap> h := CreatePreSheafMorphismByValues( C, objX, [ z, PreCompose( p( 3 ), i( 3 ) ), z ], Y );;
#! gap> IsWellDefined( f ) and IsWellDefined( h ) and not IsZeroForMorphisms( f );
#! true
#! gap> l := MorphismToColiftingObject( objX );;
#! gap> r := MorphismFromLiftingObject( objX );;
#! gap> IsWellDefined( l ) and IsWellDefined( r );
#! true
#! gap> eq( PreCompose( l, WitnessForBeingColiftableAlongMorphismToColiftingObject( f ) ), f );
#! true
#! gap> eq( PreCompose( WitnessForBeingLiftableAlongMorphismFromLiftingObject( f ), r ), f );
#! true
#! gap> # A zero middle map does not force the outer components to vanish.
#! gap> objZ := diagram( z, z );;
#! gap> outer := CreatePreSheafMorphismByValues( C, objZ, [ id, z, id ], objZ );;
#! gap> IsWellDefined( outer ) and not IsZeroForMorphisms( outer );
#! true
#! gap> Assert( 0, eq( PreCompose( MorphismToColiftingObject( objZ ),
#! >     WitnessForBeingColiftableAlongMorphismToColiftingObject( outer ) ), outer ) );;
#! gap> Assert( 0, eq( PreCompose( WitnessForBeingLiftableAlongMorphismFromLiftingObject( outer ),
#! >     MorphismFromLiftingObject( objZ ) ), outer ) );;
#! gap> for H in [ S, T ] do
#! >     F := StableAdelmanEquivalence( H );
#! >     G := InverseForMorphisms( F );
#! >     Assert( 0, IsIdenticalObj( InverseForMorphisms( G ), F ) );
#! >     Assert( 0, IsZeroForMorphisms( outer / H ) and not IsZeroForObjects( objZ / H ) );
#! >     Assert( 0, IsZeroForMorphisms( f / H ) and not IsZeroForMorphisms( g / H ) );
#! >     Assert( 0, not IsZeroForMorphisms( h / H ) and eq( (g + f) / H, g / H ) );
#! >     Assert( 0, IsZeroForObjects( Target( l ) / H ) and IsZeroForObjects( Source( r ) / H ) );
#! >     Assert( 0, Length( BasisOfExternalHom( objX / H, objX / H ) ) = 1 );
#! >     Assert( 0, eq( F( PreCompose( (g + f) / H, h / H ) ), PreCompose( F( (g + f) / H ), F( h / H ) ) ) );
#! >     for w in [ f, g, g + f, h, outer, IdentityMorphism( Y ) ] do
#! >         v := F( w / H );
#! >         Assert( 0, IsWellDefined( v ) and IsZeroForMorphisms( v ) = IsZeroForMorphisms( w / H ) );
#! >         Assert( 0, eq( G( v ), w / H ) and eq( F( G( v ) ), v ) );
#! >     od;
#! >     Assert( 0, IsEqualForObjects( G( F( Y / H ) ), Y / H ) );
#! >     Assert( 0, eq( F( g / H ), IdentityMorphism( F( objX / H ) ) ) );
#! >     native := AdelmanCategoryObject( a, b );
#! >     t := AdelmanCategoryMorphism( native, m, native );
#! >     Assert( 0, IsZeroForMorphisms( t ) and IsZeroForMorphisms( G( t ) ) );
#! >     Assert( 0, eq( F( G( t ) ), t ) );
#! > od;
#! gap> # A nonsplit map distinguishes arbitrary pairs from complexes even
#! gap> # when the middle identity factors through just one adjacent arrow.
#! gap> k := HomalgFieldOfRationals( );;
#! gap> B := k[PathCategory( FinQuiver( "adreg(v)[x:v->v]" ) )];;
#! gap> A := AlgebroidFromDataTables( B / [ B.x^2 ] );;
#! gap> V := PreSheaves( A : check_admissibility := true );;
#! gap> P := IndecomposableProjectiveObjects( V )[1];;
#! gap> U := 1 / Target( V );;
#! gap> M := CreatePreSheafByValues( V, Pair( [ U ], [ ZeroMorphism( U, U ) ] ) );;
#! gap> x := PreCompose( BasisOfExternalHom( P, M )[1], BasisOfExternalHom( M, P )[1] );;
#! gap> id := IdentityMorphism( P );;
#! gap> not IsZeroForMorphisms( x ) and IsZeroForMorphisms( PreCompose( x, x ) );
#! true
#! gap> S := AdelmanCategoryAsStableCategory( V, "lifting" );;
#! gap> T := AdelmanCategoryAsStableCategory( V );;
#! gap> C := AmbientCategory( S );;
#! gap> pair := { a, b } -> CreatePreSheafByValues( C, Pair( [ P, P, P ], [ a, b ] ) );;
#! gap> objX := pair( id, x );;
#! gap> Y := pair( x, id );;
#! gap> IsZeroForObjects( objX / T ) and IsZeroForObjects( Y / S );
#! true
#! gap> IsZeroForObjects( objX / S ) and IsZeroForObjects( Y / T );
#! true
#! @EndExampleSession

#! @Section Arrows
#! @Example
LoadPackage( "StableCategories", false );;
k := HomalgFieldOfRationals( );;
A := AlgebroidFromDataTables( k[PathCategory( FinQuiver( "q(s,t)[a:s->t]" ) )] );;
C := PreSheaves( A : check_admissibility := true, FinalizeCategory := false );;
AddExactStructureFromAbelianCategory( C );
AddDeflationFromSomeExactProjectiveObject( C, { cat, objX } -> EpimorphismFromProjectiveCoverObject( objX ) );
AddInflationIntoSomeExactInjectiveObject( C, { cat, objX } -> MonomorphismIntoInjectiveEnvelopeObject( objX ) );
Finalize( C );;
#! gap> # The two quotients kill different indecomposables for the A2 quiver.
L := StableCategoryByClassOfLiftingObjects( C, EpimorphismFromProjectiveCoverObject );;
J := StableCategoryByClassOfColiftingObjects( C, MonomorphismIntoInjectiveEnvelopeObject );;
projectives := IndecomposableProjectiveObjects( C );;
injectives := IndecomposableInjectiveObjects( C );;
ForAll( projectives, M -> IsZeroForObjects( M / L ) );
#! true
ForAll( injectives, M -> IsZeroForObjects( M / J ) );
#! true
Number( projectives, M -> IsZeroForObjects( M / J ) ) = 1;
#! true
Number( injectives, M -> IsZeroForObjects( M / L ) ) = 1;
#! true
#! gap> # No Frobenius assumption. Compare the installed systems with the callbacks.
R := StableCategoryByClassOfLiftingObjects( C );;
Q := StableCategoryByClassOfColiftingObjects( C );;
Assert( 0, ForAll( Concatenation( projectives, injectives ), objX ->
    IsZeroForObjects( objX / R ) = IsZeroForObjects( objX / L ) and
    IsZeroForObjects( objX / Q ) = IsZeroForObjects( objX / J ) and
    IsLiftingObject( objX ) = IsExactProjectiveObject( objX ) and
    IsColiftingObject( objX ) = IsExactInjectiveObject( objX ) ) );;
#! @EndExample

#! @Section Dual Numbers
#! @ExampleSession
#! gap> LoadPackage( "StableCategories", false );;
#! gap> # The simple module over Q[x]/(x^2) has trivial loop action.
#! gap> k := HomalgFieldOfRationals( );;
#! gap> q := FinQuiver( "q(o)[x:o->o]" );;
#! gap> B := k[PathCategory( q )];;
#! gap> A := AlgebroidFromDataTables( B / [ B.x^2 ] );;
#! gap> C := PreSheaves( A : check_admissibility := true );;
#! gap> V := 1 / Target( C );;
#! gap> M := CreatePreSheafByValues( C, Pair( [ V ], [ ZeroMorphism( V, V ) ] ) );;
#! gap> i := MonomorphismIntoInjectiveEnvelopeObject;;
#! gap> p := EpimorphismFromProjectiveCoverObject;;
#! gap> S := StableCategoryOfFrobeniusCategory( C, i, p );;
#! gap> objX := M / S;;
#! gap> P := Source( p( M ) ) / S;;
#! gap> f := IdentityMorphism( objX );;
#! gap> not IsZeroForMorphisms( f );
#! true
#! gap> IsZeroForObjects( P );
#! true
#! gap> IsCongruentForMorphisms( ShiftOfMorphism( f ), IdentityMorphism( ShiftOfObject( objX ) ) );
#! true
#! gap> IsCongruentForMorphisms( InverseShiftOfMorphism( f ), IdentityMorphism( InverseShiftOfObject( objX ) ) );
#! true
#! gap> for a in [ -2, 0, 2 ] do
#! >     Assert( 0, IsCongruentForMorphisms( ShiftOfMorphismByInteger( f, a ),
#! >         IdentityMorphism( ShiftOfObjectByInteger( objX, a ) ) ) );
#! > od;
#! gap> IsZeroForObjects( StandardConeObject( f ) );
#! true
#! gap> IsWellDefined( MorphismIntoStandardConeObject( f ) );
#! true
#! gap> IsWellDefined( MorphismFromStandardConeObject( f ) );
#! true
#! gap> Length( BasisOfExternalHom( objX, objX ) ) = 1;
#! true
#! gap> IsZeroForObjects( HomomorphismStructureOnObjects( objX, P ) );
#! true
#! gap> IsWellDefined( HomomorphismStructureOnMorphisms( f, f ) );
#! true
#! gap> T := DirectSum( [ M, Source( p( M ) ) ] ) / S;;
#! gap> for u in [ [ UnitOfShiftAdjunction( T ), InverseOfUnitOfShiftAdjunction( T ) ],
#! >            [ InverseOfCounitOfShiftAdjunction( T ), CounitOfShiftAdjunction( T ) ] ] do
#! >     Assert( 0, IsCongruentForMorphisms( PreCompose( u ), IdentityMorphism( T ) ) );
#! >     Assert( 0, IsCongruentForMorphisms( PreCompose( Reversed( u ) ), IdentityMorphism( Target( u[1] ) ) ) );
#! > od;
#! gap> L := StableCategoryByClassOfLiftingObjects( C, p );;
#! gap> J := StableCategoryByClassOfColiftingObjects( C, i );;
#! gap> for a in [ L, J ] do
#! >     Assert( 0, IsZeroForMorphisms( i( M ) / a ) );
#! >     Assert( 0, not IsZeroForObjects( M / a ) );
#! >     Assert( 0, Length( BasisOfExternalHom( M / a, M / a ) ) = 1 );
#! > od;
#! gap> # A square commuting only in the quotient. The left edge is zero
#! gap> # and the right edge is the identity on the projective.
#! gap> a := i( M ) / S;;
#! gap> b := ZeroMorphism( objX, objX );;
#! gap> v := MorphismBetweenStandardConeObjects( a, b, IdentityMorphism( Target( a ) ), a );;
#! gap> IsWellDefined( v );
#! true
#! gap> IsZeroForMorphisms( v );
#! true
#! gap> not IsZeroForObjects( StandardConeObject( a ) );
#! true
#! gap> not IsZeroForObjects( StandardConeObject( b ) );
#! true
#! @EndExampleSession

#! @Section Free Presentations
#! @ExampleSession
#! gap> LoadPackage( "FreydCategoriesForCAP", false );;
#! gap> LoadPackage( "StableCategories", false );;
#! gap> k := HomalgFieldOfRationals( );;
#! gap> eq := IsCongruentForMorphisms;;
#! gap> # Compare independently constructed representatives. Only the quotient
#! gap> # should kill the map, and only when its witness equation is imposed.
#! gap> check := function ( f, native, kill, model, equivalence )
#! >     local side, S, F, g, l, r, q, v;
#! >     Assert( 0, IsWellDefined( f ) and not IsZeroForMorphisms( f ) );
#! >     Assert( 0, IsWellDefined( native ) and IsZeroForMorphisms( native ) = kill );
#! >     for side in [ "colifting", "lifting" ] do
#! >         S := model( V, side );
#! >         F := equivalence( S );
#! >         g := f / S;
#! >         Assert( 0, IsWellDefined( g ) and IsZeroForMorphisms( g ) = kill );
#! >         # Test the quotient in the range of the Hom structure as well.
#! >         q := StableHomProjection( Source( g ), Target( g ) );
#! >         v := InterpretMorphismAsMorphismFromDistinguishedObjectToHomomorphismStructure( f );
#! >         Assert( 0, IsZeroForMorphisms( PreCompose( v, q ) ) = kill );
#! >         Assert( 0, not IsZeroForObjects( Source( g ) ) and not IsZeroForObjects( Target( g ) ) );
#! >         Assert( 0, eq( F( g ), native ) and eq( InverseForMorphisms( F )( native ), g ) );
#! >     od;
#! >     if kill then
#! >         l := WitnessForBeingLiftableAlongMorphismFromLiftingObject( f );
#! >         r := WitnessForBeingColiftableAlongMorphismToColiftingObject( f );
#! >         Assert( 0, eq( PreCompose( l, MorphismFromLiftingObject( Target( f ) ) ), f ) );
#! >         Assert( 0, eq( PreCompose( MorphismToColiftingObject( Source( f ) ), r ), f ) );
#! >     fi;
#! > end;;
#! gap> # Freyd square. GAP writes paths in traversal order.
#! gap> B := k[PathCategory( FinQuiver( "fr(r,m,s,n)[a:r->m,b:s->n,u:r->s,v:m->n,w:m->s]" ) )];;
#! gap> for kill in [ true, false ] do
#! >     relations := [ B.a * B.v - B.u * B.b ];
#! >     if kill then
#! >         relations := Concatenation( relations, [ B.v - B.w * B.b ] );
#! >     fi;
#! >     A := AlgebroidFromDataTables( B / relations );
#! >     V := AdditiveClosure( A );
#! >     a := A.a / V; b := A.b / V;
#! >     u := A.u / V; v := A.v / V; w := A.w / V;
#! >     Assert( 0, not IsZeroForMorphisms( v ) and eq( v, PreCompose( w, b ) ) = kill );
#! >     Assert( 0, not eq( u, PreCompose( a, w ) ) );
#! >     C := FreydPresentationCategory( V );
#! >     arrow := a -> CreatePreSheafByValues( C, Pair( [ Source( a ), Target( a ) ], [ a ] ) );
#! >     objX := arrow( a );
#! >     Y := arrow( b );
#! >     f := CreatePreSheafMorphismByValues( C, objX, [ u, v ], Y );
#! >     native := FreydCategoryMorphism( FreydCategoryObject( a ), v, FreydCategoryObject( b ) );
#! >     check( f, native, kill, FreydCategoryAsStableCategory, StableFreydEquivalence );
#! >     if kill then
#! >         Assert( 0, eq( WitnessForBeingCongruentToZero( native ), w ) );
#! >     fi;
#! > od;
#! gap> # Adelman ladder. Neither diagonal alone accounts for v.
#! gap> B := k[PathCategory( FinQuiver( Concatenation(
#! >     "ad(r,m,n,s,t,p)[a:r->m,b:m->n,c:s->t,d:t->p,",
#! >     "u:r->s,v:m->t,w:n->p,x:m->s,y:n->t]" ) ) )];;
#! gap> for kill in [ true, false ] do
#! >     relations := [ B.a * B.v - B.u * B.c, B.b * B.w - B.v * B.d ];
#! >     if kill then
#! >         relations := Concatenation( relations, [ B.v - B.x * B.c - B.b * B.y ] );
#! >     fi;
#! >     A := AlgebroidFromDataTables( B / relations );
#! >     V := AdditiveClosure( A );
#! >     a := A.a / V; b := A.b / V; c := A.c / V; d := A.d / V;
#! >     u := A.u / V; v := A.v / V; w := A.w / V;
#! >     x := A.x / V; y := A.y / V;
#! >     Assert( 0, not IsZeroForMorphisms( v ) and eq( v, PreCompose( x, c ) + PreCompose( b, y ) ) = kill );
#! >     Assert( 0, not IsLiftable( v, c ) and not IsColiftable( b, v ) );
#! >     Assert( 0, not IsZeroForMorphisms( PreCompose( a, b ) ) and
#! >         not IsZeroForMorphisms( PreCompose( c, d ) ) );
#! >     C := AdelmanPresentationCategory( V );
#! >     pair := { a, b } -> CreatePreSheafByValues( C,
#! >         Pair( [ Source( a ), Target( a ), Target( b ) ], [ a, b ] ) );
#! >     objX := pair( a, b );
#! >     Y := pair( c, d );
#! >     f := CreatePreSheafMorphismByValues( C, objX, [ u, v, w ], Y );
#! >     native := AdelmanCategoryMorphism( AdelmanCategoryObject( a, b ), v, AdelmanCategoryObject( c, d ) );
#! >     check( f, native, kill, AdelmanCategoryAsStableCategory, StableAdelmanEquivalence );
#! >     if kill then
#! >         witnesses := WitnessPairForBeingCongruentToZero( native );
#! >         Assert( 0, eq( witnesses[1], x ) and eq( witnesses[2], y ) );
#! >     fi;
#! > od;
#! @EndExampleSession

#! @Section Freyd
#! @ExampleSession
#! gap> LoadPackage( "FreydCategoriesForCAP", false );;
#! gap> LoadPackage( "StableCategories", false );;
#! gap> V := MatrixCategory( HomalgFieldOfRationals( ) );;
#! gap> S := FreydCategoryAsStableCategory( V, "lifting" );;
#! gap> T := FreydCategoryAsStableCategory( V );;
#! gap> C := AmbientCategory( S );;
#! gap> IsIdenticalObj( C, AmbientCategory( T ) );
#! true
#! gap> arrow := a -> CreatePreSheafByValues( C, Pair( [ Source( a ), Target( a ) ], [ a ] ) );;
#! gap> square := { objX, u, v, Y } -> CreatePreSheafMorphismByValues( C, objX, [ u, v ], Y );;
#! gap> eq := IsCongruentForMorphisms;;
#! gap> # The rank-one endomorphism of k^2 presents a one-dimensional cokernel.
#! gap> U := 1 / V;;
#! gap> id := IdentityMorphism( U );;
#! gap> z := ZeroMorphism( U, U );;
#! gap> a := MorphismBetweenDirectSums( [ [ id, z ], [ z, z ] ] );;
#! gap> objX := arrow( a );;
#! gap> f := square( objX, IdentityMorphism( Source( a ) ), a, objX );;
#! gap> g := IdentityMorphism( objX );;
#! gap> IsWellDefined( objX ) and IsWellDefined( f ) and not IsZeroForMorphisms( f );
#! true
#! gap> p := MorphismFromLiftingObject( objX );;
#! gap> q := MorphismToColiftingObject( objX );;
#! gap> IsWellDefined( p ) and IsWellDefined( q );
#! true
#! gap> IsLiftingObject( Source( p ) ) and IsColiftingObject( Target( q ) );
#! true
#! gap> not IsLiftingObject( objX ) and not IsColiftingObject( objX );
#! true
#! gap> eq( PreCompose( WitnessForBeingLiftableAlongMorphismFromLiftingObject( f ), p ), f );
#! true
#! gap> eq( PreCompose( q, WitnessForBeingColiftableAlongMorphismToColiftingObject( f ) ), f );
#! true
#! gap> eq( PreCompose( LiftingMorphism( f ), p ), PreCompose( p, f ) );
#! true
#! gap> eq( PreCompose( q, ColiftingMorphism( f ) ), PreCompose( f, q ) );
#! true
#! gap> Y := arrow( ZeroMorphism( U, U ) );;
#! gap> b := square( objX, ZeroMorphism( Source( a ), U ), ProjectionInFactorOfDirectSum( [ U, U ], 2 ), Y );;
#! gap> IsWellDefined( b ) and not IsZeroForMorphisms( b / S );
#! true
#! gap> Assert( 0, eq( PreCompose( LiftingMorphismWithGivenLiftingObjects( LiftingObject( objX ), b, LiftingObject( Y ) ),
#! >     MorphismFromLiftingObject( Y ) ), PreCompose( p, b ) ) );;
#! gap> Assert( 0, eq( PreCompose( q, ColiftingMorphismWithGivenColiftingObjects( ColiftingObject( objX ), b, ColiftingObject( Y ) ) ),
#! >     PreCompose( b, MorphismToColiftingObject( Y ) ) ) );;
#! gap> eq( Opposite( p ), MorphismToColiftingObject( Opposite( objX ) ) );
#! true
#! gap> eq( Opposite( q ), MorphismFromLiftingObject( Opposite( objX ) ) );
#! true
#! gap> for H in [ S, T ] do
#! >     Assert( 0, Length( BasisOfExternalHom( objX / H, objX / H ) ) = 1 );
#! >     Assert( 0, IsZeroForMorphisms( f / H ) and not IsZeroForMorphisms( g / H ) );
#! >     Assert( 0, eq( (g + f) / H, g / H ) );
#! >     F := StableFreydEquivalence( H );
#! >     G := InverseForMorphisms( F );
#! >     Assert( 0, IsIdenticalObj( InverseForMorphisms( G ), F ) );
#! >     Assert( 0, eq( F( PreCompose( (g + f) / H, b / H ) ), PreCompose( F( (g + f) / H ), F( b / H ) ) ) );
#! >     for w in [ f, g, g + f, b ] do
#! >         h := F( w / H );
#! >         Assert( 0, IsWellDefined( h ) and IsZeroForMorphisms( h ) = IsZeroForMorphisms( w / T ) );
#! >         Assert( 0, eq( G( h ), w / H ) and eq( F( G( h ) ), h ) );
#! >     od;
#! > od;
#! @EndExampleSession

#! @Section Hom
#! @ExampleSession
#! gap> LoadPackage( "StableCategories", false );;
#! gap> k := HomalgFieldOfRationals( );;
#! gap> B := k[PathCategory( FinQuiver( "stableHom(o)[x:o->o]" ) )];;
#! gap> A := AlgebroidFromDataTables( B / [ B.x^2 ] );;
#! gap> C := PreSheaves( A : check_admissibility := true, FinalizeCategory := false );;
#! gap> AddExactStructureFromAbelianCategory( C );
#! gap> AddFrobeniusStructure( C, MonomorphismIntoInjectiveEnvelopeObject, EpimorphismFromProjectiveCoverObject );
#! gap> Finalize( C );;
#! gap> V := 1 / Target( C );;
#! gap> M := CreatePreSheafByValues( C, Pair( [ V ], [ ZeroMorphism( V, V ) ] ) );;
#! gap> P := Source( DeflationFromSomeExactProjectiveObject( M ) );;
#! gap> objZ := DirectSum( [ M, P ] );;
#! gap> i := InjectionOfCofactorOfDirectSum( [ M, P ], 1 );;
#! gap> p := ProjectionInFactorOfDirectSum( [ M, P ], 1 );;
#! gap> e := PreCompose( p, i );;
#! gap> eq := IsCongruentForMorphisms;;
#! gap> encode := InterpretMorphismAsMorphismFromDistinguishedObjectToHomomorphismStructure;;
#! gap> decode := InterpretMorphismFromDistinguishedObjectToHomomorphismStructureAsMorphism;;
#! gap> Length( BasisOfExternalHom( objZ, objZ ) ) = 5 and not eq( e, IdentityMorphism( objZ ) );
#! true
#! gap> for S in [ StableCategoryByClassOfLiftingObjects( C ), StableCategoryByClassOfColiftingObjects( C ),
#! >            StableCategoryOfFrobeniusCategory( C ) ] do
#! >     objX := objZ / S;
#! >     Y := M / S;
#! >     q := StableHomProjection( objX, objX );
#! >     r := StableHomRelation( objX, objX );
#! >     Assert( 0, IsEpimorphism( q ) and IsZeroForMorphisms( PreCompose( r, q ) ) );
#! >     Assert( 0, IsEqualForObjects( Target( q ), HomomorphismStructureOnObjects( objX, objX ) ) );
#! >     Assert( 0, Length( BasisOfExternalHom( objX, objX ) ) = 1 );
#! >     v := encode( e / S );
#! >     Assert( 0, eq( v, encode( IdentityMorphism( objX ) ) ) and eq( v, PreCompose( encode( e ), q ) ) );
#! >     Assert( 0, eq( decode( objX, objX, v ), e / S ) and eq( encode( decode( objX, objX, v ) ), v ) );
#! >     # Contravariance in the first variable and covariance in the second.
#! >     f := i / S;
#! >     g := p / S;
#! >     h := HomomorphismStructureOnMorphisms( f, g );
#! >     Assert( 0, eq( PreCompose( q, h ), PreCompose( HomomorphismStructureOnMorphisms( i, p ),
#! >         StableHomProjection( Y, Y ) ) ) );
#! >     Assert( 0, eq( PreCompose( v, h ), encode( IdentityMorphism( Y ) ) ) );
#! >     Assert( 0, eq( PreCompose( h, HomomorphismStructureOnMorphisms( g, f ) ),
#! >         IdentityMorphism( Target( q ) ) ) );
#! > od;
#! @EndExampleSession
