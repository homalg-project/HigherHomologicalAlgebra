# SPDX-License-Identifier: GPL-2.0-or-later

#! @Chapter Computable exact categories
#! @Section Conflations, inflations and deflations
#! We now specify which kernel-cokernel pairs are admissible.
#! We follow Definitions 5.20 and 5.21 in Section 5.3 of the thesis.
#!
#! Let $\mathcal C$ be additive. An exact structure $\mathcal E$ selects
#! kernel-cokernel pairs
#! $$A \mathop{\longrightarrow}^{j} B \mathop{\longrightarrow}^{e} D.$$
#! Such a pair is a <Emph>conflation</Emph>. Its first map is an
#! <Emph>inflation</Emph> and its second a <Emph>deflation</Emph>.
#! Thus $j$ is a kernel of $e$ and $e$ is a cokernel of $j$. This formulation
#! only requires kernels and cokernels for the indicated maps.
#!
#! A pushout of two maps with common source completes them to a
#! commutative square through which every other such completion factors
#! uniquely. A pullback, also called a fiber product, is the dual
#! construction for two maps with common target. The seven axioms in the thesis can be read as follows.
#! <List>
#! <Item>E1. A pair isomorphic to a conflation is a conflation.</Item>
#! <Item>E2. Composites of inflations are inflations, and composites of
#! deflations are deflations.</Item>
#! <Item>E3. The canonical inclusion and projection
#! $A\to A\oplus D\to D$ form a conflation.</Item>
#! <Item>E4. Pulling back a deflation along any map to its target is
#! possible and gives a deflation.</Item>
#! <Item>E5. Pushing out an inflation along any map from its source is
#! possible and gives an inflation.</Item>
#! <Item>E6. If $a$ has a kernel and $ba$ is a deflation, then $a$ is a
#! deflation.</Item>
#! <Item>E7. If $a$ has a cokernel and $ab$ is an inflation, then $a$ is
#! an inflation.</Item>
#! </List>
#!
#! @Section Recognizing and completing a conflation
#! Computability requires algorithms for the existence statements, a
#! decision procedure for conflations and a way to complete either
#! admissible map to a conflation. In <F>examples/Exact.g</F>
#! we work over $R=\mathbf Q[x]/(x^2)$ with the usual short exact
#! sequences. The simple module $M$ has a projective cover $e:R\to M$.
#! Take its kernel embedding $j$ and compare the given pair with the
#! two pairs obtained by completing one of its maps.
#! @InsertChunk ExactModuleCategory
#! The loop acts by zero on the one-dimensional space <C>V</C>.
#! @InsertChunk CompleteExactPair
#! All three tests succeed here. In general the first can fail even when
#! $je=0$. For instance, take $0\to B\to 0$ with $B$ nonzero. The default
#! test checks admissibility and vanishing of the composite, then asks
#! whether the induced map <C>ExactKernelLift( e, j )</C> from $A$ to
#! the chosen kernel of $e$ is an isomorphism. This implements invariance
#! under a change of kernel representative.
#!
#! @Subsection Universal factorizations
#! For a conflation $(j,e)$, maps $b:W\to B$ with $be=0$ and
#! $c:B\to T$ with $jc=0$ determine unique arrows $l$ and $h$.
#!
#! <Alt Not="HTML noMathJax Text">
#! <Display><![CDATA[
#! \begin{array}{ccc}
#! W & \stackrel{b}{\longrightarrow} & B\\
#! {\scriptstyle l}\big\downarrow\phantom{{\scriptstyle l}} && \phantom{{\scriptstyle 1}}\big\downarrow{\scriptstyle 1}\\
#! A & \stackrel{j}{\longrightarrow} & B
#! \end{array}\qquad\qquad \begin{array}{ccc}
#! B & \stackrel{e}{\longrightarrow} & D\\
#! {\scriptstyle 1}\big\downarrow\phantom{{\scriptstyle 1}} && \phantom{{\scriptstyle h}}\big\downarrow{\scriptstyle h}\\
#! B & \stackrel{c}{\longrightarrow} & T
#! \end{array}
#! ]]></Display>
#! </Alt>
#! <Alt Only="HTML noMathJax Text">The two factorizations are l j = b through the kernel and e h = c through the cokernel.</Alt>
#! Use <C>LiftAlongInflation( j, b )</C> and
#! <C>ColiftAlongDeflation( e, c )</C> when the two representatives are
#! specified. Use <C>ExactKernelLift( e, b )</C> or
#! <C>ExactCokernelColift( j, c )</C> to use the chosen representatives.
#!
#! @Section Pullbacks and pushouts
#! Here are EX 4 and EX 5 of Definition 5.20. On the left pull back
#! the deflation $e$ along $g$. On the right push out the inflation
#! $j$ along $f$. The new deflation is $t$ and the new inflation is $v$.
#!
#! <Alt Not="HTML noMathJax Text">
#! <Display><![CDATA[
#! \begin{array}{ccc}
#! F & \stackrel{s}{\longrightarrow} & B\\
#! {\scriptstyle t}\big\downarrow\phantom{{\scriptstyle t}} && \phantom{{\scriptstyle e}}\big\downarrow{\scriptstyle e}\\
#! Y & \stackrel{g}{\longrightarrow} & D
#! \end{array}\qquad\qquad \begin{array}{ccc}
#! A & \stackrel{j}{\longrightarrow} & B\\
#! {\scriptstyle f}\big\downarrow\phantom{{\scriptstyle f}} && \phantom{{\scriptstyle u}}\big\downarrow{\scriptstyle u}\\
#! Y & \stackrel{v}{\longrightarrow} & Q
#! \end{array}
#! ]]></Display>
#! </Alt>
#! <Alt Only="HTML noMathJax Text">The left square is the pullback with s e = t g and t a deflation. The right square is the pushout with j u = f v and v an inflation.</Alt>
#! @Subsection Pulling back a deflation
#! The exact kernel of $[e,-g]:B\oplus Y\to D$ has components $s,t$.
#! A pair $(a,b)$ with $ae=bg$ factors uniquely through this kernel.
#! This computes the universal map into $F$.
#! Pull the cover <C>e</C> back along itself, so $Y=R$ and $g=e$.
#! @InsertChunk PullBackCover
#!
#! @Subsection Pushing out an inflation
#! For $j:A\to B$ an inflation and $f:A\to Y$, the map
#! $(j,-f):A\to B\oplus Y$ is an inflation. Indeed it factors through the
#! split graph inclusion $(1,-f)$ followed by $j\oplus 1_Y$.
#! Its exact cokernel is the pushout. The two summand inclusions followed
#! by the cokernel projection give $u:B\to Q$ and $v:Y\to Q$.
#! Now push the kernel embedding <C>j</C> out along itself.
#! @InsertChunk PushOutKernel
#! For $c:B\to Z$ and $d:Y\to Z$ with $jc=fd$, the row $[c,d]$
#! annihilates $(j,-f)$. Its unique descent is
#! <C>UniversalMorphismFromExactPushout( j, f, c, d )</C>.
#!
#! @Subsection Transporting a conflation
#! Because $je=0$, the compatible maps $e$ and $0$ induce
#! $\bar e:Q\to D$. Dually the pullback gives $\bar j:A\to F$.
#! The two constructions preserve the unchanged end of the conflation.
#!
#! <Alt Not="HTML noMathJax Text">
#! <Display><![CDATA[
#! \begin{array}{ccccc}
#! A & \stackrel{j}{\longrightarrow} & B & \stackrel{e}{\longrightarrow} & D\\
#! {\scriptstyle f}\big\downarrow\phantom{{\scriptstyle f}} && \phantom{{\scriptstyle u}}\big\downarrow{\scriptstyle u} && \phantom{{\scriptstyle 1}}\big\downarrow{\scriptstyle 1}\\
#! Y & \stackrel{v}{\longrightarrow} & Q & \stackrel{\bar e}{\longrightarrow} & D
#! \end{array}\qquad \begin{array}{ccccc}
#! A & \stackrel{\bar j}{\longrightarrow} & F & \stackrel{t}{\longrightarrow} & Y\\
#! {\scriptstyle 1}\big\downarrow\phantom{{\scriptstyle 1}} && \phantom{{\scriptstyle s}}\big\downarrow{\scriptstyle s} && \phantom{{\scriptstyle g}}\big\downarrow{\scriptstyle g}\\
#! A & \stackrel{j}{\longrightarrow} & B & \stackrel{e}{\longrightarrow} & D
#! \end{array}
#! ]]></Display>
#! </Alt>
#! <Alt Only="HTML noMathJax Text">Pushing out changes the first term from A to Y, with D fixed. Pulling back changes the last term from D to Y, with A fixed.</Alt>
#! In both diagrams each row is a conflation. In particular a
#! conflation splits if its deflation has a section, or equivalently
#! if its inflation has a retraction. Indeed, given a section $s$ of
#! $e$, the difference $1_B-es$ factors through $j$ and induces a
#! retraction of $j$. The reverse argument is dual.
#!
#! @Subsection A lifting problem as a splitting problem
#! Let $g:Y\to D$ and form the pullback of $e$ along $g$. If
#! $b:Y\to B$ satisfies $be=g$, the universal property gives a
#! section $\sigma$ of $t$ with $\sigma s=b$. Conversely, any section
#! gives the lift $\sigma s$. Dually, a map $f:A\to Y$ extends across
#! $j$ precisely when the pushout inflation $v$ admits a retraction.
#!
#! <Alt Not="HTML noMathJax Text">
#! <Display><![CDATA[
#! \begin{array}{ccc}
#! Y & \stackrel{\sigma}{\longrightarrow} & F\\
#! {\scriptstyle 1}\big\downarrow\phantom{{\scriptstyle 1}} && \phantom{{\scriptstyle t}}\big\downarrow{\scriptstyle t}\\
#! Y & \stackrel{1}{\longrightarrow} & Y
#! \end{array}\qquad\qquad \begin{array}{ccc}
#! Y & \stackrel{v}{\longrightarrow} & Q\\
#! {\scriptstyle 1}\big\downarrow\phantom{{\scriptstyle 1}} && \phantom{{\scriptstyle \rho}}\big\downarrow{\scriptstyle \rho}\\
#! Y & \stackrel{1}{\longrightarrow} & Y
#! \end{array}
#! ]]></Display>
#! </Alt>
#! <Alt Only="HTML noMathJax Text">The section satisfies sigma t = 1. The retraction satisfies v rho = 1. The resulting lift is sigma s and the extension is u rho.</Alt>
#! In the second square the extension is $u\rho$, since
#! $ju\rho=fv\rho=f$. These two tests use only the selected
#! conflations and the universal squares.
