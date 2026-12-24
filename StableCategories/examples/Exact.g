# SPDX-License-Identifier: GPL-2.0-or-later

#! @BeginChunk ExactModuleCategory
#! @BeginExample
LoadPackage( "FunctorCategories", false );;
LoadPackage( "StableCategories", false );;
k := HomalgFieldOfRationals( );;
B := k[PathCategory( FinQuiver( "exactManual(v)[x:v->v]" ) )];;
A := AlgebroidFromDataTables( B / [ B.x^2 ] );;
C := PreSheaves( A : check_admissibility := true, FinalizeCategory := false );;
AddExactStructureFromAbelianCategory( C );
Finalize( C );;
V := 1 / Target( C );;
M := CreatePreSheafByValues( C, Pair( [ V ], [ ZeroMorphism( V, V ) ] ) );;
#! @EndExample
#! @EndChunk

#! @BeginChunk CompleteExactPair
#! @BeginExample
e := EpimorphismFromProjectiveCoverObject( M );;
j := KernelEmbedding( e );;
IsConflationPair( j, e );
#! true
IsConflationPair( j, ExactCokernelProjection( j ) );
#! true
IsConflationPair( ExactKernelEmbedding( e ), e );
#! true
#! @EndExample
#! @EndChunk

#! @BeginChunk PullBackCover
#! @BeginExample
g := e;;
F := ExactFiberProduct( e, g );;
s := ProjectionInFirstFactorOfExactFiberProduct( e, g );;
t := ProjectionInSecondFactorOfExactFiberProduct( e, g );;
IsDeflation( t );
#! true
IsCongruentForMorphisms( PreCompose( s, e ), PreCompose( t, g ) );
#! true
#! @EndExample
#! @EndChunk

#! @BeginChunk PushOutKernel
#! @BeginExample
f := j;;
Q := ExactPushout( j, f );;
u := InjectionOfFirstCofactorOfExactPushout( j, f );;
v := InjectionOfSecondCofactorOfExactPushout( j, f );;
IsInflation( v );
#! true
IsCongruentForMorphisms( PreCompose( j, u ), PreCompose( f, v ) );
#! true
#! @EndExample
#! @EndChunk
