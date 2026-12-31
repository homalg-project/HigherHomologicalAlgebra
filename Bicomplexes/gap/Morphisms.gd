# SPDX-License-Identifier: GPL-2.0-or-later
# Bicomplexes: Bicomplexes for Abelian categories
#
# Declarations
#






#! @Chapter Constructors

#! @Section Constructing morphisms

#! @Description
#!  GAP-category of bicomplex morphisms.
#! @Arguments phi
DeclareCategory( "IsChainOrCochainBicomplexMorphism", IsCapCategoryMorphism );

#! @Description
#!  GAP-category of cochain bicomplex morphisms.
#! @Arguments phi
DeclareCategory( "IsCochainBicomplexMorphism", IsChainOrCochainBicomplexMorphism );

#! @Description
#!  GAP-category of chain bicomplex morphisms.
#! @Arguments phi
DeclareCategory( "IsChainBicomplexMorphism", IsChainOrCochainBicomplexMorphism );

DeclareOperation( "CreateBicomplexMorphism",
          [ IsBicomplexesCategory, IsChainOrCochainBicomplex, IsFunction, IsChainOrCochainBicomplex ] );

DeclareAttribute( "MorphismFunction", IsChainOrCochainBicomplexMorphism );
#DeclareOperation( "MorphismAt", [ IsChainOrCochainBicomplexMorphism, IsInt, IsInt ] );
