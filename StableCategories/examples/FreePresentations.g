# SPDX-License-Identifier: GPL-2.0-or-later

#! @BeginChunk FreeFreydWitness
#! @BeginExample
LoadPackage( "FunctorCategories", false );;
LoadPackage( "StableCategories", false );;
LoadPackage( "FreydCategoriesForCAP", false );;
k := HomalgFieldOfRationals( );;
B := k[PathCategory( FinQuiver(
    "fr(r,m,s,n)[a:r->m,b:s->n,u:r->s,v:m->n,w:m->s]" ) )];;
A := AlgebroidFromDataTables( B / [ B.a * B.v - B.u * B.b,
                                    B.v - B.w * B.b ] );;
V := AdditiveClosure( A );;
IsCongruentForMorphisms( A.v / V, PreCompose( A.w / V, A.b / V ) );
#! true
#! @EndExample
#! @EndChunk

#! @BeginChunk FreeFreydMorphism
#! @BeginExample
a := A.a / V;;
b := A.b / V;;
u := A.u / V;;
v := A.v / V;;
freyd := FreydCategoryMorphism(
    FreydCategoryObject( a ), v, FreydCategoryObject( b ) );;
[ IsZeroForMorphisms( v ), IsZeroForMorphisms( freyd ) ];
#! [ false, true ]
IsCongruentForMorphisms( WitnessForBeingCongruentToZero( freyd ), A.w / V );
#! true
#! @EndExample
#! @EndChunk

#! @BeginChunk FreeFreydSquare
#! @BeginExample
C := FreydPresentationCategory( V );;
arrow := r -> CreatePreSheafByValues( C,
    Pair( [ Source( r ), Target( r ) ], [ r ] ) );;
square := CreatePreSheafMorphismByValues( C,
    arrow( a ), [ u, v ], arrow( b ) );;
[ IsWellDefined( square ), IsZeroForMorphisms( square ) ];
#! [ true, false ]
#! @EndExample
#! @EndChunk

#! @BeginChunk FreeFreydQuotients
#! @BeginExample
Sc := FreydCategoryAsStableCategory( V, "colifting" );;
Sl := FreydCategoryAsStableCategory( V, "lifting" );;
[ IsZeroForMorphisms( square / Sc ), IsZeroForMorphisms( square / Sl ) ];
#! [ true, true ]
Fc := StableFreydEquivalence( Sc );;
Fl := StableFreydEquivalence( Sl );;
[ IsCongruentForMorphisms( Fc( square / Sc ), freyd ),
  IsCongruentForMorphisms( Fl( square / Sl ), freyd ) ];
#! [ true, true ]
#! @EndExample
#! @EndChunk

#! @BeginChunk FreeAdelmanWitness
#! @BeginExample
B := k[PathCategory( FinQuiver( Concatenation(
    "ad(r,m,n,s,t,p)[a:r->m,b:m->n,c:s->t,d:t->p,",
    "u:r->s,v:m->t,w:n->p,x:m->s,y:n->t]" ) ) )];;
A := AlgebroidFromDataTables( B / [ B.a * B.v - B.u * B.c,
    B.b * B.w - B.v * B.d, B.v - B.x * B.c - B.b * B.y ] );;
V := AdditiveClosure( A );;
v := A.v / V;;
[ IsLiftable( v, A.c / V ), IsColiftable( A.b / V, v ) ];
#! [ false, false ]
IsCongruentForMorphisms( v, PreCompose( A.x / V, A.c / V )
    + PreCompose( A.b / V, A.y / V ) );
#! true
#! @EndExample
#! @EndChunk

#! @BeginChunk FreeAdelmanMorphism
#! @BeginExample
a := A.a / V;;
b := A.b / V;;
c := A.c / V;;
d := A.d / V;;
u := A.u / V;;
w := A.w / V;;
adelman := AdelmanCategoryMorphism(
    AdelmanCategoryObject( a, b ), v, AdelmanCategoryObject( c, d ) );;
[ IsZeroForMorphisms( v ), IsZeroForMorphisms( adelman ) ];
#! [ false, true ]
witnesses := WitnessPairForBeingCongruentToZero( adelman );;
[ IsCongruentForMorphisms( witnesses[1], A.x / V ),
  IsCongruentForMorphisms( witnesses[2], A.y / V ) ];
#! [ true, true ]
#! @EndExample
#! @EndChunk

#! @BeginChunk FreeAdelmanLadder
#! @BeginExample
C := AdelmanPresentationCategory( V );;
row := { r, s } -> CreatePreSheafByValues( C,
    Pair( [ Source( r ), Target( r ), Target( s ) ], [ r, s ] ) );;
ladder := CreatePreSheafMorphismByValues( C,
    row( a, b ), [ u, v, w ], row( c, d ) );;
[ IsWellDefined( ladder ), IsZeroForMorphisms( ladder ) ];
#! [ true, false ]
#! @EndExample
#! @EndChunk

#! @BeginChunk FreeAdelmanQuotients
#! @BeginExample
Sc := AdelmanCategoryAsStableCategory( V, "colifting" );;
Sl := AdelmanCategoryAsStableCategory( V, "lifting" );;
[ IsZeroForMorphisms( ladder / Sc ), IsZeroForMorphisms( ladder / Sl ) ];
#! [ true, true ]
Fc := StableAdelmanEquivalence( Sc );;
Fl := StableAdelmanEquivalence( Sl );;
[ IsCongruentForMorphisms( Fc( ladder / Sc ), adelman ),
  IsCongruentForMorphisms( Fl( ladder / Sl ), adelman ) ];
#! [ true, true ]
#! @EndExample
#! @EndChunk
