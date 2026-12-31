# SPDX-License-Identifier: GPL-2.0-or-later
# HomotopyCategories: Homotopy categories of additive categories
#
# Implementations
#

##
InstallMethod( StalkFunctorOp,
          [ IsHomotopyCategory, IsInt ],

  function( K, i )
    local F;

    F := CapFunctor( Concatenation( "Stalk functor in degree ", String( i ) ), DefiningCategory( K ), K );

    AddObjectFunction( F, X -> CreateComplex( K, X, i ) );

    AddMorphismFunction( F,
      { S, f, T } -> CreateComplexMorphism( K, S, [ f ], i, T )
    );

    return F;

end );

##
BindGlobal( "_homotopy_HomologyFunctor",

  function( K, i, on_objects, on_morphisms )
    local F;

    F := CapFunctor( Concatenation( "(Co)homology functor in degree ", String( i ) ), K, DefiningCategory( K ) );

    AddObjectFunction( F, X -> on_objects( X, i ) );

    AddMorphismFunction( F, { S, f, T } -> on_morphisms( f, i ) );

    return F;

end );

##
InstallMethod( HomologyFunctorOp,
          [ IsHomotopyCategoryByChains, IsInt ],

  { K, i } -> _homotopy_HomologyFunctor( K, i, HomologyAt, HomologyFunctorialAt )
);

##
InstallMethod( CohomologyFunctorOp,
          [ IsHomotopyCategoryByCochains, IsInt ],

  { K, i } -> _homotopy_HomologyFunctor( K, i, CohomologyAt, CohomologyFunctorialAt )
);

##
InstallMethod( StalkEquivalenceOp,
          [ IsHomotopyCategory, IsInt ],

  function( K, i )
    local full;

    full := FullSubcategoryByObjectMembershipFunction( K,
      { cat, X } -> LowerBound( X ) > UpperBound( X ) or
          ( LowerBound( X ) >= i and UpperBound( X ) <= i )
      : name_of_full_subcategory := Concatenation( "Stalks in degree ", String( i ) ) );

    return RestrictFunctorToFullSubcategoryOfRange( StalkFunctor( K, i ), full );

end );

##
InstallMethod( InverseStalkEquivalenceOp,
          [ IsHomotopyCategory, IsInt ],

  function( K, i )
    local F;

    F := CapFunctor( "Evaluation on stalks", RangeOfFunctor( StalkEquivalence( K, i ) ), DefiningCategory( K ) );

    AddObjectFunction( F, X -> UnderlyingCell( X )[i] );

    AddMorphismFunction( F, { S, f, T } -> UnderlyingCell( f )[i] );

    return F;

end );

##
InstallMethod( EquivalenceToCochainCategory,
          [ IsHomotopyCategoryByChains ],

  function( K )
    local F;

    F := CapFunctor( "Degree reversal from chains to cochains up to homotopy", K, ModelingCategory( K ) );

    AddObjectFunction( F, X -> ModelingObject( K, X ) );

    AddMorphismFunction( F, { S, f, T } -> ModelingMorphism( K, f ) );

    return F;

end );

##
InstallMethod( EquivalenceToChainCategory,
          [ IsHomotopyCategoryByCochains ],

  K -> ReinterpretationFunctor( HomotopyCategoryByChains( DefiningCategory( K ) ) )
);


##
InstallMethod( ExtendFunctorToHomotopyCategoriesByCochains,
          [ IsCapFunctor ],
  
  function ( F )
    local homotopy_category_1, homotopy_category_2, name, G;
    
    homotopy_category_1 := HomotopyCategoryByCochains( SourceOfFunctor( F ) );
    homotopy_category_2 := HomotopyCategoryByCochains( RangeOfFunctor( F ) );
    
    name := Concatenation( "Extension of ( ", Name( F ), " ) to homotopy categories by cochains" );
    
    G := CapFunctor( name, homotopy_category_1, homotopy_category_2 );
    
    F := ExtendFunctorToComplexesCategoriesByCochains( F );
    
    AddObjectFunction( G, C -> ObjectConstructor( homotopy_category_2, ApplyFunctor( F, UnderlyingCell( C ) ) ) );
    
    AddMorphismFunction( G, { S, alpha, R } -> MorphismConstructor( S, ApplyFunctor( F, UnderlyingCell( alpha ) ), R ) );

    SetShiftComparisonByComponents( G,
      { S, X, T } -> CreateComplexMorphism( homotopy_category_2, S,
          AsZFunction( i -> IdentityMorphism( S[i] ) ), T )
    );
    
    return G;
    
end );

##
InstallMethod( ExtendFunctorToHomotopyCategoriesByChains,
          [ IsCapFunctor ],
  
  function ( F )
    local homotopy_category_1, homotopy_category_2, name, G;
    
    homotopy_category_1 := HomotopyCategoryByChains( SourceOfFunctor( F ) );
    homotopy_category_2 := HomotopyCategoryByChains( RangeOfFunctor( F ) );
    
    name := Concatenation( "Extension of ( ", Name( F ), " ) to homotopy categories by chains" );
    
    G := CapFunctor( name, homotopy_category_1, homotopy_category_2 );
    
    F := ExtendFunctorToComplexesCategoriesByChains( F );
    
    AddObjectFunction( G, C -> ObjectConstructor( homotopy_category_2, ApplyFunctor( F, UnderlyingCell( C ) ) ) );
    
    AddMorphismFunction( G, { S, alpha, R } -> MorphismConstructor( S, ApplyFunctor( F, UnderlyingCell( alpha ) ), R ) );

    SetShiftComparisonByComponents( G,
      { S, X, T } -> CreateComplexMorphism( homotopy_category_2, S,
          AsZFunction( i -> IdentityMorphism( S[i] ) ), T )
    );
    
    return G;
    
end );

##
BindGlobal( "_homotopy_ResolutionFunctor",

  function( K, subcategory, resolve, compare, name )
    local A, L, F;

    A := subcategory( DefiningCategory( K ) );

    L := HomotopyCategoryByCochains( A );

    F := CapFunctor( name, K, L );

    AddObjectFunction( F,
      function( X )
        local R, lo, hi, z;

        lo := LowerBound( X );
        hi := UpperBound( X );

        if lo > hi then
            z := ZeroObject( DefiningCategory( K ) );

            return CreateComplex( L,
                [ AsZFunction( i -> AsSubcategoryCell( A, z ) ),
                  AsZFunction( i -> AsSubcategoryCell( A, ZeroMorphism( z, z ) ) ), 1, 0 ] );
        elif not IsInt( lo ) or not IsInt( hi ) then
            Error( "finite resolution functors require finite support bounds" );
        fi;

        R := resolve( UnderlyingCell( X ), true );

        return CreateComplex( L,
            [ AsZFunction( i -> AsSubcategoryCell( A, R[i] ) ),
              AsZFunction( i -> AsSubcategoryCell( A, R^i ) ),
              LowerBound( R ), UpperBound( R ) ] );

    end );

    AddMorphismFunction( F,
      function( S, f, T )
        local g;

        if LowerBound( Source( f ) ) > UpperBound( Source( f ) ) or
           LowerBound( Range( f ) ) > UpperBound( Range( f ) ) then
            return CreateComplexMorphism( L, S,
                AsZFunction( i -> AsSubcategoryCell( A,
                    ZeroMorphism( UnderlyingCell( S[i] ), UnderlyingCell( T[i] ) ) ) ), T );
        fi;

        g := compare( UnderlyingCell( f ), true );

        return CreateComplexMorphism( L, S,
            AsZFunction( i -> AsSubcategoryCell( A, g[i] ) ), T );

    end );

    return F;

end );

##
BindGlobal( "_homotopy_TransportResolutionFunctor",

  function( K, F )

    return PreCompose( PreCompose( EquivalenceToCochainCategory( K ), F ),
        EquivalenceToChainCategory( RangeOfFunctor( F ) ) );

end );

##
InstallMethod( LocalizationFunctorByProjectiveObjects,
          [ IsHomotopyCategory ],

  function( K )

    if IsHomotopyCategoryByChains( K ) then
        return _homotopy_TransportResolutionFunctor( K,
            LocalizationFunctorByProjectiveObjects( ModelingCategory( K ) ) );
    fi;

    return _homotopy_ResolutionFunctor( K, FullSubcategoryOfProjectiveObjects,
        ProjectiveResolution, MorphismBetweenProjectiveResolutions,
        "Localization functor via projective objects" );

end );

##
InstallMethod( LocalizationFunctorByInjectiveObjects,
          [ IsHomotopyCategory ],

  function( K )

    if IsHomotopyCategoryByChains( K ) then
        return _homotopy_TransportResolutionFunctor( K,
            LocalizationFunctorByInjectiveObjects( ModelingCategory( K ) ) );
    fi;

    return _homotopy_ResolutionFunctor( K, FullSubcategoryOfInjectiveObjects,
        InjectiveResolution, MorphismBetweenInjectiveResolutions,
        "Localization functor via injective objects" );

end );

##
InstallMethod( ProjectiveResolutionFunctor,
          [ IsCapCategory ],

  function( A )
    local K;

    K := HomotopyCategoryByCochains( A );

    return PreCompose( StalkFunctor( K, 0 ), LocalizationFunctorByProjectiveObjects( K ) );

end );

##
InstallMethod( InjectiveResolutionFunctor,
          [ IsCapCategory ],

  function( A )
    local K;

    K := HomotopyCategoryByCochains( A );

    return PreCompose( StalkFunctor( K, 0 ), LocalizationFunctorByInjectiveObjects( K ) );

end );
