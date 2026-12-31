# SPDX-License-Identifier: GPL-2.0-or-later
# Bicomplexes: Bicomplexes for Abelian categories
#
# Declarations
#



#! @Chapter Constructors
#! @Section Total complexes

#! @Description
#!  For a bicomplex $B$ with anticommuting horizontal and vertical
#!  differentials, returns the direct-sum total complex:
#!  $\operatorname{Tot}(B)^n=\bigoplus_{p+q=n}B^{p,q}$, with differential
#!  $d_h+d_v$. The two pure squares vanish and the mixed terms cancel.
#!  No further sign is inserted by this operation. The chain version
#!  uses the same diagonals and has differential lowering total degree.
#!  The specified bounds must make each diagonal finite: both lower
#!  bounds, both upper bounds, or both bounds on one axis must be finite.
#!  These are preconditions for enumerating the direct sums; the
#!  operation does not construct infinite sums or discover support bounds.
#! @Arguments B
#! @Returns a complex
DeclareAttribute( "TotalComplex", IsChainOrCochainBicomplex );

#! @Description
#!  For a bicomplex morphism $f:B\to C$ and its given total complexes,
#!  returns the map with component $f^{p,q}$ between matching summands
#!  and zero between different bidegrees. The bicomplex map equations
#!  imply the total chain map equation. The finite-diagonal assumptions
#!  of <C>TotalComplex</C> apply. The inputs <A>S</A> and <A>T</A> must
#!  be the total complexes of the source and range of <A>f</A>.
#! @Arguments S, f, T
#! @Returns a morphism of complexes
DeclareOperation( "TotalComplexFunctorial", [ IsChainOrCochainComplex, IsChainOrCochainBicomplexMorphism, IsChainOrCochainComplex ] );

#! @Section Biadditive functors

#! @Description
#!  Let $F:A\times B\to D$ be a covariant functor additive in each
#!  variable, with additive source factors and additive range.
#!  Its source must be a CAP product category with two factors.
#!  Returns the totalized extension $C(A)\times C(B)\to C(D)$ on
#!  input pairs satisfying the finite-diagonal condition below.
#!  It applies $F$ to two cochain complexes and totalizes the bicomplex.
#!  Objects and morphisms of its source are CAP product-category cells.
#!  The degree-$n$ object is $\bigoplus_{p+q=n}F(X^p,Y^q)$.
#!  The horizontal differential at $(p,q)$ is $F(d_X^p,1)$, and the
#!  vertical differential is $(-1)^pF(1,d_Y^q)$. In execution order the
#!  two mixed composites are
#!  $F(d_X^p,1)(-1)^{p+1}F(1,d_Y^q)$ and
#!  $(-1)^pF(1,d_Y^q)F(d_X^p,1)$; they cancel by functoriality.
#!  Partial additivity implies that the two pure squares vanish.
#!  Signs use additive inverses and require no scalar multiplication.
#!  On maps $(f,g)$, the diagonal component at $(p,q)$ is $F(f^p,g^q)$.
#!  Naturality with the two differentials proves the chain map equation,
#!  and functoriality of $F$ proves preservation of identities and
#!  composition. On stalks in degrees $p,q$ this recovers $F$ in degree
#!  $p+q$, under the canonical direct-sum and zero-object identifications.
#!  Biadditivity and support bounds are supplied by the caller.
#!  Each input pair must satisfy the finite-diagonal assumptions of
#!  <C>TotalComplex</C>. The result is cached.
#! @Arguments F
#! @Returns a CAP functor
DeclareAttribute( "ExtendBiadditiveFunctorToComplexesByCochains", IsCapFunctor );

#! @Description
#!  Returns the analogous totalized functor on chain complexes.
#!  Its degree-$n$ object is $\bigoplus_{p+q=n}F(X_p,Y_q)$, with
#!  differential $F(d_X^p,1)+(-1)^pF(1,d_Y^q)$ lowering total degree.
#!  In the first mixed composite the column index is now $p-1$;
#!  $(-1)^{p-1}=-(-1)^p$ gives the same cancellation as for cochains.
#!  The same biadditivity and finite-diagonal hypotheses apply.
#!  The result is cached.
#! @Arguments F
#! @Returns a CAP functor
DeclareAttribute( "ExtendBiadditiveFunctorToComplexesByChains", IsCapFunctor );
