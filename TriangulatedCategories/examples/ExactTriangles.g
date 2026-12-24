# SPDX-License-Identifier: GPL-2.0-or-later
#! @Chapter Examples

#! @Section Recognizing exact triangles
#! @Example
LoadPackage( "FpLinearCategories", false );;
LoadPackage( "HomotopyCategories", false );;
k := HomalgFieldOfRationals( );;
A := AlgebroidFromDataTables( k[PathCategory( FinQuiver( "q(v)[]" ) )] );;
C := AdditiveClosure( A );;
K := HomotopyCategoryByCochains( C );;
stalk := CreateComplex( AmbientCategory( K ), [ A.v ] / C, 0 ) / K;;
zero := ZeroMorphism( stalk, stalk );;
zero_to_shift := ZeroMorphism( stalk, ShiftOfObject( stalk ) );;
IsExactTriangle( IdentityMorphism( stalk ), zero, zero_to_shift );
#! false
IsExactTriangle( zero, zero, zero_to_shift );
#! false
WitnessIsomorphismIntoStandardConeObject( zero, zero, zero_to_shift ) = fail;
#! true
IsExactTriangle( zero, -MorphismIntoStandardConeObject( zero ), -MorphismFromStandardConeObject( zero ) );
#! true
#! @EndExample
