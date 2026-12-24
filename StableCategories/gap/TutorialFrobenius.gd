# SPDX-License-Identifier: GPL-2.0-or-later

#! @Chapter Frobenius categories and their stable quotients
#! @Section Relative projectives and injectives
#! Fix an exact category $(\mathcal C,\mathcal E)$ as in Chapter 2.
#! In the terminology of Definitions 5.22 and 5.24 of the thesis,
#! an object $P$ is $\mathcal E$-projective if every map $f:P\to D$
#! lifts along every deflation $e:B\to D$. The operation
#! <C>ExactProjectiveLift( f, e )</C> computes $l$ with $le=f$.
#! Dually, $I$ is $\mathcal E$-injective if any $f:A\to I$ extends
#! across every inflation $j:A\to B$. The operation
#! <C>ExactInjectiveColift( j, f )</C> computes $h$ with $jh=f$.
#!
#! <Alt Not="HTML noMathJax Text">
#! <Display><![CDATA[
#! \begin{array}{ccc}
#! P & \stackrel{l}{\longrightarrow} & B\\
#! {\scriptstyle 1}\big\downarrow\phantom{{\scriptstyle 1}} && \phantom{{\scriptstyle e}}\big\downarrow{\scriptstyle e}\\
#! P & \stackrel{f}{\longrightarrow} & D
#! \end{array}\qquad\qquad \begin{array}{ccc}
#! A & \stackrel{f}{\longrightarrow} & I\\
#! {\scriptstyle j}\big\downarrow\phantom{{\scriptstyle j}} && \phantom{{\scriptstyle 1}}\big\downarrow{\scriptstyle 1}\\
#! B & \stackrel{h}{\longrightarrow} & I
#! \end{array}
#! ]]></Display>
#! </Alt>
#! <Alt Only="HTML noMathJax Text">Projectivity gives a lift l with l e = f. Injectivity gives a colift h with j h = f.</Alt>
#! Unlike the kernel and cokernel factorizations, these solutions need
#! not be unique. The left square asks for a lift through a deflation,
#! the right square for an extension across an inflation.
#!
#! @Subsection Enough projectives and injectives
#! Having enough of both means that for each $X$ we can choose a
#! deflation $p_X:P_X\to X$ from a relative projective and an inflation
#! $i_X:X\to I_X$ into a relative injective. The category is
#! <Emph>Frobenius</Emph> when it has enough of both and the two classes
#! coincide. Neither minimality nor functorial choices are required.
#!
#! The session in <F>examples/Frobenius.g</F> starts here.
#! Install the operations on a fresh additive category before finalization.
#! A category returned from a cache may already carry a structure.
#! For a concrete example take finite-dimensional modules over the dual
#! numbers $R=\mathbf Q[x]/(x^2)$. The regular module is injective
#! because the pairing given by the coefficient of $x$ in a product
#! identifies $R$ with its vector space dual. Thus in the usual exact
#! structure the finite projectives and injectives coincide.
#! The loop in the presentation below acts as multiplication by $x$.
#! @InsertChunk FrobeniusModules
#! Let <C>M</C> be the simple module $R/(x)$. Choose the two approximations
#! and test whether they split.
#! @InsertChunk FrobeniusApproximations
#! In general, $X$ is relative projective precisely when $p_X$ splits. One direction
#! lifts the identity of $X$, and the converse uses that a retract of a
#! projective is projective. The dual test asks whether $i_X$ splits.
#! These are the default tests for <C>IsExactProjectiveObject</C> and
#! <C>IsExactInjectiveObject</C> when the splitting tests are available.
#!
#! @Section When the two ideals agree
#! In an exact category, having enough projectives gives the right
#! approximations of Chapter 1. Having enough injectives gives the left
#! ones. For the category of representations of a single arrow these
#! ideals differ. The separate script <F>examples/Arrows.g</F> tests
#! which indecomposables vanish in each quotient.
#!
#! For a Frobenius category the two classes coincide. We denote their
#! common quotient by $\underline{\mathcal C}$. Form it for the category
#! <C>C</C> of modules over the dual numbers defined above.
#! @InsertChunk FrobeniusQuotient
#! Both factorizations in
#! the following diagram now decide the same equality, $[f]=[g]$ for
#! $d=f-g$.
#!
#! <Alt Not="HTML noMathJax Text">
#! <Display><![CDATA[
#! \begin{array}{ccc}
#! X & \stackrel{\ell}{\longrightarrow} & P_Y\\
#! {\scriptstyle i_X}\big\downarrow\phantom{{\scriptstyle i_X}} && \phantom{{\scriptstyle p_Y}}\big\downarrow{\scriptstyle p_Y}\\
#! I_X & \stackrel{h}{\longrightarrow} & Y
#! \end{array}\qquad \ell p_Y=d=i_X h.
#! ]]></Display>
#! </Alt>
#! <Alt Only="HTML noMathJax Text">The two paths from X to Y represent d. One goes through P_Y, the other through I_X.</Alt>
#! @Subsection Deciding equality and computing witnesses
#! In the stable quotient we identify $f,g:X\to Y$ when $f-g$ factors
#! through a projective-injective object. Lemma 5.25 reduces the search
#! over all such objects to a single lifting problem. If $f-g=ab$ through
#! $P$, lift $b:P\to Y$ along $p_Y$ and precompose the lift with $a$.
#! Conversely, any lift of $f-g$ along $p_Y$ gives the required
#! factorization through $P_Y$. The dual argument extends $f-g$ across
#! $i_X$. For a concrete example take $f=p_M i_M$ and $g=0$.
#! Although $f$ is nonzero, its class vanishes. Recover both witnesses
#! and check their defining equations.
#! @InsertChunk FrobeniusWitnesses
#! Here $X=P_M$ and $Y=I_M$. The witnesses satisfy
#! $l p_Y=d=i_X h$ in the ambient category.
#! The stable zero test uses the lift. The extension also lets us correct
#! a square which commutes only in the quotient.
#!
#! @Section Choosing an exact structure
#! The caller certifies the axioms. The constructor checks which operations
#! are available. An abelian category need not be Frobenius.
#!
#! @Subsection Two structures on modules over the dual numbers
#! In the usual structure, $M\to R\to M$ given by $1\mapsto x$ and the
#! quotient map is a conflation. It cannot split since every map $M\to R$
#! lands in $(x)$. Thus $1_M$ survives. Since all endomorphisms of $M$
#! are scalars, the stable endomorphism space has dimension one. Compare
#! $M$ with its projective cover $P$.
#! @InsertChunk SimpleAndCover
#!
#! On a fresh copy of the category, <C>AddSplitExactStructure( C )</C>
#! takes only split conflations and supplies identity approximations.
#! Every object is projective-injective. The same sequence now fails the
#! conflation test and $M$ becomes zero. See <F>tst/ExactStructures.tst</F>
#! for both computations.
#!
#! @Subsection Custom exact structures
#! Set <C>SetIsExactCategory( C, true )</C> and install the admissibility
#! tests, paired kernels and cokernels and factorizations using the
#! Add-methods. CAP derives factorizations from ambient lifts and colifts
#! when possible. On a finalized category, <C>StableCategoryOfFrobeniusCategory( C, i, p )</C>
#! accepts unary functions choosing injective inflations and projective
#! deflations. Ambient operations must compute the exact constructions
#! on these maps.
#!
#! @Section Comparing the two ideals for a single arrow
#! @InsertChunk ArrowQuotients
