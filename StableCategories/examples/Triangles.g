# SPDX-License-Identifier: GPL-2.0-or-later

#! @BeginChunk TriangleCategory
#! @BeginExample
LoadPackage( "FunctorCategories", false );;
LoadPackage( "StableCategories", false );;
k := HomalgFieldOfRationals( );;
B := k[PathCategory( FinQuiver( "triangleManual(v)[x:v->v]" ) )];;
A := AlgebroidFromDataTables( B / [ B.x^3 ] );;
C := PreSheaves( A : check_admissibility := true, FinalizeCategory := false );;
AddExactStructureFromAbelianCategory( C );
AddFrobeniusStructure( C, MonomorphismIntoInjectiveEnvelopeObject,
                      EpimorphismFromProjectiveCoverObject );
Finalize( C );;
S := StableCategoryOfFrobeniusCategory( C );;
V := 1 / Target( C );;
M := CreatePreSheafByValues( C, Pair( [ V ], [ ZeroMorphism( V, V ) ] ) );;
#! @EndExample
#! @EndChunk

#! @BeginChunk ShiftOfInclusion
#! @BeginExample
Ms := M / S;;
OmegaM := InverseShiftOfObject( Ms );;
inc := UnderlyingCell( BasisOfExternalHom( Ms, OmegaM )[1] );;
a := InflationIntoSomeExactInjectiveObject( Source( inc ) );;
b := InflationIntoSomeExactInjectiveObject( Target( inc ) );;
t := ExactInjectiveColift( a, PreCompose( inc, b ) );;
s := ExactCokernelColift( a,
         PreCompose( t, ExactCokernelProjection( b ) ) );;
IsCongruentForMorphisms( s / S, ShiftOfMorphism( inc / S ) );
#! true
#! @EndExample
#! @EndChunk

#! @BeginChunk TriangleFromConflation
#! @BeginExample
i := inc;;
p := ExactCokernelProjection( i );;
IsConflationPair( i, p );
#! true
T := ExactTriangleFromConflation( S, i, p );;
IsCongruentForMorphisms( T^2, ConnectingMorphismOfConflation( S, i, p ) );
#! true
#! @EndExample
#! @EndChunk

#! @BeginChunk CheckConnectingSign
#! @BeginExample
a := InflationIntoSomeExactInjectiveObject( Source( i ) );;
u := ExactInjectiveColift( i, a );;
r := ExactCokernelProjection( a );;
delta := ColiftAlongDeflation( p, PreCompose( u, r ) ) / S;;
[ IsCongruentForMorphisms( T^2, -delta ),
  IsCongruentForMorphisms( T^2, delta ) ];
#! [ true, false ]
#! @EndExample
#! @EndChunk

#! @BeginChunk RecoverConflation
#! @BeginExample
D := ConflationFromExactTriangle( T );;
IsConflationPair( D.inflation, D.deflation );
#! true
IsCongruentForMorphisms( PreCompose( D.fromOriginal, D.toOriginal ),
    IdentityMorphism( T ) );
#! true
IsCongruentForMorphisms( PreCompose( D.toOriginal, D.fromOriginal ),
    IdentityMorphism( D.triangle ) );
#! true
#! @EndExample
#! @EndChunk

#! @BeginChunk TriangleEndomorphism
#! @BeginExample
a := -IdentityMorphism( Source( i ) );;
b := -IdentityMorphism( Target( i ) );;
c := -IdentityMorphism( Target( p ) );;
m := MorphismOfExactTrianglesFromMorphismOfConflations( T, a, b, c, T );;
IsWellDefined( m );
#! true
#! @EndExample
#! @EndChunk

#! @BeginChunk OctahedralInputs
#! @BeginExample
f := BasisOfExternalHom( OmegaM, Ms )[1];;
g := inc / S;;
h := PreCompose( f, g );;
[ IsZeroForMorphisms( UnderlyingCell( h ) ), IsZeroForMorphisms( h ) ];
#! [ false, true ]
#! @EndExample
#! @EndChunk

#! @BeginChunk OctahedralComparisons
#! @BeginExample
rot := Rotation( StandardExactTriangle( f ) : compute_witnesses := true );;
invrot := InverseRotation( StandardExactTriangle( f )
                           : compute_witnesses := true );;
oct := ExactTriangleByOctahedralAxiom( f, g, h
                                       : compute_witnesses := true );;
into := WitnessIsomorphismIntoStandardExactTriangle( oct );;
back := WitnessIsomorphismFromStandardExactTriangle( oct );;
[ IsWellDefined( into ), IsWellDefined( back ) ];
#! [ true, true ]
#! @EndExample
#! @EndChunk

#! @BeginChunk PeriodicDimensions
#! @BeginExample
List( [ 1 .. 4 ], n ->
    Length( BasisOfExternalHom( ShiftOfObjectByInteger( Ms, -n ), Ms ) ) );
#! [ 1, 1, 1, 1 ]
List( [ 1 .. 4 ], n ->
    Length( BasisOfExternalHom( Ms, ShiftOfObjectByInteger( Ms, n ) ) ) );
#! [ 1, 1, 1, 1 ]
#! @EndExample
#! @EndChunk
