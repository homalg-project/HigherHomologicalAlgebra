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
    
    return G;
    
end );

##
InstallMethod( LocalizationFunctorByProjectiveObjects,
          [ IsHomotopyCategory ],
  
  function ( homotopy_category )
    local cat, projs, homotopy_category_projs, name, F;
    
    cat := DefiningCategory( homotopy_category );
    
    projs := ValueGlobal( "FullSubcategoryOfProjectiveObjects" )( cat );
    
    homotopy_category_projs := HomotopyCategoryByCochains( projs );
    
    name := "Localization functor via projective objects";
    
    F := CapFunctor( name, homotopy_category, homotopy_category_projs );
    
    ##
    AddObjectFunction( F,
      function( C )
        local PC, objs, diffs;
        
        PC := ProjectiveResolution( UnderlyingCell( C ), true );
        
        objs := AsZFunction( i -> AsSubcategoryCell( projs, PC[i] ) );
        diffs := AsZFunction( i -> AsSubcategoryCell( projs, PC^i ) );
        
        return CreateComplex( homotopy_category_projs, [ objs, diffs, LowerBound( PC ), UpperBound( PC ) ] );
        
    end );
    
    ##
    AddMorphismFunction( F,
      function( S, phi, R )
        local P_phi, morphisms;
        
        P_phi := MorphismBetweenProjectiveResolutions( UnderlyingCell( phi ), true );
        
        morphisms := AsZFunction( i -> AsSubcategoryCell( projs, P_phi[i] ) );
        
        return CreateComplexMorphism( homotopy_category_projs, S, morphisms, R );
        
    end );
    
    return F;
    
end );

##
InstallMethod( LocalizationFunctorByInjectiveObjects,
          [ IsHomotopyCategory ],
  function( homotopy_category )
    local cat, projs, homotopy_category_projs, name, F;
    
    cat := DefiningCategory( homotopy_category );
    
    projs := ValueGlobal( "FullSubcategoryOfInjectiveObjects" )( cat );
    
    homotopy_category_projs := HomotopyCategoryByCochains( projs );
    
    name := "Localization functor via injective objects";
    
    F := CapFunctor( name, homotopy_category, homotopy_category_projs );
    
    ##
    AddObjectFunction( F,
      function( C )
        local PC, objs, diffs;
        
        PC := InjectiveResolution( UnderlyingCell( C ), true );
        
        objs := AsZFunction( i -> AsSubcategoryCell( projs, PC[i] ) );
        diffs := AsZFunction( i -> AsSubcategoryCell( projs, PC^i ) );
        
        return CreateComplex( homotopy_category_projs, [ objs, diffs, LowerBound( PC ), UpperBound( PC ) ] );
        
    end );
    
    ##
    AddMorphismFunction( F,
      function( S, phi, R )
        local P_phi, morphisms;
        
        P_phi := MorphismBetweenInjectiveResolutions( UnderlyingCell( phi ), true );
        
        morphisms := AsZFunction( i -> AsSubcategoryCell( projs, P_phi[i] ) );
        
        return CreateComplexMorphism( homotopy_category_projs, S, morphisms, R );
        
    end );
    
    return F;
    
end );

