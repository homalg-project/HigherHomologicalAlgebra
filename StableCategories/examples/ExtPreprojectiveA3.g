# SPDX-License-Identifier: GPL-2.0-or-later

#! @BeginChunk ExtA3Algebra
#! @BeginExample
LoadPackage( "FunctorCategories", false );;
LoadPackage( "StableCategories", false );;
LoadPackage( "HomotopyCategories", false );;
k := HomalgFieldOfRationals( );;
Q := FinQuiver( "preproj(u,v,w)[a:u->v,b:v->u,c:v->w,d:w->v]" );;
B := k[PathCategory( Q )];;
A := AlgebroidFromDataTables( B / [ B.a * B.b, B.d * B.c,
                                    B.b * B.a - B.c * B.d ] );;
Dimension( A );
#! 10
#! @EndExample
#! @EndChunk

#! @BeginChunk ExtA3Modules
#! @BeginExample
C := PreSheaves( A : check_admissibility := true, FinalizeCategory := false );;
AddExactStructureFromAbelianCategory( C );
AddFrobeniusStructure( C, MonomorphismIntoInjectiveEnvelopeObject,
                      EpimorphismFromProjectiveCoverObject );
Finalize( C );;
L := SimpleObjects( C );;
proj := IndecomposableProjectiveObjects( C );;
dv := M -> List( [ 1 .. 3 ],
    i -> RankOfObject( ValuesOfPreSheaf( M )[1][i] ) );;
List( L, dv );
#! [ [ 1, 0, 0 ], [ 0, 1, 0 ], [ 0, 0, 1 ] ]
List( proj, IsInjective );
#! [ true, true, true ]
dim := { M, N } -> Length( BasisOfExternalHom( M, N ) );;
List( proj, P -> List( L, M -> dim( M, P ) ) );
#! [ [ 0, 0, 1 ], [ 0, 1, 0 ], [ 1, 0, 0 ] ]
#! @EndExample
#! @EndChunk

#! @BeginChunk ExtA3Syzygies
#! @BeginExample
S := StableCategoryOfFrobeniusCategory( C );;
U := List( L, M -> M / S );;
sh := ShiftOfObjectByInteger;;
omega := { i, n } -> UnderlyingCell( sh( U[i], -n ) );;
List( [ 0 .. 3 ], n -> dv( omega( 2, n ) ) );
#! [ [ 0, 1, 0 ], [ 1, 1, 1 ], [ 1, 1, 1 ], [ 0, 1, 0 ] ]
List( [ 1 .. 3 ], i -> IsEqualForObjects( omega( i, 3 ), L[4-i] ) );
#! [ true, true, true ]
#! @EndExample
#! @EndChunk

#! @BeginChunk ExtA3Stable
#! @BeginExample
stableExt := n -> List( U, M -> List( U, N -> dim( sh( M, -n ), N ) ) );;
E1 := stableExt( 1 );
#! [ [ 0, 1, 0 ], [ 1, 0, 1 ], [ 0, 1, 0 ] ]
E2 := stableExt( 2 );
#! [ [ 1, 0, 0 ], [ 0, 1, 0 ], [ 0, 0, 1 ] ]
E3 := stableExt( 3 );
#! [ [ 0, 0, 1 ], [ 0, 1, 0 ], [ 1, 0, 0 ] ]
#! @EndExample
#! @EndChunk

#! @BeginChunk ExtA3Resolution
#! @BeginExample
K := HomotopyCategoryByCochains( C );;
stalk := M -> CreateComplex( K, M, 0 );;
T := List( L, stalk );;
R := List( T, M -> ProjectiveResolution( M, false ) );;
Rv := UnderlyingCell( R[2] );;
List( [ 0 .. 3 ], n -> List( L, M -> dim( Rv[-n], M ) ) );
#! [ [ 0, 1, 0 ], [ 1, 0, 1 ], [ 0, 1, 0 ], [ 0, 1, 0 ] ]
List( [ 1 .. 3 ], n -> IsZeroForObjects( CohomologyAt( Rv, -n ) ) );
#! [ true, true, true ]
#! @EndExample
#! @EndChunk

#! @BeginChunk ExtA3Comparison
#! @BeginExample
homotopyExt := n -> List( R, P -> List( T, M ->
    RankOfObject( HomomorphismStructureOnObjects( P, sh( M, n ) ) ) ) );;
[ homotopyExt( 1 ) = E1, homotopyExt( 2 ) = E2, homotopyExt( 3 ) = E3 ];
#! [ true, true, true ]
#! @EndExample
#! @EndChunk

#! @BeginChunk ExtA3Representatives
#! @BeginExample
N := ImageObject( Rv^(-1) );;
d := Rv^(-2);;
q := CoastrictionToImage( d );;
j := ImageEmbedding( d );;
W := Target( q );;
IsCongruentForMorphisms( PreCompose( q, j ), d );
#! true
x := BasisOfExternalHom( W, L[2] )[1];;
s := BasisOfExternalHom( W, proj[1] )[1];;
t := BasisOfExternalHom( proj[1], N )[1];;
y := PreCompose( s, t );;
[ dim( W, N ), dim( W / S, N / S ) ];
#! [ 1, 0 ]
List( [ x, y ], f -> [ IsZeroForMorphisms( f ),
                        IsZeroForMorphisms( f / S ) ] );
#! [ [ false, false ], [ false, true ] ]
#! @EndExample
#! @EndChunk

#! @BeginChunk ExtA3CochainMaps
#! @BeginExample
D := AmbientCategory( K );;
P := CreateComplex( D, List( [ -3 .. -1 ], i -> Rv^i ), -3 );;
representative := f -> CreateComplexMorphism( D, P,
    [ PreCompose( q, f ) ], -2,
    UnderlyingCell( sh( stalk( Target( f ) ), 2 ) ) );;
fx := representative( x );;
fy := representative( y );;
List( [ fx, fy ], IsWellDefined );
#! [ true, true ]
List( [ fx, fy ], f -> [ IsZeroForMorphisms( f ),
                          IsZeroForMorphisms( f / K ) ] );
#! [ [ false, false ], [ false, true ] ]
#! @EndExample
#! @EndChunk

#! @BeginChunk ExtA3Homotopy
#! @BeginExample
h := PreCompose( Colift( j, s ), t );;
IsCongruentForMorphisms( PreCompose( d, h ), fy[-2] );
#! true
V := sh( stalk( N ), 2 );;
[ dim( P, UnderlyingCell( V ) ), dim( R[2], V ) ];
#! [ 1, 0 ]
#! @EndExample
#! @EndChunk

#! @BeginChunk YonedaA3Generators
#! @BeginExample
p := List( L, EpimorphismFromProjectiveCoverObject );;
yo := YonedaEmbeddingOfSourceCategory( C );;
intoRadical := { i, a } -> KernelLift( p[i], yo( a ) );;
edge := { i, j, a } -> rec( src := i, dst := j,
    alpha := Colift( intoRadical( i, a ), p[j] ) / S );;
uv := edge( 1, 2, A.b );;
vu := edge( 2, 1, A.a );;
vw := edge( 2, 3, A.d );;
wv := edge( 3, 2, A.c );;
edges := [ uv, vu, vw, wv ];;
List( edges, f -> IsZeroForMorphisms( f.alpha ) );
#! [ false, false, false, false ]
#! @EndExample
#! @EndChunk

#! @BeginChunk YonedaA3Stable
#! @BeginExample
pairs := [ [ uv, vu ], [ uv, vw ], [ vu, uv ],
           [ vw, wv ], [ wv, vu ], [ wv, vw ] ];;
stableProduct := { f, g } ->
    PreCompose( InverseShiftOfMorphism( f.alpha ), g.alpha );;
products := List( pairs, pair -> stableProduct( pair[1], pair[2] ) );;
List( products, IsZeroForMorphisms );
#! [ false, true, false, false, true, false ]
eq := IsCongruentForMorphisms;;
eq( products[3], -products[4] );
#! true
#! @EndExample
#! @EndChunk

#! @BeginChunk YonedaA3Covers
#! @BeginExample
ids := [ 1 .. 3 ];;
res := List( R, UnderlyingCell );;
q1 := List( ids, i -> KernelLift( p[i], res[i]^(-1) ) );;
List( ids, i -> eq( q1[i],
    EpimorphismFromProjectiveCoverObject( omega( i, 1 ) ) ) );
#! [ true, true, true ]
q2 := List( ids, i -> KernelLift( q1[i], res[i]^(-2) ) );;
List( ids, i -> IsEqualForObjects( Target( q2[i] ), omega( i, 2 ) ) );
#! [ true, true, true ]
#! @EndExample
#! @EndChunk

#! @BeginChunk YonedaA3Complexes
#! @BeginExample
clip := { i, n } -> CreateComplex( D,
    List( [ -n .. -1 ], r -> res[i]^r ), -n );;
long := List( ids, i -> clip( i, 3 ) );;
short := List( ids, i -> clip( i, 2 ) );;
eps := List( ids, i -> CreateComplexMorphism( D, short[i], [ p[i] ], 0,
    UnderlyingCell( T[i] ) ) );;
cocycle := { B, n, z } -> CreateComplexMorphism( D, B, [ z ], -n,
    UnderlyingCell( sh( stalk( Target( z ) ), n ) ) );;
degreeOne := { B, f } -> cocycle( B, 1,
    PreCompose( q1[f.src], UnderlyingCell( f.alpha ) ) );;
#! @EndExample
#! @EndChunk

#! @BeginChunk YonedaA3Lifts
#! @BeginExample
sm := ShiftOfMorphismByInteger;;
aug := List( eps, e -> UnderlyingCell( sm( e / K, 1 ) ) );;
liftEdge := f -> Lift( degreeOne( long[f.src], f ), aug[f.dst] );;
List( edges, f -> IsWellDefined( liftEdge( f ) ) and
    eq( PreCompose( liftEdge( f ), aug[f.dst] ),
        degreeOne( long[f.src], f ) ) );
#! [ true, true, true, true ]
#! @EndExample
#! @EndChunk

#! @BeginChunk YonedaA3Composition
#! @BeginExample
homotopyProduct := { f, g } -> PreCompose( liftEdge( f ) / K,
    sm( degreeOne( short[g.src], g ) / K, 1 ) );;
composites := List( pairs,
    pair -> homotopyProduct( pair[1], pair[2] ) );;
List( composites, IsZeroForMorphisms );
#! [ false, true, false, false, true, false ]
eq( composites[3], -composites[4] );
#! true
#! @EndExample
#! @EndChunk

#! @BeginChunk YonedaA3Comparison
#! @BeginExample
unsigned := { i, z } -> cocycle( long[i], 2,
    PreCompose( q2[i], UnderlyingCell( z ) ) ) / K;;
images := ListN( pairs, products,
    { pair, z } -> unsigned( pair[1].src, z ) );;
[ eq( composites[3], images[3] ), eq( composites[3], -images[3] ) ];
#! [ false, true ]
ListN( composites, images, { a, b } -> eq( a, -b ) );
#! [ true, true, true, true, true, true ]
#! @EndExample
#! @EndChunk
