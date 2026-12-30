# SPDX-License-Identifier: GPL-2.0-or-later
# HomotopyCategories: Homotopy categories of additive categories
#
# Declarations
#

#! @Chapter Functors and natural transformations
#! @Section Basic functors

#! @Description
#!  For a homotopy category $K(A)$ and an integer $i$, returns the fully faithful
#!  stalk functor $S_i:A\to K(A)$. It places an object or morphism in degree $i$
#!  and uses zero components elsewhere. Between stalks in the same degree,
#!  a homotopy changes no component, so their morphisms recover those of $A$.
#!  The functor is cached for each pair $(K,i)$.
#! @Arguments K, i
#! @Returns a CAP functor
KeyDependentOperation( "StalkFunctor", IsHomotopyCategory, IsInt, ReturnTrue );

#! @Description
#!  Returns degree-$i$ homology as a functor $K(A)\to A$ for chains over an
#!  abelian category with computable homology. It uses the existing
#!  <C>HomologyAt</C> and <C>HomologyFunctorialAt</C> operations on representatives.
#!  Homotopic maps induce the same map on homology. The functor is cached.
#! @Arguments K, i
#! @Returns a CAP functor
KeyDependentOperation( "HomologyFunctor", IsHomotopyCategoryByChains, IsInt, ReturnTrue );

#! @Description
#!  Returns degree-$i$ cohomology as a functor $K(A)\to A$ for cochains over an
#!  abelian category with computable cohomology. It uses <C>CohomologyAt</C> and
#!  <C>CohomologyFunctorialAt</C>. In execution order, a homotopy satisfies
#!  $f^j-g^j=d_X^j h^{j+1}+h^j d_Y^{j-1}$. On cocycles the first term vanishes
#!  and the second is a coboundary, proving independence of the representative.
#!  The same argument applies to chains. The functor is cached for each $(K,i)$.
#! @Arguments K, i
#! @Returns a CAP functor
KeyDependentOperation( "CohomologyFunctor", IsHomotopyCategoryByCochains, IsInt, ReturnTrue );

#! @Description
#!  Restricts $S_i$ to the full subcategory of $K(A)$ whose specified support
#!  intervals are contained in $\{i\}$. This is an equivalence with $A$:
#!  evaluation in degree $i$ is its inverse, with componentwise identity
#!  isomorphisms for the two composites. This subcategory uses actual stalk
#!  representatives. Empty support intervals are included. The functor is cached.
#! @Arguments K, i
#! @Returns a CAP functor
KeyDependentOperation( "StalkEquivalence", IsHomotopyCategory, IsInt, ReturnTrue );

#! @Description
#!  Returns the inverse of <C>StalkEquivalence(K,i)</C>, evaluating objects and
#!  representative morphisms in degree $i$. Homotopies between these stalks
#!  have zero effect, so evaluation is well defined. The functor is cached.
#! @Arguments K, i
#! @Returns a CAP functor
KeyDependentOperation( "InverseStalkEquivalence", IsHomotopyCategory, IsInt, ReturnTrue );

#! @Description
#!  Reverses degrees from a homotopy category by chains to its cochain model:
#!  $F(X)^n=X_{-n}$, $d_{F(X)}^n=d_{X,-n}$ and $F(f)^n=f_{-n}$, without an
#!  additional sign. Reflection also carries chain homotopies to cochain
#!  homotopies, hence descends to their classes. The inverse is
#!  <C>EquivalenceToChainCategory(RangeOfFunctor(F))</C>. Both composites have
#!  the canonical componentwise identity isomorphisms. The functor is cached.
#! @Arguments K
#! @Returns a CAP functor
DeclareAttribute( "EquivalenceToCochainCategory", IsHomotopyCategoryByChains );

#! @Description
#!  Reverses degrees from a homotopy category by cochains to chains, using
#!  <C>ReinterpretationFunctor(HomotopyCategoryByChains(DefiningCategory(K)))</C>.
#!  It sends $Y^n$ to degree $-n$, without an additional differential sign.
#!  Its inverse is <C>EquivalenceToCochainCategory(RangeOfFunctor(G))</C>,
#!  where $G$ denotes this functor. The returned functor is cached.
#! @Arguments K
#! @Returns a CAP functor
DeclareAttribute( "EquivalenceToChainCategory", IsHomotopyCategoryByCochains );


DeclareAttribute( "ExtendFunctorToHomotopyCategoriesByCochains", IsCapFunctor );
DeclareAttribute( "ExtendFunctorToHomotopyCategoriesByChains", IsCapFunctor );

#! @Section Resolution functors

#! @Description
#!  For a homotopy category $K(A)$ over a computable abelian category with
#!  enough projectives, computes projective replacements and comparison maps
#!  using <C>ProjectiveResolution</C> and <C>MorphismBetweenProjectiveResolutions</C>.
#!  The range is the homotopy category of the full subcategory of projective
#!  objects, with the same chain or cochain convention as $K(A)$.
#!  Inputs must have finite support bounds, and the existing resolution
#!  procedure with its finite flag set to <C>true</C> must terminate on them.
#!  The flag searches for a finite bound; it does not decide termination.
#!  For cochains the replacements are bounded above complexes of projectives,
#!  hence homotopically projective. The comparison theorem gives existence and
#!  uniqueness up to homotopy of lifts along the augmentation quasi-isomorphisms.
#!  Therefore the identity and composition laws hold in the homotopy category,
#!  and homotopic input maps give the same output class. Chains use degree reversal.
#!  The returned functor is cached.
#! @Arguments K
#! @Returns a CAP functor
DeclareAttribute( "LocalizationFunctorByProjectiveObjects", IsHomotopyCategory );

#! @Description
#!  Dually computes injective replacements using <C>InjectiveResolution</C> and
#!  <C>MorphismBetweenInjectiveResolutions</C>, preserving the chain or cochain
#!  convention. It requires a computable abelian category with enough injectives,
#!  finite input bounds and termination of the finite resolution procedure.
#!  Bounded below cochain complexes of injectives are homotopically injective;
#!  the dual comparison theorem makes the chosen comparison maps functorial
#!  on homotopy classes. The returned functor is cached.
#! @Arguments K
#! @Returns a CAP functor
DeclareAttribute( "LocalizationFunctorByInjectiveObjects", IsHomotopyCategory );

#! @Description
#!  Returns $P:A\to K^b(\mathrm{Proj} A)$ by composing the degree-zero stalk
#!  functor with <C>LocalizationFunctorByProjectiveObjects</C> for cochains.
#!  It requires the projective existence and termination hypotheses above
#!  for the objects being processed. Comparison maps are chosen by the existing
#!  algorithm, with functoriality understood modulo homotopy. The functor is cached.
#! @Arguments A
#! @Returns a CAP functor
DeclareAttribute( "ProjectiveResolutionFunctor", IsCapCategory );

#! @Description
#!  Returns $I:A\to K^b(\mathrm{Inj} A)$ by resolving degree-zero stalks by
#!  injectives, in the cochain convention. It requires the dual existence and
#!  termination hypotheses. The functor is cached.
#! @Arguments A
#! @Returns a CAP functor
DeclareAttribute( "InjectiveResolutionFunctor", IsCapCategory );
