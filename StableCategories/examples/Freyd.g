# SPDX-License-Identifier: GPL-2.0-or-later

#! @BeginChunk FreydPresentation
#! @BeginExample
LoadPackage( "FunctorCategories", false );;
LoadPackage( "StableCategories", false );;
LoadPackage( "FreydCategoriesForCAP", false );;
V := MatrixCategory( HomalgFieldOfRationals( ) );;
U := 1 / V;;
id := IdentityMorphism( U );;
z := ZeroMorphism( U, U );;
a := MorphismBetweenDirectSums( [ [ id, z ], [ z, z ] ] );;
D := FreydCategory( V );;
A := FreydCategoryObject( a );;
B := FreydCategoryObject( z );;
[ IsIdenticalObj( CapCategory( A ), D ), IsZeroForObjects( A ) ];
#! [ true, false ]
#! @EndExample
#! @EndChunk

#! @BeginChunk FreydClassicalMaps
#! @BeginExample
pi2 := ProjectionInFactorOfDirectSum( [ U, U ], 2 );;
in2 := InjectionOfCofactorOfDirectSum( [ U, U ], 2 );;
alpha := FreydCategoryMorphism( A, pi2, B );;
beta := FreydCategoryMorphism( B, in2, A );;
[ IsWellDefined( alpha ), IsWellDefined( beta ), IsZeroForMorphisms( alpha ) ];
#! [ true, true, false ]
eq := IsCongruentForMorphisms;;
[ eq( PreCompose( alpha, beta ), IdentityMorphism( A ) ),
  eq( PreCompose( beta, alpha ), IdentityMorphism( B ) ) ];
#! [ true, true ]
#! @EndExample
#! @EndChunk

#! @BeginChunk FreydArrowCategory
#! @BeginExample
C := FreydPresentationCategory( V );;
asArrow := r -> CreatePreSheafByValues( C,
    Pair( [ Source( r ), Target( r ) ], [ r ] ) );;
Xa := asArrow( a );;
Xz := asArrow( z );;
f := CreatePreSheafMorphismByValues( C, Xa,
    [ IdentityMorphism( Source( a ) ), a ], Xa );;
g := IdentityMorphism( Xa );;
[ IsWellDefined( f ), IsZeroForMorphisms( f ), IsZeroForMorphisms( g ) ];
#! [ true, false, false ]
#! @EndExample
#! @EndChunk

#! @BeginChunk FreydFactorizations
#! @BeginExample
zeroClass := FreydCategoryMorphism( A, a, A );;
IsZeroForMorphisms( zeroClass );
#! true
p := MorphismFromLiftingObject( Xa );;
i := MorphismToColiftingObject( Xa );;
[ IsLiftingObject( Source( p ) ), IsColiftingObject( Target( i ) ) ];
#! [ true, true ]
l := WitnessForBeingLiftableAlongMorphismFromLiftingObject( f );;
h := WitnessForBeingColiftableAlongMorphismToColiftingObject( f );;
[ eq( PreCompose( l, p ), f ), eq( PreCompose( i, h ), f ) ];
#! [ true, true ]
#! @EndExample
#! @EndChunk

#! @BeginChunk FreydStableClasses
#! @BeginExample
Sc := FreydCategoryAsStableCategory( V, "colifting" );;
Sl := FreydCategoryAsStableCategory( V, "lifting" );;
models := [ Sc, Sl ];;
List( models, S -> IsIdenticalObj( AmbientCategory( S ), C ) );
#! [ true, true ]
List( models, S -> [ IsZeroForMorphisms( f / S ),
    IsZeroForMorphisms( g / S ), eq( (g + f) / S, g / S ) ] );
#! [ [ true, false, true ], [ true, false, true ] ]
List( models, S -> Length( BasisOfExternalHom( Xa / S, Xa / S ) ) );
#! [ 1, 1 ]
#! @EndExample
#! @EndChunk

#! @BeginChunk FreydStableIsomorphism
#! @BeginExample
b := CreatePreSheafMorphismByValues( C, Xa,
    [ ZeroMorphism( Source( a ), U ), pi2 ], Xz );;
c := CreatePreSheafMorphismByValues( C, Xz,
    [ ZeroMorphism( U, Source( a ) ), in2 ], Xa );;
[ IsWellDefined( b ), IsWellDefined( c ), eq( PreCompose( b, c ), g ) ];
#! [ true, true, false ]
eq( g - PreCompose( b, c ), f );
#! true
List( models, S -> [ eq( PreCompose( b / S, c / S ), g / S ),
    eq( PreCompose( c / S, b / S ), IdentityMorphism( Xz / S ) ) ] );
#! [ [ true, true ], [ true, true ] ]
#! @EndExample
#! @EndChunk

#! @BeginChunk FreydRoundTrip
#! @BeginExample
Fc := StableFreydEquivalence( Sc );;
Fl := StableFreydEquivalence( Sl );;
[ eq( Fc( b / Sc ), alpha ), eq( Fl( b / Sl ), alpha ),
  eq( Fc( c / Sc ), beta ), eq( Fl( c / Sl ), beta ) ];
#! [ true, true, true, true ]
G := InverseForMorphisms( Fc );;
IsEqualForObjects( Fc( G( A ) ), A );
#! true
[ eq( G( alpha ), b / Sc ), eq( Fc( G( alpha ) ), alpha ) ];
#! [ true, true ]
#! @EndExample
#! @EndChunk
