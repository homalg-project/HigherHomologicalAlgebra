# SPDX-License-Identifier: GPL-2.0-or-later

#! @Chapter Stable quotients and approximations
#! @Section Which morphisms become zero?
#! Let $\mathcal C$ be an additive category. Suppose we want two maps
#! $f,g:X\to Y$ to represent the same morphism whenever their difference
#! factors through a certain kind of object. Which choices give a category,
#! and how can we decide this equality without searching through all objects?
#!
#! @Subsection Quotients by an ideal
#! A two-sided additive ideal $\mathcal J$ assigns a subgroup
#! $\mathcal J(X,Y)$ of each morphism group, closed under composition on
#! both sides by arbitrary morphisms. The quotient keeps the objects and sets
#! $$\mathrm{Hom}_{\mathcal C/\mathcal J}(X,Y)=
#! \mathrm{Hom}_{\mathcal C}(X,Y)/\mathcal J(X,Y).$$
#! Write $[f]$ for the class of $f$. We use CAP's <Emph>pre-composition
#! notation</Emph> throughout. For $X\stackrel{g}{\longrightarrow}Y
#! \stackrel{f}{\longrightarrow}Z$, write $gf$ for <C>PreCompose( g, f )</C>.
#! Read $gf$ from left to right, first $g$, then $f$. Composition on
#! classes is well defined since
#! $$gf-g'f'=(g-g')f+g'(f-f').$$
#!
#! A map $d:X\to Y$ factors through $P$ if there exist
#! $a:X\to P$ and $b:P\to Y$ with $d=ab$. For a class $\mathcal L$
#! containing zero and closed under finite direct
#! sums, the maps factoring through an object of $\mathcal L$ form an
#! ideal $[\mathcal L]$. Indeed, differences factor through the direct
#! sum of the two intermediate objects. We call the quotient a stable
#! category. In particular $X$ becomes zero exactly when its identity
#! belongs to the ideal, equivalently when $X$ is a retract of an object
#! of $\mathcal L$. Here a retract means that the factorization
#! $1_X=ab$ exhibits $a$ as a split monomorphism and $b$ as a split
#! epimorphism.
#!
#! @Subsection Computing with representatives
#! On a finalized CAP category <C>C</C>, <C>StableCategory( C, test )</C>
#! takes a predicate deciding membership in the ideal. The caller must
#! ensure the ideal axioms. The package tests $[f]=[g]$ by applying the
#! predicate to $f-g$.
#! A stable morphism is represented by an ambient morphism. For a stable
#! category <C>S</C>, write <C>X / S</C> or <C>f / S</C> for the image and
#! <C>UnderlyingCell</C> for its representative. Compare classes using
#! <C>IsCongruentForMorphisms</C>.
#!
#! @Section Lifting and colifting objects
#! We use Definitions 2.52, 2.55 and 2.61 and Lemmas 2.53 and 2.54 of
#! Kamal Saleh's thesis (Siegen, 2022),
#! <URL>https://doi.org/10.25819/ubsi/10144</URL>.
#! We write $p_X$ and $i_X$ for the thesis maps $\ell_X$ and $q_X$.
#! A chosen intermediate object reduces the equality test to deciding
#! a single factorization problem.
#!
#! @Subsection Right and left approximations
#! Let $\mathcal L$ and $\mathcal Q$ be classes of objects in $\mathcal C$.
#!
#! A morphism $p_Y:L_Y\to Y$ is a <Emph>right $\mathcal L$-approximation</Emph>
#! of $Y$ if $L_Y\in\mathcal L$ and the following condition holds.
#! For every $P\in\mathcal L$ and every morphism $f:P\to Y$, there exists
#! a morphism $g:P\to L_Y$ such that $f=g p_Y$.
#!
#! Dually, a morphism $i_X:X\to Q_X$ is a <Emph>left $\mathcal Q$-approximation</Emph>
#! of $X$ if $Q_X\in\mathcal Q$ and the following condition holds.
#! For every $Q\in\mathcal Q$ and every morphism $f:X\to Q$, there exists
#! a morphism $h:Q_X\to Q$ such that $f=i_X h$.
#!
#! <Alt Not="HTML noMathJax Text">
#! <Display><![CDATA[
#! \begin{array}{ccc}
#! P & \stackrel{g}{\dashrightarrow} & L_Y\\
#! & {\scriptstyle f}\searrow & \big\downarrow{\scriptstyle p_Y}\\
#! && Y
#! \end{array}\qquad\qquad \begin{array}{ccc}
#! X &&\\
#! {\scriptstyle i_X}\big\downarrow & \searrow{\scriptstyle f} &\\
#! Q_X & \stackrel{h}{\dashrightarrow} & Q
#! \end{array}
#! ]]></Display>
#! </Alt>
#! <Alt Only="HTML noMathJax Text">The path from P to Y via L_Y represents f in the first diagram. The path from X to Q via Q_X represents f in the second.</Alt>
#! We call $g$ a <Emph>lift</Emph> of $f$ along $p_Y$ and $h$ a
#! <Emph>colift</Emph> of $f$ along $i_X$. Neither is required to be unique.
#!
#! Choosing a right $\mathcal L$-approximation for each object gives a
#! lifting system. Choosing a left $\mathcal Q$-approximation for each
#! object gives a colifting system. For any $f:X\to Y$, lift $p_X f$
#! along $p_Y$ and extend $f i_Y$ across $i_X$.
#!
#! <Alt Not="HTML noMathJax Text">
#! <Display><![CDATA[
#! \begin{array}{ccc}
#! L_X & \stackrel{p_X}{\longrightarrow} & X\\
#! {\scriptstyle u}\big\downarrow\phantom{{\scriptstyle u}} && \phantom{{\scriptstyle f}}\big\downarrow{\scriptstyle f}\\
#! L_Y & \stackrel{p_Y}{\longrightarrow} & Y
#! \end{array}\qquad\qquad \begin{array}{ccc}
#! X & \stackrel{i_X}{\longrightarrow} & Q_X\\
#! {\scriptstyle f}\big\downarrow\phantom{{\scriptstyle f}} && \phantom{{\scriptstyle v}}\big\downarrow{\scriptstyle v}\\
#! Y & \stackrel{i_Y}{\longrightarrow} & Q_Y
#! \end{array}
#! ]]></Display>
#! </Alt>
#! <Alt Only="HTML noMathJax Text">The lifting square has u p_Y = p_X f. The colifting square has i_X v = f i_Y.</Alt>
#! The choices of $u$ and $v$ need not be functorial. Taking the
#! identity of an object in the relevant class shows that $p_P$ has a
#! section $s_P$ with $s_P p_P=1_P$, while $i_Q$ has a retraction
#! $r_Q$ with $i_Q r_Q=1_Q$.
#!
#! Conversely, assume these splittings and the existence of completions
#! for all $f$. For $b:P\to Y$ with $P$ in $\mathcal L$, complete the
#! left square below. For $a:X\to Q$ with $Q$ in $\mathcal Q$, complete
#! the right square.
#!
#! <Alt Not="HTML noMathJax Text">
#! <Display><![CDATA[
#! \begin{array}{ccc}
#! L_P & \stackrel{p_P}{\longrightarrow} & P\\
#! {\scriptstyle u_b}\big\downarrow\phantom{{\scriptstyle u_b}} && \phantom{{\scriptstyle b}}\big\downarrow{\scriptstyle b}\\
#! L_Y & \stackrel{p_Y}{\longrightarrow} & Y
#! \end{array}\qquad\qquad \begin{array}{ccc}
#! X & \stackrel{i_X}{\longrightarrow} & Q_X\\
#! {\scriptstyle a}\big\downarrow\phantom{{\scriptstyle a}} && \phantom{{\scriptstyle v_a}}\big\downarrow{\scriptstyle v_a}\\
#! Q & \stackrel{i_Q}{\longrightarrow} & Q_Q
#! \end{array}
#! ]]></Display>
#! </Alt>
#! <Alt Only="HTML noMathJax Text">Use the section of p_P to lift b by s_P u_b. Use the retraction of i_Q to extend a by v_a r_Q.</Alt>
#! Then $s_P u_b p_Y=b$ and $i_X v_a r_Q=a$. This proves the
#! approximation properties without requiring functorial choices.
#!
#! @Subsection Testing a stable equality
#! Take $d=f-g:X\to Y$. In the lifting quotient we seek $\ell$ on
#! the left. In the colifting quotient we seek $h$ on the right.
#!
#! <Alt Not="HTML noMathJax Text">
#! <Display><![CDATA[
#! \begin{array}{ccc}
#! X & \stackrel{\ell}{\longrightarrow} & L_Y\\
#! {\scriptstyle 1}\big\downarrow\phantom{{\scriptstyle 1}} && \phantom{{\scriptstyle p_Y}}\big\downarrow{\scriptstyle p_Y}\\
#! X & \stackrel{d}{\longrightarrow} & Y
#! \end{array}\qquad\qquad \begin{array}{ccc}
#! X & \stackrel{d}{\longrightarrow} & Y\\
#! {\scriptstyle i_X}\big\downarrow\phantom{{\scriptstyle i_X}} && \phantom{{\scriptstyle 1}}\big\downarrow{\scriptstyle 1}\\
#! Q_X & \stackrel{h}{\longrightarrow} & Y
#! \end{array}
#! ]]></Display>
#! </Alt>
#! <Alt Only="HTML noMathJax Text">Left, d = ell p_Y. Right, d = i_X h. These test equality in the two different quotients.</Alt>
#! For example, if $d=ab$ through $P$ in $\mathcal L$, take
#! $\ell=a s_P u_b$. Conversely, $\ell$ exhibits a factorization through
#! $L_Y$. Dually $d=ab$ through $Q$ in $\mathcal Q$ yields $h=v_a r_Q b$.
#! Each test defines an ideal in the ambient category.
#! For instance $\ell_1 p_Y-\ell_2 p_Y=(\ell_1-\ell_2)p_Y$, and for
#! $z:Y\to Z$ we have $\ell p_Y z=\ell u_z p_Z$. This argument works even
#! when closure of the chosen class under sums was not assumed.
#!
#! @Section Working with approximations in GAP
#! Each file in <F>examples/</F> can be run in a fresh GAP session.
#! Within a file, run the examples in order. For this chapter, use
#! <F>examples/Approximations.g</F>.
#! @Subsection The same identity in two quotients
#! In rational vector spaces the zero ideal keeps every morphism distinct.
#! Taking $p_Y=1_Y$ instead makes every map liftable. The identity of a
#! one-dimensional space distinguishes the two quotients.
#! @InsertChunk IdentityInTwoQuotients
#! The second constructor takes a unary function on objects of an already
#! finalized category. The colifting constructor accepts a left
#! approximation in exactly the same way.
#!
#! @Subsection Installing the systems
#! Take representations of a single arrow over the rationals. A projective
#! cover gives a right approximation by projectives, and an injective
#! envelope gives a left approximation by injectives. Install both before
#! finalizing the category <C>C</C>.
#! @InsertChunk InstallBothApproximations
#! The quotients can differ. The first kills precisely the maps lifting
#! along the target approximation, the second those extending across the
#! source approximation. When ambient lifts and colifts are computable,
#! CAP derives the following operations from the approximations.
#! Choose an indecomposable projective $P$ and take its inclusion
#! $f:P\to I_P$ into an injective envelope. The first two calls after
#! constructing <C>f</C> complete the approximation squares. Since the
#! source is projective and the target injective, both tests succeed.
#! @InsertChunk CheckBothFactorizations
#! Here $l p_{I_P}=f$ and $i_P h=f$. With splitting tests available, the
#! default membership predicates recognize the retract closures of the
#! classes. Passing to these closures does not change either ideal.
#! For finer membership tests install <C>AddIsLiftingObject</C> or
#! <C>AddIsColiftingObject</C> explicitly.
