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

#! @Section Total derived functors

#! @Description
#!  For an additive functor $F:A\to B$ between computable abelian categories,
#!  returns the total left derived functor $LF$ on bounded cochain inputs
#!  admitting the finite projective replacements computed by the existing
#!  resolution algorithm. The source must have enough projectives.
#!  Additivity is a precondition supplied by the caller; exactness is not
#!  required. The finite-resolution searches must terminate for all inputs,
#!  roof apices and intermediate objects processed by the roof operations.
#!  The finite flag does not decide whether a search terminates.
#!  On an object represented by $X$, the result is represented by $F(PX)$,
#!  where $PX\to X$ is the chosen bounded projective replacement.
#!  The construction uses <C>LocalizationFunctorByProjectiveObjects</C>,
#!  extends the inclusion of projective objects back to $K(A)$, and applies
#!  <C>ExtendFunctorToHomotopyCategoriesByCochains(F)</C> before roof descent.
#!  On a roof $(s,f)$ it applies this composite to both legs.
#!  Naturality of the augmentations and the two-out-of-three property show
#!  that $P(s)$ is a quasi-isomorphism between bounded projective complexes.
#!  Its cone is bounded, acyclic and projective, hence contractible; thus
#!  $P(s)$ is a homotopy equivalence. Additivity of $F$ preserves the
#!  homotopy equations, so $F(P(s))$ is again a homotopy equivalence and is
#!  a valid denominator. The comparison theorem gives functoriality modulo
#!  homotopy; common refinements then prove independence of roofs and the
#!  identity and composition laws. No inverse of $s$ in $K(A)$ is used.
#!  For $n\geq0$, the usual left derived values on objects are
#!  $L_nF(M)=H^{-n}(LF(S_0M))$. If $F$ is right exact, $L_0F\cong F$.
#!  The functor is cached.
#! @Arguments F
#! @Returns a CAP functor
DeclareAttribute( "LeftDerivedFunctorByCochains", IsCapFunctor );

#! @Description
#!  Returns the total right derived functor $RF$, represented on $X$ by
#!  $F(IX)$ for the chosen bounded injective replacement $X\to IX$.
#!  It requires an additive functor between computable abelian categories,
#!  enough injectives in the source, finite support bounds and termination
#!  of the existing finite injective-resolution searches on every input,
#!  roof apex and intermediate object processed. Exactness is not required.
#!  It uses <C>LocalizationFunctorByInjectiveObjects</C> and the degreewise
#!  extensions of the inclusion and of $F$, followed by the same roof descent.
#!  The dual comparison theorem makes $I(s)$ a quasi-isomorphism of bounded
#!  injective complexes for each denominator $s$. Its cone is contractible,
#!  so applying $F$ preserves its homotopy inverse. This proves that the
#!  image roof is valid and independent of representatives, as above.
#!  For $n\geq0$, $R^nF(M)=H^n(RF(S_0M))$; if $F$ is left exact,
#!  $R^0F\cong F$. The functor is cached.
#! @Arguments F
#! @Returns a CAP functor
DeclareAttribute( "RightDerivedFunctorByCochains", IsCapFunctor );

#! @Section Derived adjunctions

#! @Description
#!  Let $T:A\to B$ and $H:B\to A$ be additive adjoint functors between
#!  computable abelian categories, with ordinary unit
#!  $\eta_X:X\to H(T(X))$. The caller supplies this adjunction and its unit;
#!  the adjunction laws are preconditions. Degreewise extension of the
#!  ordinary unit and counit gives the adjunction $K(T)\dashv K(H)$, with
#!  the componentwise identity identifications of extended composites.
#!  Write $L=LT$ and $R=RH$. This operation returns the unit of $L\dashv R$,
#!  from the identity on $D(A)$ to <C>PreCompose(L,R)</C>.
#!  The hypotheses of both total derived functors apply: $A$ needs enough
#!  projectives, $B$ enough injectives, and the finite-resolution searches
#!  must terminate on all inputs, roof apices and intermediate objects used.
#!  In particular, $P(H(IY))$ and $I(T(PX))$ must be computable and bounded.
#!  No exactness of $T$ or $H$ beyond their adjunction is assumed.
#!  Write $q_X:PX\to X$ and $i_Y:Y\to IY$ for the chosen replacements.
#!  At $X$ the derived unit is the roof with denominator $q_X$ and numerator
#!  $\eta_{PX}\,H(i_{T(PX)}):PX\to H(I(T(PX)))$, in execution order.
#!  The implementation reuses the projective augmentation, injective
#!  coaugmentation and degreewise extension of the ordinary unit.
#!  To justify the derived adjunction, compute its morphisms using the
#!  homotopically projective representative $PX$ and homotopically injective
#!  representative $IY$. The natural bijections are
#!  $\mathrm{Hom}_{D(B)}(LT(X),Y)\cong\mathrm{Hom}_{K(B)}(T(PX),IY)$,
#!  $\mathrm{Hom}_{K(B)}(T(PX),IY)\cong\mathrm{Hom}_{K(A)}(PX,H(IY))$,
#!  and $\mathrm{Hom}_{K(A)}(PX,H(IY))\cong\mathrm{Hom}_{D(A)}(X,RH(Y))$.
#!  The middle bijection comes from the degreewise adjunction and respects
#!  homotopies. Under these bijections the identity of $LT(X)$ gives the
#!  stated unit. This proves naturality and, together with the corresponding
#!  counit, the two triangle identities. The result is cached.
#! @Arguments T, H, eta
#! @Returns a CAP natural transformation
DeclareOperationWithCache( "UnitOfDerivedAdjunctionByCochains",
    [ IsCapFunctor, IsCapFunctor, IsCapNaturalTransformation ] );

#! @Description
#!  For the same additive adjunction, with ordinary counit
#!  $\epsilon_Y:T(H(Y))\to Y$, returns the counit of $LT\dashv RH$, from
#!  <C>PreCompose(R,L)</C>
#!  to the identity on $D(B)$. The same adjunction and termination
#!  preconditions apply. At $Y$ its representative first applies
#!  $T(q_{H(IY)})$ and then $\epsilon_{IY}$, giving a map
#!  $T(P(H(IY)))\to IY$. It then composes with the inverse of $i_Y$ after
#!  localization in $D(B)$. Thus $i_Y$ is never inverted in $K(B)$.
#!  The formula is the transpose of the identity of $RH(Y)$ under the
#!  bijections above, which establishes naturality and the triangle identities.
#!  The implementation reuses the ordinary counit extended degreewise and
#!  the existing localization, inversion and composition operations.
#!  The result is cached.
#! @Arguments T, H, epsilon
#! @Returns a CAP natural transformation
DeclareOperationWithCache( "CounitOfDerivedAdjunctionByCochains",
    [ IsCapFunctor, IsCapFunctor, IsCapNaturalTransformation ] );
