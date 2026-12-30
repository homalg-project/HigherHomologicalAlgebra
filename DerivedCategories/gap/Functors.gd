# SPDX-License-Identifier: GPL-2.0-or-later
# DerivedCategories: Derived categories of Abelian categories
#
# Declarations
#

#! @Chapter Functors and natural transformations
#! @Section Localization and descent

#! @Description
#!  For the cochain homotopy category $K(A)$ of an abelian category $A$,
#!  returns the localization $Q:K(A)\to D(A)$ at quasi-isomorphisms.
#!  An object keeps its representative, and a map $f:X\to Y$ is represented
#!  by the roof $(1_X,f)$. Roofs $(s,f)$ have the form
#!  $X\leftarrow Z\to Y$, with $s:Z\to X$ a quasi-isomorphism and
#!  $f:Z\to Y$. Their composition is written in execution order as
#!  $Q(s)^{-1}Q(f)$. The functor is cached.
#! @Arguments K
#! @Returns a CAP functor
DeclareAttribute( "LocalizationFunctor", IsHomotopyCategory );

#! @Description
#!  For a functor $G:K(A)\to C$ from a cochain homotopy category that sends
#!  every quasi-isomorphism to an isomorphism, returns its descent
#!  $\overline{G}:D(A)\to C$. This preservation property is a precondition
#!  supplied by the caller. On a roof $(s,f)$ the value is
#!  $G(s)^{-1}G(f)$, in execution order; it uses the existing CAP operations
#!  <C>InverseForMorphisms</C> and <C>PreCompose</C> in $C$.
#!  A common refinement of roofs gives the same value because its
#!  denominator is sent to an isomorphism. The universal property of
#!  localization therefore makes this a well-defined functor on derived
#!  morphisms. The functor is cached.
#! @Arguments G
#! @Returns a CAP functor
DeclareAttribute( "UniversalFunctorFromDerivedCategory", IsCapFunctor );

#! @Section Stalks and cohomology

#! @Description
#!  For a derived category $D$ by cochains over an abelian category $A$,
#!  returns the stalk embedding $S_i:A\to D$ in degree $i$. It composes
#!  <C>StalkFunctor(UnderlyingCategory(D),i)</C> with the existing localization.
#!  Thus objects and maps are placed in degree $i$ and maps use identity
#!  denominators. In particular, $H^iS_i$ is naturally isomorphic to the
#!  identity on $A$, and $H^jS_i$ is zero for $j\ne i$.
#!  The functor is cached for each pair $(D,i)$.
#! @Arguments D, i
#! @Returns a CAP functor
KeyDependentOperation( "StalkFunctor", IsDerivedCategoryByCochains, IsInt, ReturnTrue );

#! @Description
#!  Returns degree-$i$ cohomology $H^i:D\to A$ by descending the existing
#!  cohomology functor on <C>UnderlyingCategory(D)</C> through
#!  <C>UniversalFunctorFromDerivedCategory</C>. On a roof $(s,f)$ it computes
#!  $H^i(s)^{-1}H^i(f)$, in execution order. This is defined because
#!  quasi-isomorphisms induce isomorphisms on cohomology. The construction
#!  needs computable cohomology and inverses of these induced isomorphisms
#!  in $A$. It is independent of the chosen roof by localization.
#!  The functor is cached for each pair $(D,i)$.
#! @Arguments D, i
#! @Returns a CAP functor
KeyDependentOperation( "CohomologyFunctor", IsDerivedCategoryByCochains, IsInt, ReturnTrue );

#! @Section Exact functors

#! @Description
#!  For an exact additive functor $F:A\to B$ between abelian categories,
#!  returns its degreewise descent $D(F):D(A)\to D(B)$ for cochains.
#!  Additivity and exactness are preconditions supplied by the caller.
#!  The construction uses <C>ExtendFunctorToHomotopyCategoriesByCochains</C>
#!  on representatives and applies it to both legs of a roof $(s,f)$.
#!  Exactness gives the canonical identifications
#!  $H^i(F(X))\cong F(H^i(X))$, natural in $X$. Hence $F$ preserves acyclic
#!  complexes and quasi-isomorphisms, so the image of $s$ is again a valid
#!  denominator. Common refinements remain common refinements after
#!  applying $F$; this proves independence of representatives and the
#!  identity and composition laws on derived morphisms.
#!  Descent itself computes no resolutions or inverses of denominators.
#!  Any additional computability or termination hypotheses of the existing
#!  operations for comparing or composing roofs still apply.
#!  The functor is cached.
#! @Arguments F
#! @Returns a CAP functor
DeclareAttribute( "ExtendExactFunctorToDerivedCategoriesByCochains", IsCapFunctor );
