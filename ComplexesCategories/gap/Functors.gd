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

