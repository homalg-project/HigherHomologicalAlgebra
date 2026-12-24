# SPDX-License-Identifier: GPL-2.0-or-later

#! @Chapter Operation reference
#! @Section Exact structures
DeclareProperty( "IsExactCategory", IsCapCategory );
DeclareProperty( "IsFrobeniusCategory", IsCapCategory );
AddCategoricalProperty( [ "IsExactCategory", "IsExactCategory" ] );
AddCategoricalProperty( [ "IsFrobeniusCategory", "IsFrobeniusCategory" ] );

#! @Description
#! Test whether a is the first map of some conflation.
#! @Arguments a
DeclareProperty( "IsInflation", IsCapCategoryMorphism );

#! @Description
#! Test whether a is the second map of some conflation.
#! @Arguments a
DeclareProperty( "IsDeflation", IsCapCategoryMorphism );

#! @Description
#! Test whether a and b form an admissible kernel-cokernel pair. Vanishing of the composite alone is insufficient.
#! @Arguments a, b
DeclareOperation( "IsConflationPair", [ IsCapCategoryMorphism, IsCapCategoryMorphism ] );

#! @Description
#! For a deflation a, return the inflation paired with a.
#! @Arguments a
DeclareAttribute( "ExactKernelEmbedding", IsCapCategoryMorphism );

#! @Description
#! For an inflation a, return the deflation paired with a.
#! @Arguments a
DeclareAttribute( "ExactCokernelProjection", IsCapCategoryMorphism );

#! @Description
#! Return the source of the exact kernel embedding of the deflation a.
#! @Arguments a
DeclareAttribute( "ExactKernelObject", IsCapCategoryMorphism );

#! @Description
#! Return the target of the exact cokernel projection of the inflation a.
#! @Arguments a
DeclareAttribute( "ExactCokernelObject", IsCapCategoryMorphism );

#! @Description
#! For an inflation a and a map b factoring through a, return the unique $u$ with $ua=b$.
#! @Arguments a, b
DeclareOperation( "LiftAlongInflation", [ IsCapCategoryMorphism, IsCapCategoryMorphism ] );

#! @Description
#! For a deflation a and a map b factoring through a, return the unique $u$ with $au=b$.
#! @Arguments a, b
DeclareOperation( "ColiftAlongDeflation", [ IsCapCategoryMorphism, IsCapCategoryMorphism ] );

#! @Description
#! Given a deflation a and $ba=0$, return the unique $u$ with $uk=b$ for the chosen kernel $k$ of a.
#! @Arguments a, b
DeclareOperation( "ExactKernelLift", [ IsCapCategoryMorphism, IsCapCategoryMorphism ] );

#! @Description
#! Given an inflation a and $ab=0$, return the unique $u$ with $qu=b$ for the chosen cokernel $q$ of a.
#! @Arguments a, b
DeclareOperation( "ExactCokernelColift", [ IsCapCategoryMorphism, IsCapCategoryMorphism ] );

#! @Section Pushouts and pullbacks
#! @Description
#! Push out the inflation a along b with the same source. The second leg is an inflation.
#! @Arguments a, b
DeclareOperation( "ExactPushout", [ IsCapCategoryMorphism, IsCapCategoryMorphism ] );

#! @Description
#! Pull back the deflation a along b with the same target. The second projection is a deflation.
#! @Arguments a, b
DeclareOperation( "ExactFiberProduct", [ IsCapCategoryMorphism, IsCapCategoryMorphism ] );

#! @Description
#! Return the map from the target of a to the pushout of the inflation a along b.
#! @Arguments a, b
DeclareOperation( "InjectionOfFirstCofactorOfExactPushout", [ IsCapCategoryMorphism, IsCapCategoryMorphism ] );

#! @Description
#! Return the map from the pullback of the deflation a along b to the source of a.
#! @Arguments a, b
DeclareOperation( "ProjectionInFirstFactorOfExactFiberProduct", [ IsCapCategoryMorphism, IsCapCategoryMorphism ] );

#! @Description
#! Return the induced inflation from the target of b to the pushout.
#! @Arguments a, b
DeclareOperation( "InjectionOfSecondCofactorOfExactPushout", [ IsCapCategoryMorphism, IsCapCategoryMorphism ] );

#! @Description
#! Return the induced deflation from the pullback to the source of b.
#! @Arguments a, b
DeclareOperation( "ProjectionInSecondFactorOfExactFiberProduct", [ IsCapCategoryMorphism, IsCapCategoryMorphism ] );

#! @Description
#! For an inflation a and $ac=bd$, return the unique map from the pushout of a and b restricting to c and d.
#! @Arguments a, b, c, d
DeclareOperation( "UniversalMorphismFromExactPushout", [ IsCapCategoryMorphism, IsCapCategoryMorphism, IsCapCategoryMorphism, IsCapCategoryMorphism ] );

#! @Description
#! For a deflation a and $ca=db$, return the unique map into the pullback of a and b with components c and d.
#! @Arguments a, b, c, d
DeclareOperation( "UniversalMorphismIntoExactFiberProduct", [ IsCapCategoryMorphism, IsCapCategoryMorphism, IsCapCategoryMorphism, IsCapCategoryMorphism ] );

#! @Section Relative projectives and injectives
#! @Description
#! Test whether maps from X lift along every deflation.
#! @Arguments X
DeclareProperty( "IsExactProjectiveObject", IsCapCategoryObject );

#! @Description
#! Test whether maps into X extend across every inflation.
#! @Arguments X
DeclareProperty( "IsExactInjectiveObject", IsCapCategoryObject );

#! @Description
#! Return a chosen inflation $i_X:X\to I_X$ into a relative injective.
#! @Arguments X
DeclareAttribute( "InflationIntoSomeExactInjectiveObject", IsCapCategoryObject );

#! @Description
#! Return a chosen deflation $p_X:P_X\to X$ from a relative projective.
#! @Arguments X
DeclareAttribute( "DeflationFromSomeExactProjectiveObject", IsCapCategoryObject );

#! @Description
#! Given a from a relative projective and a deflation b with the same target, return a lift $l$ with $lb=a$.
#! @Arguments a, b
DeclareOperation( "ExactProjectiveLift", [ IsCapCategoryMorphism, IsCapCategoryMorphism ] );

#! @Description
#! Given an inflation a and a map b into a relative injective with the same source, return an extension $h$ with $ah=b$.
#! @Arguments a, b
DeclareOperation( "ExactInjectiveColift", [ IsCapCategoryMorphism, IsCapCategoryMorphism ] );

#! @Description
#! For $a:X\to Y$, decide whether $l p_Y=a$ has a solution. In a Frobenius category this tests stable vanishing.
#! @Arguments a
DeclareProperty( "IsLiftableAlongDeflationFromSomeExactProjectiveObject", IsCapCategoryMorphism );

#! @Description
#! For $a:X\to Y$, decide whether $i_X h=a$ has a solution. In a Frobenius category this tests stable vanishing.
#! @Arguments a
DeclareProperty( "IsColiftableAlongInflationIntoSomeExactInjectiveObject", IsCapCategoryMorphism );

#! @Description
#! For $a:X\to Y$ admitting an extension, return $h:I_X\to Y$ with $i_X h=a$.
#! @Arguments a
DeclareAttribute( "ColiftAlongInflationIntoSomeExactInjectiveObject", IsCapCategoryMorphism );

#! @Description
#! For $a:X\to Y$ admitting a lift, return $l:X\to P_Y$ with $l p_Y=a$.
#! @Arguments a
DeclareAttribute( "LiftAlongDeflationFromSomeExactProjectiveObject", IsCapCategoryMorphism );

#! @Section Installing exact structures
#! @Description
#! Use all short exact sequences of the abelian category C before finalization.
#! @Arguments C
DeclareOperation( "AddExactStructureFromAbelianCategory", [ IsCapCategory ] );

#! @Description
#! Choose split conflations and identity approximations before finalization.
#! Requires split tests and kernels and cokernels on split maps.
#! @Arguments C
DeclareOperation( "AddSplitExactStructure", [ IsCapCategory ] );

#! @Description
#! Supply an inflation i(X) into a relative injective and a deflation p(X) from a relative projective for each X before finalization.
#! The caller certifies the Frobenius axioms.
#! @Arguments C, i, p
DeclareOperation( "AddFrobeniusStructure", [ IsCapCategory, IsFunction, IsFunction ] );
