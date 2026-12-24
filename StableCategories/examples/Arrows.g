# SPDX-License-Identifier: GPL-2.0-or-later

#! @BeginChunk ArrowQuotients
#! For the quiver with one arrow there are two indecomposable projectives
#! and two indecomposable injectives. Exactly one belongs to both classes.

#! @Example
LoadPackage( "FunctorCategories", false );
#! true
LoadPackage( "StableCategories", false );
#! true
k := HomalgFieldOfRationals( );;
q := FinQuiver( "q(s,t)[a:s->t]" );;
A := AlgebroidFromDataTables( k[PathCategory( q )] );;
C := PreSheaves( A : check_admissibility := true );;
L := StableCategoryByClassOfLiftingObjects( C,
    EpimorphismFromProjectiveCoverObject );;
J := StableCategoryByClassOfColiftingObjects( C,
    MonomorphismIntoInjectiveEnvelopeObject );;
projectives := IndecomposableProjectiveObjects( C );;
injectives := IndecomposableInjectiveObjects( C );;
killed := { objects, Q } -> Number( objects, X -> IsZeroForObjects( X / Q ) );;
List( [ L, J ], Q -> killed( projectives, Q ) );
#! [ 2, 1 ]
List( [ L, J ], Q -> killed( injectives, Q ) );
#! [ 1, 2 ]
#! @EndExample
#! @EndChunk
