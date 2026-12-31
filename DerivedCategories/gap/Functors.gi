# SPDX-License-Identifier: GPL-2.0-or-later
# DerivedCategories: Derived categories of Abelian categories
#
# Implementations
#
InstallMethod( LocalizationFunctor,
              [ IsHomotopyCategory ],
  function( homotopy_cat )
    local cat, derived_cat, name, L;
    
    cat := DefiningCategory( homotopy_cat );
    
    derived_cat := DerivedCategoryByCochains( cat );
    
    name := "Localization functor from homotopy category into derived category";
    
    L := CapFunctor( name, homotopy_cat, derived_cat );
    
    AddObjectFunction( L, C -> ObjectConstructor( derived_cat, C ) );
    
    AddMorphismFunction( L, { S, alpha, R } -> MorphismConstructor( S, [ IdentityMorphism( homotopy_cat, Source( alpha ) ), alpha ], R ) );
    
    return L;
    
end );

##
InstallMethod( UniversalFunctorFromDerivedCategory,
          [ IsCapFunctor ],
  
  function( F )
    local homotopy_cat, localization_cat, cat, derived_cat, name, U;
    
    homotopy_cat := SourceOfFunctor( F );
    
    localization_cat := RangeOfFunctor( F );
    
    if not IsHomotopyCategory( homotopy_cat ) then
      
      Error( "the argument must be a functor from a homotopy category of an abelian category!\n" );
      
    fi;
    
    cat := DefiningCategory( homotopy_cat );
    
    derived_cat := DerivedCategoryByCochains( cat );
    
    name := "Universal functor from derived category";
    
    U := CapFunctor( name, derived_cat, localization_cat );
    
    AddObjectFunction( U,
      function ( C )
        
        return ApplyFunctor( F, UnderlyingCell( C ) );
        
    end );
    
    AddMorphismFunction( U,
      function ( S, alpha, R )
        local pair;
        
        pair := DefiningPairOfMorphisms( alpha );
        
        return PreCompose( localization_cat, InverseForMorphisms( localization_cat, ApplyFunctor( F, pair[1] ) ), ApplyFunctor( F, pair[2] ) );
        
    end );
    
    return U;
    
end );


##
InstallMethod( StalkFunctorOp,
          [ IsDerivedCategoryByCochains, IsInt ],

  function( D, i )
    local K;

    K := UnderlyingCategory( D );

    return PreCompose( StalkFunctor( K, i ), LocalizationFunctor( K ) );

end );

##
InstallMethod( CohomologyFunctorOp,
          [ IsDerivedCategoryByCochains, IsInt ],

  function( D, i )

    return UniversalFunctorFromDerivedCategory( CohomologyFunctor( UnderlyingCategory( D ), i ) );

end );

##
# The caller supplies preservation of quasi-isomorphisms by G.
BindGlobal( "_derived_DescendFunctorToDerivedCategoriesByCochains",

  function( G )
    local D, E, H;

    D := DerivedCategoryByCochains( DefiningCategory( SourceOfFunctor( G ) ) );

    E := DerivedCategoryByCochains( DefiningCategory( RangeOfFunctor( G ) ) );

    H := CapFunctor( Concatenation( "Descent of ( ", Name( G ), " ) to derived categories" ), D, E );

    AddObjectFunction( H,
      X -> ObjectConstructor( E, ApplyFunctor( G, UnderlyingCell( X ) ) )
    );

    AddMorphismFunction( H,
      function( S, f, T )
        local pair;

        pair := DefiningPairOfMorphisms( f );

        return MorphismConstructor( E, S,
            [ ApplyFunctor( G, pair[1] ), ApplyFunctor( G, pair[2] ) ], T );

    end );

    return H;

end );

##
InstallMethod( ExtendExactFunctorToDerivedCategoriesByCochains,
          [ IsCapFunctor ],

  F -> _derived_DescendFunctorToDerivedCategoriesByCochains(
      ExtendFunctorToHomotopyCategoriesByCochains( F ) )
);

##
BindGlobal( "_derived_DeriveFunctorByCochains",

  function( F, localization )
    local R, inclusion, G;

    R := localization( HomotopyCategoryByCochains( SourceOfFunctor( F ) ) );

    inclusion := InclusionFunctor( DefiningCategory( RangeOfFunctor( R ) ) );

    G := PreCompose( R, ExtendFunctorToHomotopyCategoriesByCochains( inclusion ) );

    G := PreCompose( G, ExtendFunctorToHomotopyCategoriesByCochains( F ) );

    return _derived_DescendFunctorToDerivedCategoriesByCochains( G );

end );

##
InstallMethod( LeftDerivedFunctorByCochains,
          [ IsCapFunctor ],

  F -> _derived_DeriveFunctorByCochains( F, LocalizationFunctorByProjectiveObjects )
);

##
InstallMethod( RightDerivedFunctorByCochains,
          [ IsCapFunctor ],

  F -> _derived_DeriveFunctorByCochains( F, LocalizationFunctorByInjectiveObjects )
);

##
InstallMethodWithCache( UnitOfDerivedAdjunctionByCochains,
          [ IsCapFunctor, IsCapFunctor, IsCapNaturalTransformation ],

  function( T, H, eta )
    local L, R, kT, kH, unit, derived;

    L := LeftDerivedFunctorByCochains( T );

    R := RightDerivedFunctorByCochains( H );

    kT := ExtendFunctorToHomotopyCategoriesByCochains( T );

    kH := ExtendFunctorToHomotopyCategoriesByCochains( H );

    unit := ExtendNaturalTransformationToHomotopyCategoriesByCochains( eta );

    derived := NaturalTransformation( "Derived unit", IdentityFunctor( SourceOfFunctor( L ) ), PreCompose( L, R ) );

    AddNaturalTransformationFunction( derived,
      function( S, X, U )
        local q, i, m;

        q := QuasiIsomorphismFromProjectiveResolution( UnderlyingCell( X ), true );

        i := QuasiIsomorphismIntoInjectiveResolution( ApplyFunctor( kT, Source( q ) ), true );

        m := PreCompose( ApplyNaturalTransformation( unit, Source( q ) ), ApplyFunctor( kH, i ) );

        return MorphismConstructor( S, [ q, m ], U );

    end );

    return derived;

end );

##
InstallMethodWithCache( CounitOfDerivedAdjunctionByCochains,
          [ IsCapFunctor, IsCapFunctor, IsCapNaturalTransformation ],

  function( T, H, epsilon )
    local L, R, kT, kH, counit, derived, loc;

    L := LeftDerivedFunctorByCochains( T );

    R := RightDerivedFunctorByCochains( H );

    kT := ExtendFunctorToHomotopyCategoriesByCochains( T );

    kH := ExtendFunctorToHomotopyCategoriesByCochains( H );

    counit := ExtendNaturalTransformationToHomotopyCategoriesByCochains( epsilon );

    loc := LocalizationFunctor( RangeOfFunctor( kT ) );

    derived := NaturalTransformation( "Derived counit", PreCompose( R, L ), IdentityFunctor( RangeOfFunctor( L ) ) );

    AddNaturalTransformationFunction( derived,
      function( S, Y, U )
        local i, q, m;

        i := QuasiIsomorphismIntoInjectiveResolution( UnderlyingCell( Y ), true );

        q := QuasiIsomorphismFromProjectiveResolution( ApplyFunctor( kH, Range( i ) ), true );

        m := PreCompose( ApplyFunctor( kT, q ), ApplyNaturalTransformation( counit, Range( i ) ) );

        return PreCompose( ApplyFunctor( loc, m ), InverseForMorphisms( ApplyFunctor( loc, i ) ) );

    end );

    return derived;

end );
