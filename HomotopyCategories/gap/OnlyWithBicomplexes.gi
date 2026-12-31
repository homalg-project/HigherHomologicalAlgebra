# SPDX-License-Identifier: GPL-2.0-or-later
# HomotopyCategories: Homotopy categories of additive categories
#
# Totalized biadditive functors on homotopy classes
#

##
BindGlobal( "HOMOTOPY_CATEGORIES_EXTEND_BIADDITIVE_FUNCTOR",

  function( F, category, extension )
    local E, P, K, G;

    E := extension( F );

    P := SourceOfFunctor( E );

    K := category( RangeOfFunctor( F ) );

    G := CapFunctor( "Totalization on homotopy classes",
        ProductCategory( List( Components( SourceOfFunctor( F ) ), category ) ), K );

    AddObjectFunction( G,
      pair -> ObjectConstructor( K, ApplyFunctor( E,
          ProductCategoryObject( P, List( Components( pair ), UnderlyingCell ) ) ) )
    );

    AddMorphismFunction( G,
      { S, pair, T } -> MorphismConstructor( S, ApplyFunctor( E,
          ProductCategoryMorphism( P, List( Components( pair ), UnderlyingCell ) ) ), T )
    );

    return G;

end );

##
InstallMethod( ExtendBiadditiveFunctorToHomotopyCategoriesByCochains,
          [ IsCapFunctor ],

  F -> HOMOTOPY_CATEGORIES_EXTEND_BIADDITIVE_FUNCTOR( F, HomotopyCategoryByCochains,
      ExtendBiadditiveFunctorToComplexesByCochains )
);

##
InstallMethod( ExtendBiadditiveFunctorToHomotopyCategoriesByChains,
          [ IsCapFunctor ],

  F -> HOMOTOPY_CATEGORIES_EXTEND_BIADDITIVE_FUNCTOR( F, HomotopyCategoryByChains,
      ExtendBiadditiveFunctorToComplexesByChains )
);
