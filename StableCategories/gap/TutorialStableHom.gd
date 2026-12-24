# SPDX-License-Identifier: GPL-2.0-or-later

#! @Chapter Computing stable Hom objects
#! @Section From a zero test to a Hom object
#! The quotient construction decides whether two morphisms agree. To
#! compute with a whole morphism space, one needs a presentation of the
#! subgroup killed by the quotient. A right approximation of the target
#! or a left approximation of the source supplies precisely this data.
#!
#! We follow Construction 4.20, Theorem 4.23 and Corollary 4.24 in
#! Section 4.3 of the thesis. A Hom structure on $\mathcal C$ consists
#! of a distinguished object $I$ in a category $\mathcal D$, a bifunctor
#! $H:\mathcal C^{\mathrm{op}}\times\mathcal C\to\mathcal D$ and natural
#! bijections
#! $$\nu_{X,Y}:\mathrm{Hom}_{\mathcal C}(X,Y)\longrightarrow
#! \mathrm{Hom}_{\mathcal D}(I,H(X,Y)).$$
#! Here $\mathcal D$ is abelian and the structure is additive.
#! The distinguished object $I$ must be projective and
#! $\mathrm{Hom}_{\mathcal D}(I,-)$ must be faithful. Thus $I$ is a
#! projective generator. The constructors check projectivity and the
#! availability of the required operations. Faithfulness is a hypothesis
#! on the input and is not tested by the package.
#!
#! For stable objects represented by $X,Y$, the relation map $r_{X,Y}$
#! has target $H(X,Y)$. The two systems give different formulas.
#! <List>
#! <Item>For a right approximation $p_Y:L_Y\to Y$, use
#! $r_{X,Y}=H(1_X,p_Y):H(X,L_Y)\to H(X,Y)$.</Item>
#! <Item>For a left approximation $i_X:X\to Q_X$, use
#! $r_{X,Y}=H(i_X,1_Y):H(Q_X,Y)\to H(X,Y)$.</Item>
#! </List>
#! The stable Hom object $\underline H(X,Y)$ is the cokernel of $r_{X,Y}$. Write $\pi_{X,Y}$
#! for its projection. Applying $\mathrm{Hom}_{\mathcal D}(I,-)$ to
#! this cokernel presentation preserves exactness by projectivity. Under
#! $\nu$ the image of the relation map consists precisely of morphisms
#! factoring through the distinguished class. The resulting quotient
#! therefore represents stable morphisms.
#!
#! @Section Functoriality of the quotient
#! Let $f:A\to X$ and $g:Y\to B$. For the lifting quotient choose
#! $u:L_Y\to L_B$ with $u p_B=p_Y g$. Applying $H$ gives the left
#! square. The right square defines the map on cokernels.
#!
#! <Alt Not="HTML noMathJax Text">
#! <Display><![CDATA[
#! \begin{array}{ccccc}
#! H(X,L_Y) & \stackrel{H(1,p_Y)}{\longrightarrow} & H(X,Y) & \stackrel{\pi_{X,Y}}{\longrightarrow} & \underline H(X,Y)\\
#! {\scriptstyle H(f,u)}\big\downarrow\phantom{{\scriptstyle H(f,u)}} && \phantom{{\scriptstyle H(f,g)}}\big\downarrow{\scriptstyle H(f,g)} && \phantom{{\scriptstyle \underline H([f],[g])}}\big\downarrow{\scriptstyle \underline H([f],[g])}\\
#! H(A,L_B) & \stackrel{H(1,p_B)}{\longrightarrow} & H(A,B) & \stackrel{\pi_{A,B}}{\longrightarrow} & \underline H(A,B)
#! \end{array}
#! ]]></Display>
#! </Alt>
#! <Alt Only="HTML noMathJax Text">The lifting relation maps H(1,p_Y) and H(1,p_B) are connected by H(f,u) and H(f,g). The projections induce the stable map.</Alt>
#! In the colifting quotient instead choose $v:Q_A\to Q_X$ with
#! $i_A v=f i_X$. The first argument of $H$ is contravariant, so the
#! left vertical arrow goes from $H(Q_X,Y)$ to $H(Q_A,B)$.
#!
#! <Alt Not="HTML noMathJax Text">
#! <Display><![CDATA[
#! \begin{array}{ccccc}
#! H(Q_X,Y) & \stackrel{H(i_X,1)}{\longrightarrow} & H(X,Y) & \stackrel{\pi_{X,Y}}{\longrightarrow} & \underline H(X,Y)\\
#! {\scriptstyle H(v,g)}\big\downarrow\phantom{{\scriptstyle H(v,g)}} && \phantom{{\scriptstyle H(f,g)}}\big\downarrow{\scriptstyle H(f,g)} && \phantom{{\scriptstyle \underline H([f],[g])}}\big\downarrow{\scriptstyle \underline H([f],[g])}\\
#! H(Q_A,B) & \stackrel{H(i_A,1)}{\longrightarrow} & H(A,B) & \stackrel{\pi_{A,B}}{\longrightarrow} & \underline H(A,B)
#! \end{array}
#! ]]></Display>
#! </Alt>
#! <Alt Only="HTML noMathJax Text">For colifting use H(v,g) on the relations. The middle arrow and the induced map on the quotient have the same form as before.</Alt>
#! The right vertical map is independent of the completion since the
#! top projection is epic.
#! Composing on either side preserves the factorization ideal. Changing
#! $f$ or $g$ by a map in the ideal therefore leaves the induced action
#! on maps from $I$ unchanged. Faithfulness gives equality in $\mathcal D$.
#!
#! @Section Interpreting a stable morphism
#! For a stable map <C>f</C>, CAP interprets its representative via
#! $\nu$ and postcomposes with $\pi$. Conversely it lifts a map from
#! $I$ through $\pi$ using <C>ProjectiveLift</C> or <C>Lift</C>, then
#! applies the inverse ambient interpretation and takes the stable class.
#! Two lifts differ by an element of the image of the relation map.
#! In <F>examples/StableHom.g</F> we use the simple module
#! $M$ over the dual numbers and its projective cover $P$.
#! @InsertChunk StableHomModules
#! Let $f$ be the stable class of the projector onto $M$ in $M\oplus P$.
#! Compare the dimensions before and after passing to the quotient.
#! @InsertChunk StableHomProjector
#! Check that the quotient projection kills the relation and that
#! interpreting the class in both directions recovers <C>f</C>.
#! @InsertChunk InterpretStableProjector
#! These operations are installed automatically for lifting, colifting and
#! Frobenius quotients when the required computations are available.
#! A bare ideal membership predicate does not provide the relation map.
#!
#! The identity and the projector onto $M$ have distinct representatives
#! but the same image under $\pi$. The separate script
#! <F>tst/StableHom.tst</F> verifies the functoriality square
#! using the inclusion and projection of $M$ in all three quotients.
