# SPDX-License-Identifier: GPL-2.0-or-later

#! @Chapter The triangulated structure
#! @Section Suspension and its quasi-inverse
#! We follow the proof of Theorem 5.29 in Section 5.3 of Kamal Saleh,
#! <Emph>Constructive Category Theory and Tilting Equivalences via Strong
#! Exceptional Sequences</Emph> (Siegen, 2022). We write $gf$ for
#! <C>PreCompose( g, f )</C>. Brackets denote stable classes. We omit
#! them in diagrams of triangles, where all squares commute in the stable
#! category. Equations used to construct representatives in the ambient
#! Frobenius category are stated separately.
#!
#! @Subsection Constructing both shifts
#! Let $\mathcal C$ be Frobenius. Write $k_X:\Omega X\to P_X$ for
#! the kernel of $p_X:P_X\to X$ and $\pi_X:I_X\to\Sigma X$ for the
#! cokernel of $i_X:X\to I_X$. The first three and the last three
#! objects of each row form conflations. The two middle squares are the
#! lifting and colifting squares of Chapter 1.
#!
#! <Alt Not="HTML noMathJax Text">
#! <Display><![CDATA[
#! \begin{array}{ccccccccc}
#! \Omega X & \stackrel{k_X}{\longrightarrow} & P_X & \stackrel{p_X}{\longrightarrow} & X & \stackrel{i_X}{\longrightarrow} & I_X & \stackrel{\pi_X}{\longrightarrow} & \Sigma X\\
#! {\scriptstyle \Omega f}\big\downarrow\phantom{{\scriptstyle \Omega f}} && \phantom{{\scriptstyle G}}\big\downarrow{\scriptstyle G} && \phantom{{\scriptstyle f}}\big\downarrow{\scriptstyle f} && \phantom{{\scriptstyle F}}\big\downarrow{\scriptstyle F} && \phantom{{\scriptstyle \Sigma f}}\big\downarrow{\scriptstyle \Sigma f}\\
#! \Omega Y & \stackrel{k_Y}{\longrightarrow} & P_Y & \stackrel{p_Y}{\longrightarrow} & Y & \stackrel{i_Y}{\longrightarrow} & I_Y & \stackrel{\pi_Y}{\longrightarrow} & \Sigma Y
#! \end{array}
#! ]]></Display>
#! </Alt>
#! <Alt Only="HTML noMathJax Text">The central arrow f induces a lift G on projectives and an extension F on injectives. The outer arrows are induced on kernels and cokernels.</Alt>
#! Start with $f:X\to Y$. Projectivity gives $G$ with $G p_Y=p_X f$.
#! Since $k_X G p_Y=0$, the map $k_X G$ factors through $k_Y$, giving
#! $\Omega f$. Injectivity gives $F$ with $i_X F=f i_Y$. Since
#! $i_X F\pi_Y=0$, descending $F\pi_Y$ along $\pi_X$ gives $\Sigma f$.
#! Two choices of $F$ differ by a map through $\pi_X$. The induced maps
#! therefore differ by a map through $I_Y$ and give the same stable class.
#! If $f=i_X h$, we may take $F=h i_Y$, giving zero on cokernels.
#! The dual argument applies to $G$. Composing two such diagrams
#! computes the shifts of a composite. Thus both shifts are functors on
#! the stable category.
#!
#! @Subsection A running example over the truncated polynomial ring
#! @SubsectionLabel StableTriangleSetup
#! The session in <F>examples/Triangles.g</F> starts here. Work in the category
#! <C>C</C> of finite-dimensional modules over $R=\mathbf Q[x]/(x^3)$
#! with its usual exact structure. The coefficient of $x^2$ in a product
#! gives a nondegenerate pairing on $R$, so $R$ is self-injective.
#! Write <C>S</C> for the stable category and <C>M</C> for $R/(x)$.
#! @InsertChunk TriangleCategory
#! In <C>S</C>, write <C>Ms</C> for $[M]$ and <C>OmegaM</C> for $\Omega[M]$. The underlying module of
#! $\Omega[M]$ is the ideal $(x)$. Choose the first basis element of the stable
#! Hom space from $[M]$ to $\Omega[M]$. Its representative <C>inc</C> embeds
#! $M$ in $(x)$ as the socle. Compute its suspension first in <C>C</C>
#! and compare the resulting class with the shift in <C>S</C>.
#! @InsertChunk ShiftOfInclusion
#! Here <C>t</C> represents the extension $F$ and <C>s</C> represents
#! the shift of <C>inc</C>.
#!
#! @Subsection The shift adjunction
#! For $x:\Omega R\to A$, extend $x i_A$ along $k_R$ to $H$. Descend
#! $H\pi_A$ along $p_R$ to obtain $y$. In the opposite direction,
#! given $y$, lift $p_R y$ along $\pi_A$ and restrict the lift to the
#! kernel. The same diagram encodes both constructions.
#!
#! <Alt Not="HTML noMathJax Text">
#! <Display><![CDATA[
#! \begin{array}{ccccc}
#! \Omega R & \stackrel{k_R}{\longrightarrow} & P_R & \stackrel{p_R}{\longrightarrow} & R\\
#! {\scriptstyle x}\big\downarrow\phantom{{\scriptstyle x}} && \phantom{{\scriptstyle H}}\big\downarrow{\scriptstyle H} && \phantom{{\scriptstyle y}}\big\downarrow{\scriptstyle y}\\
#! A & \stackrel{i_A}{\longrightarrow} & I_A & \stackrel{\pi_A}{\longrightarrow} & \Sigma A
#! \end{array}
#! ]]></Display>
#! </Alt>
#! <Alt Only="HTML noMathJax Text">The middle arrow H satisfies k_R H = x i_A and H pi_A = p_R y. Compute either outer map from the other.</Alt>
#! Two extensions of $x i_A$ differ by a map through $p_R$, so the
#! resulting $y$ differ by a map through $I_A$. If $x$ factors through
#! an injective, extend that factorization across $k_R$ to obtain $y=0$.
#! The dual argument works for lifts. Using the same $H$ in both
#! directions proves that the two assignments are inverse on classes.
#! Pasting with the preceding diagram gives naturality. We obtain
#! $$\underline{\mathrm{Hom}}(\Omega R,A)\cong
#! \underline{\mathrm{Hom}}(R,\Sigma A).$$
#! For $x=1_{\Omega R}$ this gives the unit $\eta_R$. For
#! $y=1_{\Sigma A}$ it gives the counit $\varepsilon_A$.
#!
#! <Alt Not="HTML noMathJax Text">
#! <Display><![CDATA[
#! \begin{array}{ccccc}
#! \Omega R & \stackrel{k_R}{\longrightarrow} & P_R & \stackrel{p_R}{\longrightarrow} & R\\
#! {\scriptstyle 1}\big\downarrow\phantom{{\scriptstyle 1}} && \phantom{{\scriptstyle H}}\big\downarrow{\scriptstyle H} && \phantom{{\scriptstyle \eta_R}}\big\downarrow{\scriptstyle \eta_R}\\
#! \Omega R & \stackrel{i_{\Omega R}}{\longrightarrow} & I_{\Omega R} & \stackrel{\pi_{\Omega R}}{\longrightarrow} & \Sigma\Omega R
#! \end{array}\qquad \begin{array}{ccccc}
#! \Omega\Sigma A & \stackrel{k_{\Sigma A}}{\longrightarrow} & P_{\Sigma A} & \stackrel{p_{\Sigma A}}{\longrightarrow} & \Sigma A\\
#! {\scriptstyle \varepsilon_A}\big\downarrow\phantom{{\scriptstyle \varepsilon_A}} && \phantom{{\scriptstyle H^\prime}}\big\downarrow{\scriptstyle H^\prime} && \phantom{{\scriptstyle 1}}\big\downarrow{\scriptstyle 1}\\
#! A & \stackrel{i_A}{\longrightarrow} & I_A & \stackrel{\pi_A}{\longrightarrow} & \Sigma A
#! \end{array}
#! ]]></Display>
#! </Alt>
#! <Alt Only="HTML noMathJax Text">Left, the common kernel gives the unit from R to Sigma Omega R. Right, the common cokernel gives the counit from Omega Sigma A to A.</Alt>
#! Both comparisons are invertible stably. For the unit, extend
#! $k_R$ across $i_{\Omega R}$ to compare the rows in reverse. Each
#! round trip on the middle term differs from the identity by a map
#! vanishing on the common kernel, so the induced difference on the
#! cokernel factors through the middle term. The dual proof applies to
#! the counit. Hence $\Omega$ and $\Sigma$ are quasi-inverse.
#!
#! @Section Standard cones and exact triangles (TR1)
#! A triangle is a diagram $X\to Y\to Z\to\Sigma X$ in the stable
#! category. A morphism of triangles consists of three vertical arrows
#! making the squares commute, with the suspension of the first arrow
#! as the fourth. We now specify the triangles called <Emph>exact</Emph>.
#! To construct the standard triangle, push out $i_X$ along $f$.
#! The left square below is the pushout in the ambient category.
#! The right square determines $q_f$ together with $j_f q_f=0$.
#! <Alt Not="HTML noMathJax Text">
#! <Display><![CDATA[
#! \begin{array}{ccccc}
#! X & \stackrel{i_X}{\longrightarrow} & I_X & \stackrel{\pi_X}{\longrightarrow} & \Sigma X\\
#! {\scriptstyle f}\big\downarrow\phantom{{\scriptstyle f}} && \phantom{{\scriptstyle m_f}}\big\downarrow{\scriptstyle m_f} && \phantom{{\scriptstyle 1}}\big\downarrow{\scriptstyle 1}\\
#! Y & \stackrel{j_f}{\longrightarrow} & C(f) & \stackrel{q_f}{\longrightarrow} & \Sigma X
#! \end{array}
#! ]]></Display>
#! </Alt>
#! <Alt Only="HTML noMathJax Text">The top row is the chosen injective conflation of X. The pushout row is Y → C(f) → ΣX, with vertical maps f, m_f and the identity.</Alt>
#! Thus $i_X m_f=f j_f$ and $m_f q_f=\pi_X$. Passing to the quotient
#! gives the standard triangle
#! $$X\stackrel{f}{\longrightarrow}Y\stackrel{j_f}{\longrightarrow}
#! C(f)\stackrel{q_f}{\longrightarrow}\Sigma X.$$
#! In particular $[f j_f]=0$ because the composite factors through $I_X$.
#! The GAP operations <C>StandardConeObject</C>,
#! <C>MorphismIntoStandardConeObject</C> and
#! <C>MorphismFromStandardConeObject</C> return $C(f)$, $j_f$ and $q_f$
#! in the stable category.
#! We declare a triangle exact if it is isomorphic to such a standard
#! triangle. Thus every morphism starts an exact triangle. For $f=1_X$
#! the pushout is $I_X$, which becomes zero. This yields the identity
#! triangle $X\to X\to 0\to\Sigma X$.
#!
#! @Subsection Changing the injective approximation
#! For two choices $i_X$ and $i'_X$, extend $i'_X$ across $i_X$ to
#! $U$. It induces $V$ on the pushouts and $W$ on the cokernels.
#!
#! <Alt Not="HTML noMathJax Text">
#! <Display><![CDATA[
#! \begin{array}{ccccc}
#! I_X & \stackrel{m_f}{\longrightarrow} & C(f) & \stackrel{q_f}{\longrightarrow} & \Sigma X\\
#! {\scriptstyle U}\big\downarrow\phantom{{\scriptstyle U}} && \phantom{{\scriptstyle V}}\big\downarrow{\scriptstyle V} && \phantom{{\scriptstyle W}}\big\downarrow{\scriptstyle W}\\
#! I'_X & \stackrel{m'_f}{\longrightarrow} & C'(f) & \stackrel{q'_f}{\longrightarrow} & \Sigma' X
#! \end{array}
#! ]]></Display>
#! </Alt>
#! <Alt Only="HTML noMathJax Text">The comparison V maps j_f to the second inclusion and m_f to the new first inclusion after U. The comparison W is induced on cokernels.</Alt>
#! Here $j_f V=j'_f$ and $m_f V=U m'_f$, so $V q'_f=q_f W$.
#! Extend in reverse to get the inverse comparison stably. Indeed, if
#! the composite on $I_X$ is $1+\pi_X b$, the composite on $C(f)$
#! is $1+q_f b m_f$ by checking both pushout maps. Its difference
#! from the identity factors through $I_X$. This is the pushout
#! comparison of Schanuel's lemma (Lemma 5.26).
#!
#! @Section Conflations and exact triangles
#! @Subsection What the connecting morphism measures
#! Let $X\stackrel{i}{\longrightarrow}Y\stackrel{p}{\longrightarrow}Z$
#! be a conflation in the Frobenius category $(\mathcal C,\mathcal E)$.
#! Passing to the stable category can destroy the kernel and cokernel
#! properties. For instance, the chosen conflation
#! $X\to I_X\to\Sigma X$ becomes $X\to 0\to\Sigma X$.
#! Both arrows vanish, even when the extension does not split.
#! How can we still detect the extension?
#!
#! Consider a map $s:W\to Z$. It lifts through $p$ exactly when the
#! pullback of the conflation along $s$ splits. We want a single map
#! $d:Z\to\Sigma X$ that tests this for every $W$ by composition.
#! For $s=1_Z$ this will say that the conflation splits exactly when
#! $[d]=0$.
#!
#! First compute the map on cokernels. Injectivity gives $u:Y\to I_X$
#! with $iu=i_X$. Since $u\pi_X$ kills $i$, it descends uniquely
#! along $p$ to a map $\delta$. Both squares commute in $\mathcal C$.
#! <Alt Not="HTML noMathJax Text">
#! <Display><![CDATA[
#! \begin{array}{ccccc}
#! X & \stackrel{i}{\longrightarrow} & Y & \stackrel{p}{\longrightarrow} & Z\\
#! {\scriptstyle 1}\big\downarrow\phantom{{\scriptstyle 1}} && \phantom{{\scriptstyle u}}\big\downarrow{\scriptstyle u} && \phantom{{\scriptstyle \delta}}\big\downarrow{\scriptstyle \delta}\\
#! X & \stackrel{i_X}{\longrightarrow} & I_X & \stackrel{\pi_X}{\longrightarrow} & \Sigma X
#! \end{array}
#! ]]></Display>
#! </Alt>
#! <Alt Only="HTML noMathJax Text">The vertical maps are the identity, u and delta. The equations are i u = i_X and p delta = u pi_X.</Alt>
#! The right square is a pullback. Indeed, pulling back the lower
#! conflation along $\delta$ gives a comparison from the upper conflation
#! which is the identity on both ends, hence an isomorphism by the short
#! five lemma. Thus $s$ lifts through $p$ exactly when $s\delta$ lifts
#! through $\pi_X$. This is equivalent to $[s\delta]=0$. One direction
#! uses the factorization through $I_X$. In the other direction, a
#! factorization through any projective-injective lifts along $\pi_X$
#! by projectivity.
#!
#! Write $\mathrm{Ext}^1_{\mathcal E}(Z,X)$ for the group of
#! extension classes, identifying conflations by isomorphisms fixing
#! $X$ and $Z$. The assignment to $[\delta]$ gives the isomorphism
#! $$\mathrm{Ext}^1_{\mathcal E}(Z,X)\cong
#! \underline{\mathrm{Hom}}_{\mathcal C}(Z,\Sigma X)$$
#! whose inverse pulls back the chosen injective conflation.
#! If $u'-u=pb$ for $b:Z\to I_X$, then $\delta'-\delta=b\pi_X$.
#! Such a $b$ exists because $u'-u$ kills $i$. Thus $[\delta]$ is
#! independent of the extension $u$. The lifting test works equally
#! well with $-\delta$. To determine the sign used for triangles we
#! must compare with the standard triangle of $[i]$.
#!
#! @Subsection Why the triangle ends in the negative of the cokernel map
#! Write $k=m_i:I_X\to C(i)$ and $j=j_i:Y\to C(i)$ for the two
#! maps into the pushout, and put $q=q_i$. The pushout square gives
#! $i_X k=ij$. The package takes $[j]$ as the second arrow of the
#! standard triangle and chooses the last arrow $[q]$ by
#! $$kq=\pi_X,\qquad jq=0.$$
#! We want to replace $C(i)$ by $Z$ while keeping the first two
#! objects fixed. The desired comparison in the stable category is
#! <Alt Not="HTML noMathJax Text">
#! <Display><![CDATA[
#! \begin{array}{ccccccc}
#! X & \stackrel{i}{\longrightarrow} & Y & \stackrel{p}{\longrightarrow} & Z & \stackrel{d}{\longrightarrow} & \Sigma X\\
#! {\scriptstyle 1}\big\downarrow\phantom{{\scriptstyle 1}} && \phantom{{\scriptstyle 1}}\big\downarrow{\scriptstyle 1} && \phantom{{\scriptstyle h}}\big\downarrow{\scriptstyle h} && \phantom{{\scriptstyle 1}}\big\downarrow{\scriptstyle 1}\\
#! X & \stackrel{i}{\longrightarrow} & Y & \stackrel{j}{\longrightarrow} & C(i) & \stackrel{q}{\longrightarrow} & \Sigma X
#! \end{array}
#! ]]></Display>
#! </Alt>
#! <Alt Only="HTML noMathJax Text">The top row has arrows i, p, d and the standard row has i, j, q. The comparison is h from Z to C(i) and the identity elsewhere.</Alt>
#! <Emph>Making the middle square commute.</Emph>
#! The map $j$ need not kill $i$ in $\mathcal C$, so we cannot simply
#! descend $j$ along $p$. But $uk$ represents zero stably and has
#! exactly the same restriction to $X$ as $j$. Subtract it to get
#! $$i(j-uk)=ij-i_X k=0,\qquad ph=j-uk.$$
#! The second equation defines $h$ uniquely since $p$ is the cokernel
#! of $i$. It gives $[p][h]=[j]$.
#!
#! <Emph>Reading off the last arrow.</Emph>
#! Take $d=hq$. In the ambient category we obtain
#! $$pd=phq=(j-uk)q=jq-u(kq)=-u\pi_X=-p\delta.$$
#! Since $p$ is epic in $\mathcal C$, we get $d=-\delta$.
#! The pushout equality alone does not determine this sign. For example,
#! using $-q$ as the last arrow throughout the definition of standard
#! triangles would give $+\delta$ with the very same pushout square.
#!
#! <Emph>Why this is an exact triangle.</Emph>
#! The pushout gives $v:C(i)\to Z$ and $t:C(i)\to I_X$ with
#! $$kv=0,\quad jv=p,\qquad kt=1_{I_X},\quad jt=u.$$
#! Then $phv=p$, so $hv=1_Z$. Checking on $k$ and $j$ gives
#! $1_{C(i)}-vh=tk$. Thus $[h]$ and $[v]$ are inverse, and the upper
#! row is isomorphic to a standard triangle. In fact $C(i)$ is
#! isomorphic to $I_X\oplus Z$ already in $\mathcal C$.
#! The operation <C>ExactTriangleFromConflation</C> stores both comparisons.
#!
#! The lifting test gives the following part of the stable Hom sequence.
#! Writing $H(-)=\underline{\mathrm{Hom}}_{\mathcal C}(W,-)$, its segment
#! $$H(Y)\stackrel{[p]_*}{\longrightarrow}H(Z)
#! \stackrel{[d]_*}{\longrightarrow}H(\Sigma X)$$
#! is exact at $H(Z)$. Indeed a stable lift can be corrected to
#! an actual lift since its defect factors through a projective.
#!
#! <Emph>Two checks.</Emph> For a split conflation with retraction
#! $l$ of $i$, take $u=l i_X$. Then $u\pi_X=0$ and $d=0$.
#! For $(i,p)=(i_X,\pi_X)$ take $u=1_{I_X}$. Now $\delta=1_{\Sigma X}$
#! and the triangle is
#! $$X\longrightarrow 0\longrightarrow\Sigma X
#! \stackrel{-1_{\Sigma X}}{\longrightarrow}\Sigma X.$$
#! In particular the last arrow still records the extension when both
#! preceding arrows vanish. The example
#! <C>TriangleWitnesses.g</C> also checks the sign on the nonsplit
#! self-extension of the simple over $\mathbf Q[x]/(x^3)$, where all
#! three stable arrows are nonzero.
#!
#! @Subsection Recovering a conflation from an exact triangle
#! For an exact triangle with first map $[f]$ use the conflation
#! $$X\stackrel{(-i_X,f)^t}{\longrightarrow} I_X\oplus Y
#! \stackrel{(m_f,j_f)}{\longrightarrow} C(f).$$
#! The following diagram compares its stable triangle with the standard
#! one. The upper row starts with the negative of the graph inflation
#! from the pushout construction of Chapter 2.
#!
#! <Alt Not="HTML noMathJax Text">
#! <Display><![CDATA[
#! \begin{array}{ccccccc}
#! X & \stackrel{(-i_X,f)^t}{\longrightarrow} & I_X\oplus Y & \stackrel{(m_f,j_f)}{\longrightarrow} & C(f) & \stackrel{q_f}{\longrightarrow} & \Sigma X\\
#! {\scriptstyle 1}\big\downarrow\phantom{{\scriptstyle 1}} && \phantom{{\scriptstyle \mathrm{pr}_2}}\big\downarrow{\scriptstyle \mathrm{pr}_2} && \phantom{{\scriptstyle 1}}\big\downarrow{\scriptstyle 1} && \phantom{{\scriptstyle 1}}\big\downarrow{\scriptstyle 1}\\
#! X & \stackrel{f}{\longrightarrow} & Y & \stackrel{j_f}{\longrightarrow} & C(f) & \stackrel{q_f}{\longrightarrow} & \Sigma X
#! \end{array}
#! ]]></Display>
#! </Alt>
#! <Alt Only="HTML noMathJax Text">Projecting the middle term onto Y makes the first square commute. The middle square commutes modulo the injective summand.</Alt>
#! The difference in the middle square is $\mathrm{pr}_1 m_f$ and
#! therefore vanishes in the quotient.
#! The second map is the cokernel by the pushout property. Taking
#! $u=-\mathrm{pr}_1$ gives $d=q_f$. Projection to $Y$ and inclusion
#! of $Y$ are inverse in the stable category. Together with the given
#! triangle's comparison to the standard triangle they yield the two
#! isomorphisms returned below. This recovers a representative up to
#! stable isomorphism, since the quotient forgets injective summands.
#!
#! @Subsection From a conflation to a triangle and back in GAP
#! Continue the example from <Ref Subsect="Subsection_StableTriangleSetup"/> with the stable category <C>S</C>.
#! The inclusion <C>inc</C> and its cokernel give a nonsplit extension
#! $M\to (x)\to M$. First check the pair in <C>C</C>. Then construct the
#! exact triangle <C>T</C> in <C>S</C> and compare its third arrow with
#! the connecting morphism.
#! @InsertChunk TriangleFromConflation
#! To check the sign independently, extend the chosen injective inflation
#! <C>a</C> along <C>i</C>. Descending the composite $u r$ along $p$
#! gives the unsigned map $\delta$. The two answers distinguish
#! $-[\delta]$ from $[\delta]$ in this example.
#! @InsertChunk CheckConnectingSign
#! Apply the reverse construction to this <C>T</C>. The record <C>D</C>
#! contains a new conflation and its triangle <C>D.triangle</C>.
#! The map <C>D.fromOriginal</C> goes from <C>T</C> to <C>D.triangle</C>.
#! Check both composites with <C>D.toOriginal</C> in CAP order.
#! @InsertChunk RecoverConflation
#!
#! @Subsection A morphism of conflations
#! Suppose $(a,b,c)$ makes the first two squares commute in the ambient
#! category. In the stable category the last square then commutes as well.
#!
#! <Alt Not="HTML noMathJax Text">
#! <Display><![CDATA[
#! \begin{array}{ccccccc}
#! X & \stackrel{i}{\longrightarrow} & Y & \stackrel{p}{\longrightarrow} & Z & \stackrel{d}{\longrightarrow} & \Sigma X\\
#! {\scriptstyle a}\big\downarrow\phantom{{\scriptstyle a}} && \phantom{{\scriptstyle b}}\big\downarrow{\scriptstyle b} && \phantom{{\scriptstyle c}}\big\downarrow{\scriptstyle c} && \phantom{{\scriptstyle \Sigma a}}\big\downarrow{\scriptstyle \Sigma a}\\
#! X' & \stackrel{i'}{\longrightarrow} & Y' & \stackrel{p'}{\longrightarrow} & Z' & \stackrel{d'}{\longrightarrow} & \Sigma X'
#! \end{array}
#! ]]></Display>
#! </Alt>
#! <Alt Only="HTML noMathJax Text">The first squares satisfy i b = a i prime and p c = b p prime. The connecting maps obey c d prime = d (Sigma a) stably.</Alt>
#! Choose extensions $iu=i_X$, $i'u'=i_{X'}$ and $i_X A=a i_{X'}$.
#! The difference $uA-bu'$ kills $i$, so write $uA-bu'=pr$.
#! Using the chosen representative of $\Sigma a$ gives
#! $$p(cd'-d(\Sigma a))=(uA-bu')\pi_{X'}=pr\pi_{X'}.$$
#! Cancel $p$ in the ambient category. The difference factors through
#! $I_{X'}$, proving the last stable equality.
#!
#! For example, multiply all three terms of the conflation <C>i, p</C>
#! by $-1$. This gives an endomorphism of the triangle <C>T</C> just
#! constructed.
#! @InsertChunk TriangleEndomorphism
#!
#! @Section Rotation and inverse rotation (TR2)
#! Rotating $X\to Y\to Z\to\Sigma X$ moves the first arrow $f$
#! to the last position as $-\Sigma f$. Applied to the identity
#! triangle this recovers the sign $-1_{\Sigma X}$ computed above.
#!
#! @Subsection Comparing the rotated triangle with a standard one
#! Read the top row as the rotation of the triangle of $f$. The bottom
#! row is the standard triangle on its new first map $j_f$. The only
#! comparison to construct is the third vertical arrow.
#! <Alt Not="HTML noMathJax Text">
#! <Display><![CDATA[
#! \begin{array}{ccccccc}
#! Y & \stackrel{j_f}{\longrightarrow} & C(f) & \stackrel{q_f}{\longrightarrow} & \Sigma X & \stackrel{-\Sigma f}{\longrightarrow} & \Sigma Y\\
#! {\scriptstyle 1}\big\downarrow\phantom{{\scriptstyle 1}} && \phantom{{\scriptstyle 1}}\big\downarrow{\scriptstyle 1} && \phantom{{\scriptstyle \lambda}}\big\downarrow{\scriptstyle \lambda} && \phantom{{\scriptstyle 1}}\big\downarrow{\scriptstyle 1}\\
#! Y & \stackrel{j_f}{\longrightarrow} & C(f) & \stackrel{j_{j_f}}{\longrightarrow} & C(j_f) & \stackrel{q_{j_f}}{\longrightarrow} & \Sigma Y
#! \end{array}
#! ]]></Display>
#! </Alt>
#! <Alt Only="HTML noMathJax Text">The rotated row ends in −Σf. The standard row ends in q of j_f. The comparison λ goes from ΣX to C(j_f), with identities elsewhere.</Alt>
#! In the ambient category, the difference
#! $m_f j_{j_f}-F m_{j_f}$ vanishes on $i_X$, since both restrictions
#! are $f j_f j_{j_f}$. There is therefore a unique $\lambda$ satisfying
#! $$\pi_X\lambda=m_f j_{j_f}-F m_{j_f}.$$
#! The minus sign in the rotation now follows by composing with $q_{j_f}$.
#! Indeed $\pi_X\lambda q_{j_f}=-F\pi_Y$, and $\pi_X$ is epic.
#!
#! To see why the middle square commutes stably, use the pushout to
#! define $t:C(f)\to I_Y$ by $m_f t=F$ and $j_f t=i_Y$.
#! Then $q_f\lambda-j_{j_f}=-t m_{j_f}$ factors through $I_Y$.
#! For the reverse comparison $\rho:C(j_f)\to\Sigma X$, use the
#! pushout defining $C(j_f)$ with $m_{j_f}\rho=0$ and
#! $j_{j_f}\rho=q_f$. It follows that $\lambda\rho=1$.
#! The other composite differs from the identity by a map through $I_Y$.
#! Indeed the compatible pair $1_{I_Y},t$ induces a map
#! $k:C(j_f)\to I_Y$ with $1-\rho\lambda=k m_{j_f}$.
#!
#! @Subsection Inverse rotation
#! Let $\eta_R:R\to\Sigma(\Omega R)$ and $\varepsilon_X:\Omega(\Sigma X)\to X$
#! be the components of the unit and counit of the shift adjunction. Put
#! $d=-\Omega(q_f)\,\varepsilon_X$. The rightmost object is
#! $\Sigma\Omega C(f)$, so the last arrow uses the unit.
#! <Alt Not="HTML noMathJax Text">
#! <Display><![CDATA[
#! \begin{array}{ccccccc}
#! \Omega C(f) & \stackrel{d}{\longrightarrow} & X & \stackrel{j_d}{\longrightarrow} & C(d) & \stackrel{q_d}{\longrightarrow} & \Sigma\Omega C(f)\\
#! {\scriptstyle 1}\big\downarrow\phantom{{\scriptstyle 1}} && \phantom{{\scriptstyle 1}}\big\downarrow{\scriptstyle 1} && \phantom{{\scriptstyle \theta}}\big\downarrow{\scriptstyle \theta} && \phantom{{\scriptstyle 1}}\big\downarrow{\scriptstyle 1}\\
#! \Omega C(f) & \stackrel{d}{\longrightarrow} & X & \stackrel{f}{\longrightarrow} & Y & \stackrel{j_f\eta_{C(f)}}{\longrightarrow} & \Sigma\Omega C(f)
#! \end{array}
#! ]]></Display>
#! </Alt>
#! <Alt Only="HTML noMathJax Text">The standard triangle of d maps to the inverse rotation by θ from C(d) to Y. The last map of the lower row is the unit at C(f) after j_f.</Alt>
#! Write $p_{C(f)}=a m_f+b j_f$ and let $k$ be its kernel embedding.
#! The representative $d$ chosen by the adjunction satisfies $[kb]=[df]$.
#! Extend $k$ across $i_{\Omega C(f)}$ to $K$ and extend the stably
#! zero difference $df-kb$ across the same inflation to $D$.
#! Then $i_{\Omega C(f)}(Kb+D)=df$. The pushout defining $C(d)$ gives
#! $\theta$ with $m_d\theta=Kb+D$ and $j_d\theta=f$.
#! The first component of a section of $[\theta,p_Y]$ represents
#! the inverse of $\theta$ in the quotient.
#!
#! @Section Completing a morphism of triangles (TR3)
#! Suppose $[fv]=[uf']$. The first square below is given. The problem
#! is to construct $w$ making the remaining squares commute.
#! <Alt Not="HTML noMathJax Text">
#! <Display><![CDATA[
#! \begin{array}{ccccccc}
#! X & \stackrel{f}{\longrightarrow} & Y & \stackrel{j_f}{\longrightarrow} & C(f) & \stackrel{q_f}{\longrightarrow} & \Sigma X\\
#! {\scriptstyle u}\big\downarrow\phantom{{\scriptstyle u}} && \phantom{{\scriptstyle v}}\big\downarrow{\scriptstyle v} && \phantom{{\scriptstyle w}}\big\downarrow{\scriptstyle w} && \phantom{{\scriptstyle \Sigma u}}\big\downarrow{\scriptstyle \Sigma u}\\
#! X' & \stackrel{f'}{\longrightarrow} & Y' & \stackrel{j_{f'}}{\longrightarrow} & C(f') & \stackrel{q_{f'}}{\longrightarrow} & \Sigma X'
#! \end{array}
#! ]]></Display>
#! </Alt>
#! <Alt Only="HTML noMathJax Text">The standard triangles of f and f′ are connected by u, v, the cone map w and Σu.</Alt>
#! Choose $U:I_X\to I_{X'}$ with $i_X U=u i_{X'}$.
#! Since $fv-uf'$ factors through a projective-injective object,
#! it extends to $D:I_X\to Y'$ along $i_X$. Define
#! $$j_f w=v j_{f'},\qquad m_f w=U m_{f'}+D j_{f'}.$$
#! Both paths in the following square agree in the ambient category.
#!
#! <Alt Not="HTML noMathJax Text">
#! <Display><![CDATA[
#! \begin{array}{ccc}
#! X & \stackrel{i_X}{\longrightarrow} & I_X\\
#! {\scriptstyle f}\big\downarrow\phantom{{\scriptstyle f}} && \phantom{{\scriptstyle U m_{f'}+D j_{f'}}}\big\downarrow{\scriptstyle U m_{f'}+D j_{f'}}\\
#! Y & \stackrel{v j_{f'}}{\longrightarrow} & C(f')
#! \end{array}
#! ]]></Display>
#! </Alt>
#! <Alt Only="HTML noMathJax Text">The correction D j(f′) makes both paths equal to f v j(f′).</Alt>
#! The pushout of the top and left maps therefore supplies $w$. The correction term
#! disappears after composition with $q_{f'}$, giving the last square.
#! Use <C>MorphismBetweenStandardConeObjects</C> for this construction.
#!
#! @Section The octahedron (TR4)
#! For $f:X\to Y$, $g:Y\to Z$ and $h:X\to Z$ with $[h]=[fg]$, arrange
#! the standard triangles of $f,h,g$ in that order. The two bands below
#! are morphisms of triangles. Reading down the third column gives the
#! first two arrows of the fourth triangle.
#! <Alt Not="HTML noMathJax Text">
#! <Display><![CDATA[
#! \begin{array}{ccccccc}
#! X & \stackrel{f}{\longrightarrow} & Y & \stackrel{j_f}{\longrightarrow} & C(f) & \stackrel{q_f}{\longrightarrow} & \Sigma X\\
#! {\scriptstyle 1}\big\downarrow\phantom{{\scriptstyle 1}} && \phantom{{\scriptstyle g}}\big\downarrow{\scriptstyle g} && \phantom{{\scriptstyle u}}\big\downarrow{\scriptstyle u} && \phantom{{\scriptstyle 1}}\big\downarrow{\scriptstyle 1}\\
#! X & \stackrel{h}{\longrightarrow} & Z & \stackrel{j_h}{\longrightarrow} & C(h) & \stackrel{q_h}{\longrightarrow} & \Sigma X\\
#! {\scriptstyle f}\big\downarrow\phantom{{\scriptstyle f}} && \phantom{{\scriptstyle 1}}\big\downarrow{\scriptstyle 1} && \phantom{{\scriptstyle v}}\big\downarrow{\scriptstyle v} && \phantom{{\scriptstyle \Sigma f}}\big\downarrow{\scriptstyle \Sigma f}\\
#! Y & \stackrel{g}{\longrightarrow} & Z & \stackrel{j_g}{\longrightarrow} & C(g) & \stackrel{q_g}{\longrightarrow} & \Sigma Y
#! \end{array}
#! ]]></Display>
#! </Alt>
#! <Alt Only="HTML noMathJax Text">The three rows are the triangles of f, h and g. The first comparison has components 1, g, u, 1. The second has components f, 1, v, Σf.</Alt>
#! The proof in the thesis takes $h=fg$ after choosing representatives.
#! The implementation also accepts a specified $h$ with only stable
#! equality. Choose $D:I_X\to Z$ with $i_X D=fg-h$. For the first band
#! use the identity on $I_X$ in TR3. This gives
#! $$j_f u=g j_h,\qquad m_f u=m_h+D j_h.$$
#! The first equation makes the square with $j_f,g,u,j_h$ commute
#! already in the ambient category. The second ensures it is a pushout.
#! Indeed, for maps $a:C(f)\to W$ and $b:Z\to W$ satisfying $j_f a=gb$,
#! the unique map $t:C(h)\to W$ satisfies $m_h t=m_f a-Db$
#! and $j_h t=b$.
#!
#! The ambient pushout used here is the right square below. When
#! $h=fg$ and $D=0$, its composite with the left square is the
#! defining pushout for $C(h)$.
#!
#! <Alt Not="HTML noMathJax Text">
#! <Display><![CDATA[
#! \begin{array}{ccccc}
#! X & \stackrel{f}{\longrightarrow} & Y & \stackrel{g}{\longrightarrow} & Z\\
#! {\scriptstyle i_X}\big\downarrow\phantom{{\scriptstyle i_X}} && \phantom{{\scriptstyle j_f}}\big\downarrow{\scriptstyle j_f} && \phantom{{\scriptstyle j_h}}\big\downarrow{\scriptstyle j_h}\\
#! I_X & \stackrel{m_f}{\longrightarrow} & C(f) & \stackrel{u}{\longrightarrow} & C(h)
#! \end{array}
#! ]]></Display>
#! </Alt>
#! <Alt Only="HTML noMathJax Text">The two pushouts share j_f. The first is for f and the second pushes j_f along g.</Alt>
#! For the second band put $J=i_{C(f)}$ and extend $i_Y$ across $j_f J$
#! to $\mu:I_{C(f)}\to I_Y$. Then $j_f J\mu=i_Y$. Set
#! $$j_h v=j_g,\qquad m_h v=m_f J\mu m_g-Dj_g.$$
#! The same $D$ must be used in both bands. The implementation recovers
#! it from $D j_h=m_f u-m_h$ since $j_h$ is monic. Substituting gives
#! $uv=J\mu m_g$, so $[uv]=0$. Also $m_f J\mu$ extends $f i_Y$,
#! which gives $[v q_g]=[q_h(\Sigma f)]$.
#!
#! @Subsection Why the fourth triangle is exact
#! The connecting map is $w=q_g(\Sigma j_f)$. To prove exactness, compare
#! the fourth triangle with the standard triangle of $u$.
#! <Alt Not="HTML noMathJax Text">
#! <Display><![CDATA[
#! \begin{array}{ccccccc}
#! C(f) & \stackrel{u}{\longrightarrow} & C(h) & \stackrel{v}{\longrightarrow} & C(g) & \stackrel{w}{\longrightarrow} & \Sigma C(f)\\
#! {\scriptstyle 1}\big\downarrow\phantom{{\scriptstyle 1}} && \phantom{{\scriptstyle 1}}\big\downarrow{\scriptstyle 1} && \phantom{{\scriptstyle \alpha}}\big\downarrow{\scriptstyle \alpha} && \phantom{{\scriptstyle 1}}\big\downarrow{\scriptstyle 1}\\
#! C(f) & \stackrel{u}{\longrightarrow} & C(h) & \stackrel{j_u}{\longrightarrow} & C(u) & \stackrel{q_u}{\longrightarrow} & \Sigma C(f)
#! \end{array}
#! ]]></Display>
#! </Alt>
#! <Alt Only="HTML noMathJax Text">The fourth triangle maps to the standard triangle of u by α from C(g) to C(u), with identities elsewhere. Its connecting map w is Σ(j_f) after q_g.</Alt>
#! Choose $\lambda:I_Y\to I_{C(f)}$ with $i_Y\lambda=j_f J$.
#! The two pushouts give the following comparison maps.
#! <Alt Not="HTML noMathJax Text">
#! <Display><![CDATA[
#! \begin{array}{lll}
#! \alpha:C(g)\to C(u), & m_g\alpha=\lambda m_u, & j_g\alpha=j_h j_u,\\
#! \beta:C(u)\to C(g), & m_u\beta=\mu m_g, & j_u\beta=v .
#! \end{array}
#! ]]></Display>
#! </Alt>
#! <Alt Only="HTML noMathJax Text">The comparison from C(g) to C(u) takes m_g to lambda m_u and j_g to j_h j_u. The reverse takes m_u to mu m_g and j_u to v.</Alt>
#! The following two pushout squares explain why $C(u)$ is also a
#! pushout along $g$. Read the outer rectangle as one square.
#!
#! <Alt Not="HTML noMathJax Text">
#! <Display><![CDATA[
#! \begin{array}{ccccc}
#! Y & \stackrel{j_f}{\longrightarrow} & C(f) & \stackrel{J}{\longrightarrow} & I_{C(f)}\\
#! {\scriptstyle g}\big\downarrow\phantom{{\scriptstyle g}} && \phantom{{\scriptstyle u}}\big\downarrow{\scriptstyle u} && \phantom{{\scriptstyle m_u}}\big\downarrow{\scriptstyle m_u}\\
#! Z & \stackrel{j_h}{\longrightarrow} & C(h) & \stackrel{j_u}{\longrightarrow} & C(u)
#! \end{array}
#! ]]></Display>
#! </Alt>
#! <Alt Only="HTML noMathJax Text">The pushouts of j_f along g and J along u paste to the pushout of j_f J along g.</Alt>
#! The two choices of inflation of $Y$, namely $i_Y$ and $j_f J$,
#! give stably isomorphic pushouts along $g$ by Schanuel's lemma
#! (Lemma 5.26). These are $C(g)$ and $C(u)$ respectively. Thus $[\alpha]$ and $[\beta]$ are mutually inverse.
#! The last square reads $[\alpha q_u]=[q_g(\Sigma j_f)]$.
#! There is no rotation sign on this connecting map.
#!
#! @Subsection Inspecting the witnesses in GAP
#! Return to <C>Ms</C>, <C>OmegaM</C> and <C>inc</C> from
#! <Ref Subsect="Subsection_StableTriangleSetup"/>. Take a nonzero stable
#! map $f:\Omega[M]\to [M]$ and the inclusion $g:[M]\to \Omega[M]$. Their composite has a
#! nonzero representative but vanishes in the stable category.
#! @InsertChunk OctahedralInputs
#! Request witnesses for both rotations and the fourth triangle.
#! @InsertChunk OctahedralComparisons
#! The components <C>into[2]</C> and <C>back[2]</C> represent the inverse
#! maps $[\alpha]$ and $[\beta]$ between $C(g)$ and $C(u)$.
#! <F>tst/TriangleWitnesses.tst</F> checks the squares, inverse
#! identities and signs for both representatives of $fg$.
#!
#! @Section Checking the shifts on modules
#! For the simple module $M$ from <Ref Subsect="Subsection_StableTriangleSetup"/>
#! and $n>0$, taking successive kernels of projective deflations gives
#! the first isomorphism below. Iterating the shift adjunction gives the second.
#! $$\mathrm{Ext}^n(M,M)\cong\underline{\mathrm{Hom}}(\Omega^n M,M)
#! \cong\underline{\mathrm{Hom}}(M,\Sigma^n M).$$
#! Over $R=\mathbf Q[x]/(x^3)$ the projective resolution of $M$ ends in
#! $$\cdots\longrightarrow R\stackrel{x}{\longrightarrow}R
#! \stackrel{x^2}{\longrightarrow}R\stackrel{x}{\longrightarrow}
#! R\longrightarrow M\longrightarrow 0.$$
#! The kernels of multiplication by $x$ and $x^2$ are $(x^2)$ and $(x)$,
#! so $\Omega^2 M\cong M$. Applying $\mathrm{Hom}_R(-,M)$ makes every
#! differential zero. Both computations should therefore give dimension
#! one in each degree. Use <C>Ms</C> for the stable class of $M$.
#! @InsertChunk PeriodicDimensions
#! <F>examples/PeriodicResolution.g</F> also checks periodicity.
#! Over the dual numbers, <F>tst/DualNumbers.tst</F> checks the unit,
#! counit and cone of the identity.
#!
#! @Subsection A resolution of period two
#! @InsertChunk PeriodTwo
#!
#! @Subsection The simple module over the dual numbers
#! @InsertChunk SimpleOverDualNumbers
#!
