# SPDX-License-Identifier: GPL-2.0-or-later

DeclareCategory( "IsStableCategory", IsQuotientCategory );
DeclareProperty( "IsStableCategoryFromExactStructure", IsStableCategory );
DeclareCategory( "IsStableCategoryCell", IsCapCategoryCell );
DeclareCategory( "IsStableCategoryObject", IsStableCategoryCell and IsQuotientCategoryObject );
DeclareCategory( "IsStableCategoryMorphism", IsStableCategoryCell and IsQuotientCategoryMorphism );

#! @Chapter Operation reference
#! @Section Quotient constructors
#! @Description
#! Quotient of a finalized additive category by a two-sided additive ideal.
#! The predicate tests membership of an ambient morphism in the ideal.
#! @Arguments C, predicate
DeclareOperation( "StableCategory", [ IsCapCategory, IsFunction ] );

#! @Description
#! Use the lifting system installed on the finalized additive category C.
#! @Arguments C
DeclareOperation( "StableCategoryByClassOfLiftingObjects", [ IsCapCategory ] );

#! @Description
#! Supply a function assigning to each $Y$ a right $\mathcal L$-approximation $p_Y:L_Y\to Y$.
#! @Arguments C, approximation
DeclareOperation( "StableCategoryByClassOfLiftingObjects", [ IsCapCategory, IsFunction ] );

#! @Description
#! Use the colifting system installed on the finalized additive category C.
#! @Arguments C
DeclareOperation( "StableCategoryByClassOfColiftingObjects", [ IsCapCategory ] );

#! @Description
#! Supply a function assigning to each $X$ a left $\mathcal Q$-approximation $i_X:X\to Q_X$.
#! @Arguments C, approximation
DeclareOperation( "StableCategoryByClassOfColiftingObjects", [ IsCapCategory, IsFunction ] );

#! @Description
#! Use the exact operations installed on a finalized Frobenius category.
#! @Arguments C
DeclareOperation( "StableCategoryOfFrobeniusCategory", [ IsCapCategory ] );

#! @Description
#! Compatibility form for finalized categories without an installed exact structure.
#! The caller certifies a Frobenius exact structure. Supply stable choices
#! of inflations into injectives and deflations from projectives.
#! Ambient kernels, cokernels, pushouts, lifts and colifts must compute
#! the corresponding exact constructions on these maps.
#! @Arguments C, inflation, deflation
DeclareOperation( "StableCategoryOfFrobeniusCategory", [ IsCapCategory, IsFunction, IsFunction ] );

DeclareOperation( "StableCategoryObject", [ IsStableCategory, IsCapCategoryObject ] );
DeclareOperation( "StableCategoryMorphism", [ IsStableCategory, IsCapCategoryMorphism ] );
DeclareOperation( "StableCategoryMorphism", [ IsStableCategoryObject, IsCapCategoryMorphism, IsStableCategoryObject ] );
DeclareAttribute( "CongruencyTestFunction", IsStableCategory );

DeclareAttribute( "StableHomRelationFunction", IsStableCategory );

#! @Section Stable Hom objects
#! @Description
#! Return the morphism in the range of the ambient Hom structure whose
#! image represents maps factoring through the distinguished class.
#! Both arguments must belong to the same stable category with an induced Hom structure.
#! @Arguments X, Y
DeclareOperation( "StableHomRelation", [ IsStableCategoryObject, IsStableCategoryObject ] );

#! @Description
#! Return the cokernel projection from the ambient Hom object to the stable
#! Hom object. Its kernel is the image of <C>StableHomRelation( X, Y )</C>.
#! @Arguments X, Y
DeclareOperation( "StableHomProjection", [ IsStableCategoryObject, IsStableCategoryObject ] );

#! @Section Conflations and exact triangles
#! @Description
#! Let $S$ be the stable category of a Frobenius exact category and
#! $X\stackrel{i}{\longrightarrow}Y\stackrel{p}{\longrightarrow}Z$ a conflation in its ambient category.
#! Choose $a:X\to I_X$ with cokernel $r:I_X\to\Sigma X$ as in the
#! suspension construction. Extend $a$ to $u:Y\to I_X$ with $iu=a$.
#! Return $[d]$ where $pd=-ur$. For any $s:W\to Z$, $[s][d]=0$
#! exactly when $s$ lifts through $p$. In particular $[d]=0$ exactly
#! when the conflation splits.
#! <P/>
#! To see the sign, let $k:I_X\to C(i)$ and $j:Y\to C(i)$ be the
#! pushout maps. Since $ak=ij$, the difference $j-uk$ kills $i$ and
#! defines $h:Z\to C(i)$ with $ph=j-uk$. The standard triangle uses
#! $j$ and the map $q$ with $kq=r$ and $jq=0$. Hence $d=hq$ satisfies
#! $pd=(j-uk)q=-ur$. The map induced directly on cokernels is $-d$.
#! @Arguments S, i, p
DeclareOperation( "ConnectingMorphismOfConflation", [ IsStableCategory, IsCapCategoryMorphism, IsCapCategoryMorphism ] );

#! @Description
#! Return the triangle with arrows given by the classes of $i,p,d$ above.
#! The comparison to the standard triangle is $(1,1,[h])$ as above.
#! The inverse is induced by zero on $I_X$ and $p$ on $Y$.
#! Both witnesses are stored, so no triangle recognition solver is needed.
#! @Arguments S, i, p
DeclareOperation( "ExactTriangleFromConflation", [ IsStableCategory, IsCapCategoryMorphism, IsCapCategoryMorphism ] );

#! @Description
#! Given two triangles obtained from conflations and three ambient maps
#! between their terms, check the two ambient squares and return the
#! induced morphism of triangles in the stable category.
#! @Arguments T, a, b, c, U
DeclareOperation( "MorphismOfExactTrianglesFromMorphismOfConflations",
    [ IsCategoryOfExactTrianglesObject, IsCapCategoryMorphism, IsCapCategoryMorphism, IsCapCategoryMorphism, IsCategoryOfExactTrianglesObject ] );

#! @Description
#! For an exact triangle $T$ in the stable category with first arrow
#! represented by $f:X\to Y$, return a record with fields <C>inflation</C>,
#! <C>deflation</C>, <C>triangle</C>, <C>toOriginal</C>, <C>fromOriginal</C>.
#! The conflation has arrows $(-a,f)^t:X\to I_X\oplus Y$ and
#! $(k,j):I_X\oplus Y\to C_f$. The last two fields identify its triangle
#! with $T$ in both directions. The middle summand $I_X$ vanishes stably.
#! Requires a comparison with the standard triangle, supplied or computable.
#! Return <K>fail</K> for a candidate that fails the well-definedness test.
#! @Arguments T
DeclareOperation( "ConflationFromExactTriangle", [ IsCategoryOfExactTrianglesObject ] );
