# SPDX-License-Identifier: GPL-2.0-or-later
# HomotopyCategories: Homotopy categories of additive categories
#
# Implementations
#

##
BindGlobal( "_homotopy_IncludeResolutionFunctor",

  F -> PreCompose( F, ExtendFunctorToHomotopyCategoriesByCochains(
      InclusionFunctor( DefiningCategory( RangeOfFunctor( F ) ) ) ) )
);

##
InstallMethod( ProjectiveResolutionAugmentation,
          [ IsCapCategory ],

  function( A )
    local K, eta;

    K := HomotopyCategoryByCochains( A );

    eta := NaturalTransformation( "Projective resolution augmentation",
        _homotopy_IncludeResolutionFunctor( ProjectiveResolutionFunctor( A ) ), StalkFunctor( K, 0 ) );

    AddNaturalTransformationFunction( eta,
      function( S, X, T )
        local q;

        q := QuasiIsomorphismFromProjectiveResolution( T, true );

        return CreateComplexMorphism( K, S, Morphisms( q ), T );

    end );

    return eta;

end );

##
InstallMethod( InjectiveResolutionCoaugmentation,
          [ IsCapCategory ],

  function( A )
    local K, eta;

    K := HomotopyCategoryByCochains( A );

    eta := NaturalTransformation( "Injective resolution coaugmentation",
        StalkFunctor( K, 0 ), _homotopy_IncludeResolutionFunctor( InjectiveResolutionFunctor( A ) ) );

    AddNaturalTransformationFunction( eta,
      function( S, X, T )
        local q;

        q := QuasiIsomorphismIntoInjectiveResolution( S, true );

        return CreateComplexMorphism( K, S, Morphisms( q ), T );

    end );

    return eta;

end );

##
BindGlobal( "_homotopy_ExtendNaturalTransformationToHomotopyCategories",
  
  function( kF, eta, kG )
    local name, k_eta;
    
    if IsHomotopyCategoryByChains( SourceOfFunctor( kF ) ) then
      name := "";
    else
      name := "co";
    fi;
    
    name := Concatenation( "Extention of (", Name( eta ), ") to homotopy categories by ", name, "chains" );
    
    k_eta := NaturalTransformation( name, kF, kG );
    
    AddNaturalTransformationFunction( k_eta,
      { kF_C, C, kG_C } -> CreateComplexMorphism(
                                      RangeOfFunctor( kF ),
                                      kF_C,
                                      ApplyMap( Objects( C ), o -> ApplyNaturalTransformation( eta, o ) ),
                                      kG_C ) );
    
    return k_eta;
    
end );

##
InstallMethod( ExtendNaturalTransformationToHomotopyCategoriesByChains,
          [ IsCapNaturalTransformation ],
  
  eta -> _homotopy_ExtendNaturalTransformationToHomotopyCategories(
                      ExtendFunctorToHomotopyCategoriesByChains( Source( eta ) ),
                      eta,
                      ExtendFunctorToHomotopyCategoriesByChains( Range( eta ) ) )
);

##
InstallMethod( ExtendNaturalTransformationToHomotopyCategoriesByCochains,
          [ IsCapNaturalTransformation ],
  
  eta -> _homotopy_ExtendNaturalTransformationToHomotopyCategories(
                      ExtendFunctorToHomotopyCategoriesByCochains( Source( eta ) ),
                      eta,
                      ExtendFunctorToHomotopyCategoriesByCochains( Range( eta ) ) )
);

