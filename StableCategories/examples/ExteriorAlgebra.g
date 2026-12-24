# SPDX-License-Identifier: GPL-2.0-or-later
# Requires Singular and the GAP package IO.

#! @BeginChunk ExteriorRows
#! @BeginExample
#! #@if Filename( DirectoriesSystemPrograms( ), "Singular" ) <> fail
LoadPackage( "FunctorCategories", false );;
LoadPackage( "StableCategories", false );;
LoadPackage( "FreydCategoriesForCAP", false );;
showBanners := HOMALG_IO.show_banners;;
HOMALG_IO.show_banners := false;;
QQ := HomalgFieldOfRationalsInSingular( );;
P := GradedRing( QQ * "x,y" );;
SetWeightsOfIndeterminates( P, [ [ 1 ], [ 1 ] ] );;
R := KoszulDualRing( P, "e,f" );;
HOMALG_IO.show_banners := showBanners;;
WeightsOfIndeterminates( R );
#! [ -1, -1 ]
V := CategoryOfGradedRows( R );;
row := n -> GradedRow( [ [ [ n ], 1 ] ], R );;
entry := { n, var } -> GradedRowOrColumnMorphism(
    row( n + 1 ), HomalgMatrix( var, 1, 1, R ), row( n ) );;
e0 := entry( 0, "e" );;  e1 := entry( 1, "e" );;
f0 := entry( 0, "f" );;  f1 := entry( 1, "f" );;
List( [ e0, e1, f0, f1 ], IsWellDefined );
#! [ true, true, true, true ]
#! #@fi
#! @EndExample
#! @EndChunk

#! @BeginChunk ExteriorRelations
#! @BeginExample
#! #@if Filename( DirectoriesSystemPrograms( ), "Singular" ) <> fail
eq := IsCongruentForMorphisms;;
[ IsZeroForMorphisms( PreCompose( e1, e0 ) ),
  IsZeroForMorphisms( PreCompose( e1, f0 ) ),
  eq( PreCompose( e1, f0 ), PreCompose( -f1, e0 ) ) ];
#! [ true, false, true ]
#! #@fi
#! @EndExample
#! @EndChunk

#! @BeginChunk ExteriorFreydMaps
#! @BeginExample
#! #@if Filename( DirectoriesSystemPrograms( ), "Singular" ) <> fail
D := FreydCategory( V );;
M0 := FreydCategoryObject( e0 );;
M1 := FreydCategoryObject( e1 );;
alpha := FreydCategoryMorphism( M1, e0, M0 );;
beta := FreydCategoryMorphism( M1, f0, M0 );;
List( [ alpha, beta ], IsWellDefined );
#! [ true, true ]
List( [ alpha, beta ], IsZeroForMorphisms );
#! [ true, false ]
#! #@fi
#! @EndExample
#! @EndChunk

#! @BeginChunk ExteriorSyzygy
#! @BeginExample
#! #@if Filename( DirectoriesSystemPrograms( ), "Singular" ) <> fail
P0 := AsFreydCategoryObject( row( 0 ) );;
i := FreydCategoryMorphism( M1, e0, P0 );;
p := FreydCategoryMorphism( P0, IdentityMorphism( row( 0 ) ), M0 );;
[ IsWellDefined( i ), IsWellDefined( p ), eq( PreCompose( i, p ), alpha ) ];
#! [ true, true, true ]
[ IsMonomorphism( i ), IsEpimorphism( p ),
  IsIsomorphism( KernelLift( p, i ) ) ];
#! [ true, true, true ]
#! #@fi
#! @EndExample
#! @EndChunk

#! @BeginChunk ExteriorSquares
#! @BeginExample
#! #@if Filename( DirectoriesSystemPrograms( ), "Singular" ) <> fail
C := FreydPresentationCategory( V );;
asArrow := r -> CreatePreSheafByValues( C,
    Pair( [ Source( r ), Target( r ) ], [ r ] ) );;
X1 := asArrow( e1 );;
X0 := asArrow( e0 );;
a := CreatePreSheafMorphismByValues( C, X1,
    [ ZeroMorphism( row( 2 ), row( 1 ) ), e0 ], X0 );;
b := CreatePreSheafMorphismByValues( C, X1, [ -f1, f0 ], X0 );;
List( [ a, b ], IsWellDefined );
#! [ true, true ]
List( [ a, b ], IsZeroForMorphisms );
#! [ false, false ]
#! #@fi
#! @EndExample
#! @EndChunk

#! @BeginChunk ExteriorWitnesses
#! @BeginExample
#! #@if Filename( DirectoriesSystemPrograms( ), "Singular" ) <> fail
[ IsLiftingObject( LiftingObject( X0 ) ),
  IsColiftingObject( ColiftingObject( X1 ) ) ];
#! [ true, true ]
l := WitnessForBeingLiftableAlongMorphismFromLiftingObject( a );;
h := WitnessForBeingColiftableAlongMorphismToColiftingObject( a );;
[ IsWellDefined( l ), IsWellDefined( h ) ];
#! [ true, true ]
[ eq( PreCompose( l, MorphismFromLiftingObject( X0 ) ), a ),
  eq( PreCompose( MorphismToColiftingObject( X1 ), h ), a ) ];
#! [ true, true ]
#! #@fi
#! @EndExample
#! @EndChunk

#! @BeginChunk ExteriorStableModels
#! @BeginExample
#! #@if Filename( DirectoriesSystemPrograms( ), "Singular" ) <> fail
Sc := FreydCategoryAsStableCategory( V, "colifting" );;
Sl := FreydCategoryAsStableCategory( V, "lifting" );;
List( [ Sc, Sl ], S -> [ IsZeroForMorphisms( a / S ),
                         IsZeroForMorphisms( b / S ) ] );
#! [ [ true, false ], [ true, false ] ]
Fc := StableFreydEquivalence( Sc );;
Fl := StableFreydEquivalence( Sl );;
[ eq( Fc( a / Sc ), alpha ), eq( Fc( b / Sc ), beta ),
  eq( Fl( a / Sl ), alpha ), eq( Fl( b / Sl ), beta ) ];
#! [ true, true, true, true ]
#! #@fi
#! @EndExample
#! @EndChunk
