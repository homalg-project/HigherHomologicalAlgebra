# SPDX-License-Identifier: GPL-2.0-or-later

#! @BeginChunk SimpleOverDualNumbers
#! Over the dual numbers, the simple module survives in the stable
#! category while its projective cover becomes a zero object.

#! @Example
LoadPackage( "FunctorCategories", false );
#! true
LoadPackage( "StableCategories", false );
#! true
k := HomalgFieldOfRationals( );;
B := k[PathCategory( FinQuiver( "dual(o)[x:o->o]" ) )];;
A := AlgebroidFromDataTables( B / [ B.x^2 ] );;
C := PreSheaves( A : check_admissibility := true );;
U := 1 / Target( C );;
M := CreatePreSheafByValues( C, Pair( [ U ], [ ZeroMorphism( U, U ) ] ) );;
P := Source( EpimorphismFromProjectiveCoverObject( M ) );;
S := StableCategoryOfFrobeniusCategory( C,
    MonomorphismIntoInjectiveEnvelopeObject,
    EpimorphismFromProjectiveCoverObject );;
[ IsZeroForObjects( M / S ), IsZeroForObjects( P / S ) ];
#! [ false, true ]
Length( BasisOfExternalHom( M / S, M / S ) );
#! 1
#! @EndExample
#! @EndChunk
