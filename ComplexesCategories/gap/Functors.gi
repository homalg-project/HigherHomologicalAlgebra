# SPDX-License-Identifier: GPL-2.0-or-later
# ComplexesCategories: Category of (co)chain complexes of an additive category
#
# Implementations
#
##
InstallMethod( StalkFunctorOp,
          [ IsComplexesCategory, IsInt ],

  function( ch_cat, i )
    local F;

    F := CapFunctor( Concatenation( "Stalk functor in degree ", String( i ) ), UnderlyingCategory( ch_cat ), ch_cat );

    AddObjectFunction( F,
      o -> CreateComplex( ch_cat, o, i )
    );

    AddMorphismFunction( F,
      { S, phi, R } -> CreateComplexMorphism( ch_cat, S, [ phi ], i, R )
    );

    return F;

end );

##
InstallMethod( EquivalenceToCochainCategory,
          [ IsComplexesCategoryByChains ],

  function( ch_cat )
    local F;

    F := CapFunctor( "Degree-reversal equivalence from chains to cochains", ch_cat, ModelingCategory( ch_cat ) );

    AddObjectFunction( F,
      C -> ModelingObject( ch_cat, C )
    );

    AddMorphismFunction( F,
      { S, phi, R } -> ModelingMorphism( ch_cat, phi )
    );

    return F;

end );

##
InstallMethod( EquivalenceToChainCategory,
          [ IsComplexesCategoryByCochains ],

  coch_cat -> ReinterpretationFunctor( ComplexesCategoryByChains( UnderlyingCategory( coch_cat ) ) )
);

##
BindGlobal( "_complexes_InclusionFunctorIntoComplexesCategory",
  
  function( cat, over_cochains )
    local ch_cat, F;
    
    if over_cochains = true then
      ch_cat := ComplexesCategoryByCochains( cat );
    else
      ch_cat := ComplexesCategoryByChains( cat );
    fi;
    
    F := CapFunctor( "The natural inclusion functor", cat, ch_cat );
    
    AddObjectFunction( F,
      o -> CreateComplex( ch_cat, o, 0 )
    );
    
    AddMorphismFunction( F,
      { S, phi, R } -> CreateComplexMorphism( ch_cat, S, [ phi ], 0, R )
    );
    
    return F;
    
end );

##
InstallMethod( InclusionFunctorIntoComplexesCategoryByCochains,
          [ IsCapCategory ],
  
  cat -> _complexes_InclusionFunctorIntoComplexesCategory( cat, true )
);

##
InstallMethod( InclusionFunctorIntoComplexesCategoryByChains,
          [ IsCapCategory ],
  
  cat -> _complexes_InclusionFunctorIntoComplexesCategory( cat, false )
);

##
BindGlobal( "_complexes_ExtendFunctorToComplexesCategories",
  
  function( S, F, T )
    local name, ch_F;
    
    if ForAll( [ S, T ], IsComplexesCategoryByCochains ) then
        name := "co";
    else
        name := "";
    fi;
    
    ch_F := CapFunctor( Concatenation( "Extension of ( ", Name( F ), " ) to ", name, "chain complexes" ), S, T );
    
    AddObjectFunction( ch_F, C ->
          CreateComplex(
                T,
                ApplyMap( Objects( C ), o -> ApplyFunctor( F, o ) ),
                ApplyMap( Differentials( C ), delta -> ApplyFunctor( F, delta ) ),
                LowerBound( C ),
                UpperBound( C ) ) );
    
    AddMorphismFunction( ch_F,
      { source, phi, range } ->
          CreateComplexMorphism(
                T,
                source,
                ApplyMap( Morphisms( phi ), m -> ApplyFunctor( F, m ) ),
                range ) );
    
    return ch_F;
    
end );

##
InstallMethod( ExtendFunctorToComplexesCategoriesByChains,
          [ IsCapFunctor ],
  F -> _complexes_ExtendFunctorToComplexesCategories(
              ComplexesCategoryByChains( SourceOfFunctor( F ) ),
              F,
              ComplexesCategoryByChains( RangeOfFunctor( F ) ) ) );

##
InstallMethod( ExtendFunctorToComplexesCategoriesByCochains,
          [ IsCapFunctor ],
  F -> _complexes_ExtendFunctorToComplexesCategories(
              ComplexesCategoryByCochains( SourceOfFunctor( F ) ),
              F,
              ComplexesCategoryByCochains( RangeOfFunctor( F ) ) ) );
 
##
BindGlobal( "_complexes_HomologyFunctor",

  function( ch_cat, i, homology_on_objects, homology_on_morphisms )
    local F;

    F := CapFunctor( Concatenation( "(Co)homology functor in degree ", String( i ) ), ch_cat, UnderlyingCategory( ch_cat ) );

    AddObjectFunction( F,
      C -> homology_on_objects( C, i )
    );

    AddMorphismFunction( F,
      { S, phi, R } -> homology_on_morphisms( phi, i )
    );

    return F;

end );

##
InstallMethod( HomologyFunctorOp,
          [ IsComplexesCategoryByChains, IsInt ],

  { ch_cat, i } -> _complexes_HomologyFunctor( ch_cat, i, HomologyAt, HomologyFunctorialAt )
);

##
InstallMethod( CohomologyFunctorOp,
          [ IsComplexesCategoryByCochains, IsInt ],

  { ch_cat, i } -> _complexes_HomologyFunctor( ch_cat, i, CohomologyAt, CohomologyFunctorialAt )
);
