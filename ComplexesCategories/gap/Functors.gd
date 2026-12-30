# SPDX-License-Identifier: GPL-2.0-or-later
# ComplexesCategories: Category of (co)chain complexes of an additive category
#
# Declarations
#

#! @Chapter Functors and natural transformations

#! @Section Functors

#! @Description
#!  For a complexes category $C$ over an additive category $A$ and an integer $i$,
#!  returns the stalk functor $S_i:A\to C$. The complex $S_i(X)$ has $X$ in degree $i$
#!  and zero objects in all other degrees, with zero differentials.
#!  The morphism $S_i(f)$ has component $f$ in degree $i$ and zero components elsewhere.
#!  This applies to both chains and cochains; in particular, $S_i$ preserves identities
#!  and composition. The result is cached for each pair $(C,i)$.
#! @Arguments C, i
#! @Returns a CAP functor
KeyDependentOperation( "StalkFunctor", IsComplexesCategory, IsInt, ReturnTrue );

#! @Description
#!  For a chain complexes category $C$ over an abelian category $A$ and an integer $i$,
#!  returns the functor $H_i:C\to A$. On objects it computes
#!  $H_i(X)=\ker(d_i)/\operatorname{im}(d_{i+1})$; on chain maps it computes the induced
#!  morphism on this quotient. It uses <Ref Oper="HomologyAt" Label="for IsChainComplex, IsInt"/> and
#!  <Ref Oper="HomologyFunctorialAt" Label="for IsChainMorphism, IsInt"/>, and requires the corresponding computable
#!  kernel, image and cokernel operations in $A$.
#!  The result is cached for each pair $(C,i)$.
#! @Arguments C, i
#! @Returns a CAP functor
KeyDependentOperation( "HomologyFunctor", IsComplexesCategoryByChains, IsInt, ReturnTrue );

#! @Description
#!  For a cochain complexes category $C$ over an abelian category $A$ and an integer $i$,
#!  returns the functor $H^i:C\to A$. On objects it computes
#!  $H^i(X)=\ker(d^i)/\operatorname{im}(d^{i-1})$; on cochain maps it computes the induced
#!  morphism on this quotient. It uses <Ref Oper="CohomologyAt" Label="for IsCochainComplex, IsInt"/> and
#!  <Ref Oper="CohomologyFunctorialAt" Label="for IsCochainMorphism, IsInt"/>, with the same computability requirements
#!  as <Ref Oper="HomologyFunctor" Label="for IsComplexesCategoryByChains, IsInt"/>. The result is cached for each pair $(C,i)$.
#!  For either convention, the degree-$i$ (co)homology of $S_i(X)$ is naturally
#!  isomorphic to $X$, while its (co)homology in every other degree is zero.
#!  Writing composition in execution order, the induced maps satisfy
#!  $H^i(fg)=H^i(f)H^i(g)$ for composable maps $f,g$, and similarly for $H_i$.
#! @Arguments C, i
#! @Returns a CAP functor
KeyDependentOperation( "CohomologyFunctor", IsComplexesCategoryByCochains, IsInt, ReturnTrue );

#! @Description
#!  For a chain complexes category $C$ over an additive category $A$, returns
#!  the degree-reversal equivalence $F:C\to\operatorname{ModelingCategory}(C)$,
#!  whose range is the cochain category used to model $C$.
#!  For a chain complex $X$ with differential $d_i:X_i\to X_{i-1}$, it is given by
#!  $F(X)^n=X_{-n}$ and $d_{F(X)}^n=d_{-n}$. A chain map $f$ is sent to the
#!  cochain map with components $F(f)^n=f_{-n}$. No additional sign is introduced.
#!  Lower and upper bounds $\ell,u$ become $-u,-\ell$, respectively.
#!  Writing composition in execution order, the chain relation
#!  $d_i d_{i-1}=0$ gives $d_{F(X)}^n d_{F(X)}^{n+1}=0$.
#!  The chain-map equations are preserved by the same reindexing, and
#!  $F(fg)=F(f)F(g)$ for composable maps $f,g$.
#!  The inverse is <C>EquivalenceToChainCategory(RangeOfFunctor(F))</C>,
#!  which reuses the existing CAP functor <C>ReinterpretationFunctor(C)</C>.
#!  Reflecting twice recovers every object, differential and morphism component,
#!  as well as both bounds. Thus the two composites have the canonical
#!  componentwise identity isomorphisms to the respective identity functors.
#!  Over an abelian category, this gives the natural identification
#!  $H^n(F(X))\cong H_{-n}(X)$, including the induced maps on (co)homology.
#!  The implementation uses CAP's <C>ModelingObject</C> and <C>ModelingMorphism</C>
#!  operations. The returned functor is cached as an attribute of $C$.
#! @Arguments C
#! @Returns a CAP functor
DeclareAttribute( "EquivalenceToCochainCategory", IsComplexesCategoryByChains );

#! @Description
#!  For a cochain complexes category $C$ over an additive category $A$, returns
#!  the degree-reversal equivalence $G:C\to\mathcal{C}_{\mathrm{chains}}(A)$.
#!  It is given by $G(Y)_i=Y^{-i}$ and $d_i^{G(Y)}=d_Y^{-i}$, and sends a cochain
#!  map $f$ to the chain map with components $G(f)_i=f^{-i}$.
#!  No additional sign is introduced, and bounds $\ell,u$ become $-u,-\ell$.
#!  The cochain relation $d_Y^n d_Y^{n+1}=0$, written in execution order,
#!  becomes the chain relation after replacing $n$ by $-i$.
#!  The implementation returns CAP's <C>ReinterpretationFunctor</C> for
#!  <C>ComplexesCategoryByChains(UnderlyingCategory(C))</C>, whose modeling
#!  category is $C$. Its inverse is
#!  <C>EquivalenceToCochainCategory(RangeOfFunctor(G))</C>.
#!  The two composites have the canonical componentwise identity isomorphisms
#!  to the identity functors. Over an abelian category, the natural identification
#!  $H_i(G(Y))\cong H^{-i}(Y)$ also preserves the induced maps on (co)homology.
#!  The returned functor is cached as an attribute of $C$.
#! @Arguments C
#! @Returns a CAP functor
DeclareAttribute( "EquivalenceToChainCategory", IsComplexesCategoryByCochains );

#! @Description
#! Returns the natural inclusion into the complexes category by cochains $A \to \mathcal{C}^b(A)$.
#! @Arguments A
#! @Returns a CAP functor
DeclareAttribute( "InclusionFunctorIntoComplexesCategoryByCochains", IsCapCategory );

#! @Description
#! Returns the natural inclusion into the complexes category by chains $A \to \mathcal{C}^b(A)$.
#! @Arguments A
#! @Returns a CAP functor
DeclareAttribute( "InclusionFunctorIntoComplexesCategoryByChains", IsCapCategory );

#! @Description
#! Returns the natural extension of the functor $F: A \to B$ to the complexes categories by cochains $\mathcal{C}^b(A) \to \mathcal{C}^b(B)$.
#! @Arguments F
#! @Returns a CAP functor
DeclareAttribute( "ExtendFunctorToComplexesCategoriesByCochains", IsCapFunctor );

#! @Description
#! Returns the natural extension of the functor $F: A \to B$ to the complexes categories by chains $\mathcal{C}^b(A) \to \mathcal{C}^b(B)$.
#! @Arguments F
#! @Returns a CAP functor
DeclareAttribute( "ExtendFunctorToComplexesCategoriesByChains", IsCapFunctor );

