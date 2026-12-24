# SPDX-License-Identifier: GPL-2.0-or-later

#! @BeginChunk PeriodTwo
#! Let $M$ be the simple module over $k[x]/(x^3)$. Its projective cover
#! survives the quotient by the zero ideal and vanishes in the stable category.

#! @Example
LoadPackage( "FunctorCategories", false );
#! true
LoadPackage( "StableCategories", false );
#! true
k := HomalgFieldOfRationals( );;
B := k[PathCategory( FinQuiver( "q(o)[x:o->o]" ) )];;
A := AlgebroidFromDataTables( B / [ B.x^3 ] );;
C := PreSheaves( A : check_admissibility := true );;
U := 1 / Target( C );;
M := CreatePreSheafByValues( C, Pair( [ U ], [ ZeroMorphism( U, U ) ] ) );;
e := EpimorphismFromProjectiveCoverObject( M );;
Q := StableCategory( C, IsZeroForMorphisms );;
S := StableCategoryOfFrobeniusCategory( C,
    MonomorphismIntoInjectiveEnvelopeObject,
    EpimorphismFromProjectiveCoverObject );;
[ IsZeroForMorphisms( StableCategoryMorphism( Q, e ) ),
  IsZeroForMorphisms( e / S ) ];
#! [ false, true ]
#! @EndExample

#! The differentials alternate between multiplication by $x$ and $x^2$.
#! Compare the first two syzygies with the original module.

#! @Example
Ms := M / S;;
IsEqualForObjects( M, UnderlyingCell( InverseShiftOfObject( Ms ) ) );
#! false
IsEqualForObjects( M, UnderlyingCell( ShiftOfObjectByInteger( Ms, -2 ) ) );
#! true
#! @EndExample

#! Shifting the source backwards or the target forwards gives the same
#! dimensions for the first four extension groups.

#! @Example
dimHom := { Y, Z } -> Length( BasisOfExternalHom( Y, Z ) );;
List( [ 1 .. 4 ], n -> dimHom( ShiftOfObjectByInteger( Ms, -n ), Ms ) );
#! [ 1, 1, 1, 1 ]
List( [ 1 .. 4 ], n -> dimHom( Ms, ShiftOfObjectByInteger( Ms, n ) ) );
#! [ 1, 1, 1, 1 ]
#! @EndExample
#! @EndChunk
