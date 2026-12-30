# SPDX-License-Identifier: GPL-2.0-or-later
# HomotopyCategories: Homotopy categories of additive categories
#
# Declarations
#

#! @Chapter Functors and natural transformations
#! @Section Resolution comparisons

#! @Description
#!  Returns the natural augmentation $j_P P\Rightarrow S_0$ in $K^b(A)$,
#!  where $P$ is <C>ProjectiveResolutionFunctor(A)</C>, $j_P$ is induced by the
#!  inclusion of projective objects into $A$, and $S_0$ is the degree-zero stalk
#!  functor. Its components use <C>QuasiIsomorphismFromProjectiveResolution</C>
#!  with finite resolutions. In execution order, naturality says
#!  $(j_P P)(f)\,\epsilon_Y=\epsilon_X\,S_0(f)$ for $f:X\to Y$.
#!  The comparison construction makes this square commute modulo homotopy.
#!  The components are quasi-isomorphisms in the ambient category $K^b(A)$.
#!  The projective existence and termination hypotheses of the resolution
#!  functor apply. The natural transformation is cached.
#! @Arguments A
#! @Returns a CAP natural transformation
DeclareAttribute( "ProjectiveResolutionAugmentation", IsCapCategory );

#! @Description
#!  Returns the dual natural coaugmentation $S_0\Rightarrow j_I I$ in $K^b(A)$,
#!  using <C>InjectiveResolutionFunctor(A)</C>, the inclusion of injective objects,
#!  and <C>QuasiIsomorphismIntoInjectiveResolution</C> with finite resolutions.
#!  Its naturality square is $S_0(f)\,\eta_Y=\eta_X\,(j_I I)(f)$ in execution order.
#!  Its components are quasi-isomorphisms, under the injective existence and
#!  termination hypotheses. The natural transformation is cached.
#! @Arguments A
#! @Returns a CAP natural transformation
DeclareAttribute( "InjectiveResolutionCoaugmentation", IsCapCategory );

#! @Section Degreewise natural transformations

#! @Description
#!  For a natural transformation $\eta:F\Rightarrow G$ between additive
#!  functors, returns its degreewise extension $K(\eta):K(F)\Rightarrow K(G)$
#!  on chain homotopy categories. Its component at $X$ has degree-$n$
#!  component $\eta_{X_n}$. Naturality of $\eta$ with the differentials makes
#!  this a chain map, and with arbitrary chain maps proves its naturality.
#!  It is compatible with the canonical shift comparisons: in execution
#!  order, $K(\eta)_{\Sigma X}\,\chi^G_X
#!  =\chi^F_X\,\Sigma(K(\eta)_X)$.
#!  Each degree reduces this equation to $\eta_{X_{n-1}}=\eta_{X_{n-1}}$.
#!  The transformation is cached.
#! @Arguments eta
#! @Returns a CAP natural transformation
DeclareAttribute( "ExtendNaturalTransformationToHomotopyCategoriesByChains",
  IsCapNaturalTransformation );

#! @Description
#!  Returns the corresponding degreewise extension on cochain homotopy
#!  categories. For $\eta:F\Rightarrow G$ between additive functors, the
#!  degree-$n$ component at $X$ is $\eta_{X^n}$; the naturality and shift
#!  compatibility arguments above apply with $X^{n+1}$ in the shifted degree.
#!  The transformation is cached.
#! @Arguments eta
#! @Returns a CAP natural transformation
DeclareAttribute( "ExtendNaturalTransformationToHomotopyCategoriesByCochains",
  IsCapNaturalTransformation );

