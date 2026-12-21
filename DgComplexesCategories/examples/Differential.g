# SPDX-License-Identifier: GPL-2.0-or-later

#! @Chapter Examples and Tests
#! @Section The differential and a contracting homotopy
#! In left-to-right composition order the differential of a degree
#! <M>n</M> map is <M>D(f)=d_X f-(-1)^n f d_Y</M>.
#! On the C in degrees <M>-1,0</M> the projection onto degree zero
#! has a nonzero differential only in degree <M>-1</M>.
#! @BeginExample
LoadPackage( "DgComplexesCategories", false );
#! true
k := HomalgFieldOfRationals();;
F := k[ PathCategory( FinQuiver( "q(a,b)[x:a->b]" ) ) ];;
V := AdditiveClosure( F );;
dg := DgCochainComplexCategory( V );;
u := IdentityMorphism( F.a / V );;
C := DgCochainComplex( dg, [ u ], -1 );;
h := DgCochainComplexMorphism( C, C, -1, [ u ], 0 );;
p := DgCochainComplexMorphism( C, C, 0, [ u ], 0 );;
IsClosedDgComplexMorphism( p );
#! false
Differential( p )[-1] = u;
#! true
e := IdentityMorphism( C );;
Differential( h ) = e and IsClosedDgComplexMorphismInDegreeZero( e );
#! true
IsExactDgComplexMorphismInDegreeZero( e );
#! true
w := WitnessForExactnessOfDgComplexMorphism( e );;
DegreeOfDgComplexMorphism( w ) = -1 and Differential( w ) = e;
#! true

# Check both parities in the Leibniz rule and compare the components
# with the differential of the internal Hom complex.
maps := [ h, p, Differential( p ) ];;
indices := [ -2 .. 1 ];;
deg := DegreeOfDgComplexMorphism;;
ForAll( maps, f -> deg( Differential( f ) ) = deg( f ) + 1 and
    ForAll( indices, j -> IsZeroForMorphisms( Differential( Differential( f ) )[j] ) ) );
#! true
ForAll( maps, f -> ForAll( maps, g ->
    deg( PreCompose( f, g ) ) = deg( f ) + deg( g ) and
    ForAll( indices, j -> Differential( PreCompose( f, g ) )[j] =
        PreCompose( Differential( f ), g )[j] +
        (-1)^deg( f ) * PreCompose( f, Differential( g ) )[j] ) ) );
#! true
hc := HomStructure( C, C );;
[ LowerBoundOfDgComplex( hc ), UpperBoundOfDgComplex( hc ) ];
#! [ -1, 1 ]
ForAll( maps, f -> HomStructure( Differential( f ) )[0] =
    PreCompose( HomStructure( f )[0], hc^deg( f ) ) );
#! true
ForAll( maps, f -> HomStructure( C, C, HomStructure( f ) ) = f );
#! true

# The identity of a nonzero stalk is closed and cannot be a boundary.
stalk := DgCochainComplex( dg, [ UniversalMorphismIntoZeroObject( F.a / V ) ], 2 );;
s := IdentityMorphism( stalk );;
IsClosedDgComplexMorphism( s ) and not IsExactDgComplexMorphism( s );
#! true
#! @EndExample
