# SPDX-License-Identifier: GPL-2.0-or-later

#! @Chapter Freyd and Adelman categories as stable quotients
#! @Section Recovering the Freyd category from squares
#! Let $\mathcal C$ be additive and write $\mathcal S$ for the split
#! epimorphisms, viewed as objects of the arrow category. We will identify
#! the Freyd category with the quotient
#! $$\mathrm{Arr}(\mathcal C)/[\mathcal S]\simeq\mathcal A(\mathcal C).$$
#! Here $[\mathcal S]$ consists of maps factoring through objects of
#! $\mathcal S$. A map from $a:R\to M$ to $b:S\to N$ is a commutative
#! square. The horizontal arrows are the presentations.
#! <Alt Not="HTML noMathJax Text">
#! <Display><![CDATA[
#! \begin{array}{ccc}
#! R & \stackrel{a}{\longrightarrow} & M \\
#! {\scriptstyle u}\big\downarrow\phantom{{\scriptstyle u}} && \phantom{{\scriptstyle v}}\big\downarrow{\scriptstyle v}\\
#! S & \stackrel{b}{\longrightarrow} & N
#! \end{array}
#! \qquad ub=av .
#! ]]></Display>
#! </Alt>
#! <Alt Only="HTML noMathJax Text">The square has horizontal arrows a and b and vertical arrows u and v, with ub = av.</Alt>
#! The Freyd category has the same presentations as objects. A
#! morphism is represented by $v$ admitting such a witness $u$.
#! The comparison functor keeps $v$ and uses $u$ as a witness. In the
#! Freyd category the class vanishes exactly when $v=wb$ for some
#! $w:M\to S$. If the square factors through a split epimorphism, a
#! section of that epimorphism gives such a $w$. The following diagrams
#! prove the converse. In each diagram the composite of the two vertical
#! maps in each column is the corresponding component of the original map.
#!
#! @Subsection The colifting construction in the thesis
#! Following Corollary 2.65 of the thesis, insert the split epimorphism $[a,1_M]$ as the middle row.
#! The upper square is the chosen left approximation of $a$.
#! <Alt Not="HTML noMathJax Text">
#! <Display><![CDATA[
#! \begin{array}{ccc}
#! R & \stackrel{a}{\longrightarrow} & M\\
#! {\scriptstyle\iota_R}\big\downarrow\phantom{{\scriptstyle\iota_R}} && \phantom{{\scriptstyle 1_M}}\big\downarrow{\scriptstyle 1_M}\\
#! R\oplus M & \stackrel{[a,1_M]}{\longrightarrow} & M\\
#! {\scriptstyle [u,w]}\big\downarrow\phantom{{\scriptstyle [u,w]}} && \phantom{{\scriptstyle v}}\big\downarrow{\scriptstyle v}\\
#! S & \stackrel{b}{\longrightarrow} & N
#! \end{array}
#! ]]></Display>
#! </Alt>
#! <Alt Only="HTML noMathJax Text">The vertical pairs are (ι_R, 1_M) and ([u,w], v). The middle row is [a,1_M] from R ⊕ M to M.</Alt>
#! The lower square commutes exactly when $[ub,wb]=[av,v]$. Its first
#! component is given, and the second is the Freyd zero test. When $b$
#! splits, a section $s$ gives $w=vs$, proving the approximation property.
#! This construction uses only biproducts.
#!
#! @Subsection A lifting construction using weak kernels
#! A weak kernel $k:K\to S$ of $b$ satisfies $kb=0$ and every map
#! annihilated by $b$ factors through $k$, possibly in several ways. The lower square is the right
#! approximation of $b$. In block displays, columns index source summands
#! and rows index target summands. Thus $(p,q)$ denotes a column into a
#! direct sum and $[p,q]$ a row out of it. Composites of the entries
#! are read in path order, just as for single arrows.
#! <Alt Not="HTML noMathJax Text">
#! <Display><![CDATA[
#! \begin{array}{ccc}
#! R & \stackrel{a}{\longrightarrow} & M\\
#! {\scriptstyle (aw,t)}\big\downarrow\phantom{{\scriptstyle (aw,t)}} && \phantom{{\scriptstyle w}}\big\downarrow{\scriptstyle w}\\
#! S\oplus K & \stackrel{\pi_S}{\longrightarrow} & S\\
#! {\scriptstyle [1_S,k]}\big\downarrow\phantom{{\scriptstyle [1_S,k]}} && \phantom{{\scriptstyle b}}\big\downarrow{\scriptstyle b}\\
#! S & \stackrel{b}{\longrightarrow} & N
#! \end{array}
#! ]]></Display>
#! </Alt>
#! <Alt Only="HTML noMathJax Text">The vertical pairs are ((aw,t), w) and ([1_S,k], b). The middle row is the projection from S ⊕ K to S.</Alt>
#! Given $wb=v$, the equation $(u-aw)b=0$ yields $t:R\to K$ with
#! $tk=u-aw$. Uniqueness of $t$ is unnecessary. Thus the left composite is $aw+tk=u$. If $a$ has a
#! section $s$, take $w=su$. This proves the right approximation property.
#!
#! Every Freyd morphism admits a square representative by definition.
#! Two choices of $u$ for the same $v$ differ by a square with zero
#! right component. More generally the calculation above identifies the
#! kernel ideal of the comparison functor with $[\mathcal S]$. Since every
#! presentation is an arrow, this proves the claimed equivalence.
#!
#! @Subsection Two presentations of the same vector space
#! Start the session in <F>examples/Freyd.g</F> with
#! the category <C>V</C> of finite-dimensional rational vector spaces.
#! Let $U=\mathbf Q$ and take
#! $$a=\mathrm{diag}(1,0):U^2\to U^2,
#! \qquad z=0:U\to U.$$
#! The cokernel of $a$ is the second coordinate line. The cokernel of
#! $z$ is $U$ itself. We will exhibit an isomorphism between the two
#! presentations in the Freyd category and compute it again in each
#! stable model.
#! @InsertChunk FreydPresentation
#! Write $\pi_2:U^2\to U$ and $\iota_2:U\to U^2$ for the second
#! projection and inclusion. They represent Freyd morphisms
#! $\alpha:A\to B$ and $\beta:B\to A$ since $a\pi_2=0$ and $z\iota_2=0$.
#! In our composition order $\iota_2\pi_2=1_U$ and
#! $1_{U^2}-\pi_2\iota_2=a$. The latter difference factors through
#! the relation $a$ of $A$, so $\alpha\beta=1_A$ in the Freyd category.
#! @InsertChunk FreydClassicalMaps
#!
#! @Subsection A nonzero square that becomes zero
#! <C>FreydPresentationCategory( V )</C> constructs the arrow category
#! $\mathrm{Arr}(V)$ before taking the quotient. Its objects are arrows
#! in <C>V</C> and its morphisms are commutative squares. CAP represents
#! the objects as presheaves on a single generating arrow. The function
#! <C>asArrow</C> below supplies the two vertex values and the arrow value.
#!
#! Write <C>Xa</C> and <C>Xz</C> for the arrows $a$ and $z$. Compare
#! the endomorphism $f=(1_{U^2},a)$ of <C>Xa</C> with its identity $g$.
#! The square for $f$ commutes because $a^2=a$.
#! <Alt Not="HTML noMathJax Text">
#! <Display><![CDATA[
#! \begin{array}{ccc}
#! U^2 & \stackrel{a}{\longrightarrow} & U^2\\
#! {\scriptstyle 1}\big\downarrow && \big\downarrow{\scriptstyle a}\\
#! U^2 & \stackrel{a}{\longrightarrow} & U^2
#! \end{array}
#! \qquad\qquad
#! \begin{array}{ccc}
#! U^2 & \stackrel{a}{\longrightarrow} & U^2\\
#! {\scriptstyle 1}\big\downarrow && \big\downarrow{\scriptstyle 1}\\
#! U^2 & \stackrel{a}{\longrightarrow} & U^2
#! \end{array}
#! ]]></Display>
#! </Alt>
#! <Alt Only="HTML noMathJax Text">Both squares have a in both rows. Their columns are (1,a) for f and (1,1) for g.</Alt>
#! @InsertChunk FreydArrowCategory
#! The right component of $f$ represents zero in the Freyd category
#! because $a=1_{U^2}a$. Compute the two factorizations of the whole
#! square in <C>C</C>. For the right approximation $p$ and the left
#! approximation $i$, the witnesses satisfy $lp=f=ih$.
#! @InsertChunk FreydFactorizations
#!
#! @Subsection Comparing the two stable quotients
#! The default construction uses colifting. The lifting construction also
#! requires weak kernels, which are available here. Both quotients have
#! the same ambient category <C>C</C>. In each quotient check that $f$
#! vanishes, $g$ survives and $g+f$ represents $g$. The endomorphism space
#! of the resulting object has dimension one, as expected for a line.
#! @InsertChunk FreydStableClasses
#!
#! @Subsection An isomorphism in both stable models
#! Represent $\alpha$ and $\beta$ by the squares $b=(0,\pi_2)$ and
#! $c=(0,\iota_2)$, respectively. Read the diagram from top to bottom.
#! <Alt Not="HTML noMathJax Text">
#! <Display><![CDATA[
#! \begin{array}{ccc}
#! U^2 & \stackrel{a}{\longrightarrow} & U^2\\
#! {\scriptstyle 0}\big\downarrow && \big\downarrow{\scriptstyle \pi_2}\\
#! U & \stackrel{z}{\longrightarrow} & U\\
#! {\scriptstyle 0}\big\downarrow && \big\downarrow{\scriptstyle \iota_2}\\
#! U^2 & \stackrel{a}{\longrightarrow} & U^2
#! \end{array}
#! ]]></Display>
#! </Alt>
#! <Alt Only="HTML noMathJax Text">The three rows are a, z and a. The two squares have components (0,pi_2) and (0,iota_2).</Alt>
#! The composite $bc$ differs from $g$ by exactly the square $f$ above.
#! In the other order, $cb=(0,1_U)$ differs from the identity of
#! <C>Xz</C> by $(1_U,0)$. Both differences vanish in the quotient.
#! @InsertChunk FreydStableIsomorphism
#! The comparison functor keeps the right component of a square. Compare
#! its values on $b$ and $c$ with the independently constructed Freyd
#! morphisms $\alpha$ and $\beta$. The inverse functor <C>G</C> uses
#! <C>MorphismWitness</C> to fill in the left component. Its choice may
#! differ from ours, so we compare the resulting stable classes.
#! @InsertChunk FreydRoundTrip
#! The test <F>tst/Freyd.tst</F> also checks compatibility with
#! composition and with the approximation operations in the opposite category.
#!
#! @Section Recovering the Adelman category from composable pairs
#! Let $\mathcal D$ be the category of diagrams of shape
#! $1\to 2\to 3$ in an additive category $\mathcal C$. A morphism
#! $f=(u,v,w):X\to Y$ consists of two commutative squares.
#! <Alt Not="HTML noMathJax Text">
#! <Display><![CDATA[
#! \begin{array}{ccccc}
#! R & \stackrel{a}{\longrightarrow} & M & \stackrel{b}{\longrightarrow} & N\\
#! {\scriptstyle u}\big\downarrow\phantom{{\scriptstyle u}} && \phantom{{\scriptstyle v}}\big\downarrow{\scriptstyle v} && \phantom{{\scriptstyle w}}\big\downarrow{\scriptstyle w}\\
#! R' & \stackrel{c}{\longrightarrow} & M' & \stackrel{d}{\longrightarrow} & N'
#! \end{array}
#! \qquad
#! \begin{array}{l}uc=av,\\vd=bw.\end{array}
#! ]]></Display>
#! </Alt>
#! <Alt Only="HTML noMathJax Text">The rows are X = (R → M → N) and Y = (R′ → M′ → N′), with arrows (a,b) and (c,d). The vertical maps satisfy uc = av and vd = bw.</Alt>
#! The composites $ab$ and $cd$ may be nonzero. In the Adelman category these pairs are objects and a morphism
#! is represented by a middle map admitting both witnesses. The comparison
#! functor retains $v$ and regards $u,w$ as witnesses. Its zero criterion is
#! $$v=xc+by,\qquad x:M\to R',\quad y:N\to M'.$$
#! The two terms have different meanings. The first factors through the
#! relation of the target and the second through the corelation of the
#! source. In particular a sum can vanish in the quotient even if neither
#! factorization alone is possible for $v$.
#!
#! Let $\mathcal N$ consist of diagrams whose identity satisfies this
#! criterion. For $X$ this means $1_M=\alpha a+b\beta$ for some
#! $\alpha:M\to R$ and $\beta:N\to M$. The criterion defines an additive
#! ideal by commutativity of the two squares, so every map through
#! $\mathcal N$ satisfies it. We prove the converse in two ways. Either
#! construction gives
#! $$\mathcal D/[\mathcal N]\simeq\mathrm{Adel}(\mathcal C).$$
#! Read each diagram from top to bottom. The middle row is an object of
#! $\mathcal N$ and the vertical composites recover $u,v,w$. In the
#! formulas below $(p,q)$ denotes a column and $[p,q]$ a row.
#!
#! @Subsection Left approximation
#! Choose the middle row $Q_X$ and the top two squares using only $X$.
#! For a decomposition $v=xc+by$, the bottom two squares give an extension
#! of $f$ across the left approximation $X\to Q_X$.
#! <Alt Not="HTML noMathJax Text">
#! <Display><![CDATA[
#! \begin{array}{ccccc}
#! R & \stackrel{a}{\longrightarrow} & M & \stackrel{b}{\longrightarrow} & N\\
#! {\scriptstyle (1,0)}\big\downarrow\phantom{{\scriptstyle (1,0)}} && \phantom{{\scriptstyle (1,b)}}\big\downarrow{\scriptstyle (1,b)} && \phantom{{\scriptstyle (1,1)}}\big\downarrow{\scriptstyle (1,1)}\\
#! R\oplus M & \stackrel{r}{\longrightarrow} & M\oplus N & \stackrel{s}{\longrightarrow} & N\oplus N\\
#! {\scriptstyle [u,x]}\big\downarrow\phantom{{\scriptstyle [u,x]}} && \phantom{{\scriptstyle [xc,y]}}\big\downarrow{\scriptstyle [xc,y]} && \phantom{{\scriptstyle [w-yd,yd]}}\big\downarrow{\scriptstyle [w-yd,yd]}\\
#! R' & \stackrel{c}{\longrightarrow} & M' & \stackrel{d}{\longrightarrow} & N'
#! \end{array}
#! ]]></Display>
#! </Alt>
#! <Alt Only="HTML noMathJax Text">The middle row is R ⊕ M → M ⊕ N → N ⊕ N. The upper components are (1,0), (1,b), (1,1). The lower components are [u,x], [xc,y], [w−yd,yd].</Alt>
#! <Alt Not="HTML noMathJax Text">
#! <Display><![CDATA[
#! r=\left(\begin{array}{cc}a&1\\ab&0\end{array}\right),
#! \qquad s=\left(\begin{array}{cc}b&0\\0&1\end{array}\right).
#! ]]></Display>
#! </Alt>
#! <Alt Only="HTML noMathJax Text">The map r sends (h,m) to (a(h)+m,b(a(h))) and s sends (m,n) to (b(m),n).</Alt>
#! The first summand of $M\oplus N$ is the image of the second column
#! of $r$, while the second summand is preserved by $s$. Thus the two
#! summand projections followed by their inclusions express the middle
#! identity as a sum through $r$ and $s$, so $Q_X$ belongs to $\mathcal N$.
#!
#! For the bottom left square, $r[xc,y]=[av,xc]=[u,x]c$. For the bottom
#! right square the key equality is
#! $$b(w-yd)=vd-byd=xcd.$$
#! This explains the two copies of $N$. The first records $w-yd$ and
#! the second records $yd$. Their sum recovers $w$, even when $xcd$
#! is nonzero. Every map into an object of $\mathcal N$ satisfies the
#! zero criterion and therefore extends across this approximation.
#!
#! @Subsection Right approximation
#! Dually, the bottom two squares depend only on $Y$. The upper squares
#! give a lift of $f$ along the right approximation $P_Y\to Y$.
#! <Alt Not="HTML noMathJax Text">
#! <Display><![CDATA[
#! \begin{array}{ccccc}
#! R & \stackrel{a}{\longrightarrow} & M & \stackrel{b}{\longrightarrow} & N\\
#! {\scriptstyle (ax,u-ax)}\big\downarrow\phantom{{\scriptstyle (ax,u-ax)}} && \phantom{{\scriptstyle (x,by)}}\big\downarrow{\scriptstyle (x,by)} && \phantom{{\scriptstyle (w,y)}}\big\downarrow{\scriptstyle (w,y)}\\
#! R'\oplus R' & \stackrel{p}{\longrightarrow} & R'\oplus M' & \stackrel{q}{\longrightarrow} & N'\oplus M'\\
#! {\scriptstyle [1,1]}\big\downarrow\phantom{{\scriptstyle [1,1]}} && \phantom{{\scriptstyle [c,1]}}\big\downarrow{\scriptstyle [c,1]} && \phantom{{\scriptstyle [1,0]}}\big\downarrow{\scriptstyle [1,0]}\\
#! R' & \stackrel{c}{\longrightarrow} & M' & \stackrel{d}{\longrightarrow} & N'
#! \end{array}
#! ]]></Display>
#! </Alt>
#! <Alt Only="HTML noMathJax Text">The middle row is R′ ⊕ R′ → R′ ⊕ M′ → N′ ⊕ M′. The upper components are (ax,u−ax), (x,by), (w,y). The lower components are [1,1], [c,1], [1,0].</Alt>
#! <Alt Not="HTML noMathJax Text">
#! <Display><![CDATA[
#! p=\left(\begin{array}{cc}1&0\\0&c\end{array}\right),
#! \qquad q=\left(\begin{array}{cc}cd&d\\0&1\end{array}\right).
#! ]]></Display>
#! </Alt>
#! <Alt Only="HTML noMathJax Text">The map p sends (h,j) to (h,c(j)) and q sends (h,m) to (d(c(h)+m),m).</Alt>
#! The first column of $p$ and the second row of $q$ exhibit the
#! decomposition of the middle identity, so $P_Y$ belongs to $\mathcal N$.
#! The top left square uses $(u-ax)c=aby$ and the top right uses
#! $(xc+by)d=bw$. The vertical composites are $u$, $xc+by=v$ and $w$.
#! In particular, every map from an object of $\mathcal N$ lifts.
#!
#! @Subsection Why the comparison is an equivalence
#! Every Adelman object is a composable pair. A representative $v$ of an
#! Adelman morphism admits witnesses $u,w$ by definition. Choosing them
#! gives a lift to a diagram morphism. Two choices differ by a map with
#! middle component zero. More generally, the diagrams above show that
#! two representatives give the same stable map exactly when their
#! difference satisfies the Adelman zero criterion. This proves fullness
#! and faithfulness on the quotient. Both constructions use only biproducts.
#!
#! @Subsection Using the Adelman comparison functors
#! The analogue of the arrow category here is
#! <C>AdelmanPresentationCategory( V )</C>. Its objects are composable
#! pairs in <C>V</C> and its morphisms are pairs of adjacent commutative
#! squares. The quotient identifies two parallel ladders
#! when their middle maps differ by a sum $xc+by$.
#!
#! The computations in <F>examples/Adelman.g</F> use rational vector spaces.
#! @InsertChunk AdelmanRoundTrip
#! The default is colifting. Pass <C>"lifting"</C> as a second
#! argument for the right approximation. Both use
#! <C>AdelmanPresentationCategory( V )</C>. As for Freyd presentations,
#! the diagram category must support the corresponding factorization
#! tests. The functor <C>H</C> retains the middle map. Its inverse
#! uses <C>RelationWitness</C> and <C>CorelationWitness</C> to fill in the
#! outer components. Different choices give the same stable class because
#! their difference has zero middle map.
#!
#! @Subsection A sum of two factorizations
#! @InsertChunk AdelmanIdeal
#!
#! The tests in <F>tst/Adelman.tst</F> also cover a nonzero
#! composite and a morphism with only its outer components nonzero.
#!
#! A further test uses the regular module over the dual numbers, with $x$
#! acting by multiplication. Both $(1,x)$ and $(x,1)$ are zero objects in
#! the quotient because one adjacent map is the identity. Their composite
#! is $x\ne 0$. This detects the error of requiring $b(w-yd)=0$ or
#! $(u-ax)c=0$ in the two constructions.
#!
#! @Section Testing the two equivalences with free presentations
#! We can test the constructions without choosing numerical matrices.
#! For each quiver below, form the rational linear path category modulo
#! the displayed relations, apply <C>AlgebroidFromDataTables</C>, and
#! work in its <C>AdditiveClosure</C>. Both quivers are acyclic. The
#! diagonal arrows are generators, so we know the intended witnesses
#! before invoking a solver. Only the horizontal and vertical arrows
#! form the diagram morphism.
#!
#! @Subsection A free Freyd square
#! <Alt Not="HTML noMathJax Text">
#! <Display><![CDATA[
#! \begin{array}{ccc}
#! R & \stackrel{a}{\longrightarrow} & M\\
#! {\scriptstyle u}\big\downarrow\phantom{{\scriptstyle u}} &
#! \swarrow{\scriptstyle w} & \phantom{{\scriptstyle v}}\big\downarrow{\scriptstyle v}\\
#! S & \stackrel{b}{\longrightarrow} & N
#! \end{array}
#! \qquad ub=av,\qquad v=wb .
#! ]]></Display>
#! </Alt>
#! <Alt Only="HTML noMathJax Text">The square has rows a and b, columns u and v, and diagonal w from M to S. Impose ub = av and v = wb.</Alt>
#! The commuting square gives a Freyd morphism, and the diagonal kills
#! it. Crucially, $u-aw$ is nonzero even though $(u-aw)b=0$. This forces
#! the right approximation to account for a nontrivial weak kernel term.
#! Write the paths in traversal order. We now use <C>V</C> for the
#! additive closure of this presentation. First check $v=wb$ in <C>V</C>.
#! @InsertChunk FreeFreydWitness
#!
#! @Subsection The Freyd morphism in the three quotients
#! The map $v:M\to N$ is nonzero in <C>V</C>. As a morphism from the
#! presentation $a$ to the presentation $b$, it represents zero in the
#! Freyd category. Test both statements and recover the diagonal $w$.
#! @InsertChunk FreeFreydMorphism
#! For the stable models the input is the entire commutative square
#! $(u,v)$. Construct it independently in the arrow category and check
#! that it is well defined and nonzero there.
#! @InsertChunk FreeFreydSquare
#! Pass the square to the colifting quotient <C>Sc</C> and the lifting
#! quotient <C>Sl</C>. The first pair of answers tests vanishing in the
#! two quotients. The second checks that both comparison functors send
#! the stable class to the Freyd morphism constructed above.
#! @InsertChunk FreeFreydQuotients
#!
#! @Subsection A free Adelman diagram
#! <Alt Not="HTML noMathJax Text">
#! <Display><![CDATA[
#! \begin{array}{ccccc}
#! R & \stackrel{a}{\longrightarrow} & M & \stackrel{b}{\longrightarrow} & N\\
#! {\scriptstyle u}\big\downarrow\phantom{{\scriptstyle u}} &
#! \swarrow{\scriptstyle x} & \big\downarrow{\scriptstyle v} &
#! \swarrow{\scriptstyle y} & \phantom{{\scriptstyle w}}\big\downarrow{\scriptstyle w}\\
#! S & \stackrel{c}{\longrightarrow} & T & \stackrel{d}{\longrightarrow} & P
#! \end{array}
#! ]]></Display>
#! </Alt>
#! <Alt Only="HTML noMathJax Text">The rows are (a,b) and (c,d), the columns u,v,w and the diagonals x from M to S and y from N to T.</Alt>
#! Impose the two commutativity relations and one witness equation
#! $$uc=av,\qquad vd=bw,\qquad v=xc+by.$$
#! The paths $xc$ and $by$ remain linearly independent. In particular,
#! $v$ neither lifts along $c$ nor extends across $b$ alone.
#! Both $ab$ and $cd$ remain nonzero.
#!
#! @Subsection Checking the two witness terms
#! Using the same field <C>k</C>, construct the second quotient and
#! test the middle map before passing to the Adelman category.
#! @InsertChunk FreeAdelmanWitness
#! The two negative answers rule out the individual factorizations.
#! The last test verifies $v=xc+by$ in <C>V</C>.
#!
#! @Subsection The Adelman morphism in the three quotients
#! Use $v$ as the middle map from $(a,b)$ to $(c,d)$. The first test
#! compares $v$ in <C>V</C> with its class in the Adelman category.
#! Then recover both diagonals from the Adelman morphism.
#! @InsertChunk FreeAdelmanMorphism
#! For the stable models, the representative is the ladder $(u,v,w)$
#! between the two rows. The diagonals $x,y$ are witnesses and are
#! not components of this morphism. Check the ladder before quotienting.
#! @InsertChunk FreeAdelmanLadder
#! Now form both stable categories for this new <C>V</C>. Test the two
#! classes directly, then compare their images with <C>adelman</C>.
#! @InsertChunk FreeAdelmanQuotients
#! The square and the ladder are nonzero as diagrams. In each case,
#! the corresponding morphism vanishes in the classical category and
#! in both stable models.
#!
#! What if we impose only the commutativity relations? The script
#! <F>tst/FreePresentations.tst</F> omits $v=wb$ in the Freyd
#! example and $v=xc+by$ in the Adelman example. Both diagrams still
#! commute, but their classes now survive in all three quotients.
#!
#! @Section Graded rows over an exterior algebra
#! What happens to multiplication by an exterior generator when we
#! pass to a cokernel? We compute two maps between the same graded
#! modules, first in the Freyd category and then in its two stable
#! models. The script <F>examples/ExteriorAlgebra.g</F> requires
#! Singular and the &GAP; package <Package>IO</Package>.
#!
#! @Subsection Two maps between shifted presentations
#! Let $\Lambda=\bigwedge_{\mathbf Q}(e,f)$ with both generators in
#! degree $-1$. We construct it as the Koszul dual of the standard
#! graded polynomial ring $\mathbf Q[x,y]$. Write $P_i$ for the
#! rank-one graded row with shift $i$. Right multiplication by $e$
#! and $f$ gives degree-zero maps $e_i,f_i:P_{i+1}\to P_i$.
#! @InsertChunk ExteriorRows
#! Put $M_i=\mathrm{coker}(e_i)$. Thus $M_i$ is a shift of the
#! graded left module $\Lambda/\Lambda e$. To see why both $e_0$
#! and $f_0$ induce maps $M_1\to M_0$, consider the squares
#! <Alt Not="HTML noMathJax Text">
#! <Display><![CDATA[
#! \begin{array}{ccc}
#! P_2 & \stackrel{e_1}{\longrightarrow} & P_1\\
#! {\scriptstyle 0}\big\downarrow\phantom{{\scriptstyle 0}} && \phantom{{\scriptstyle e_0}}\big\downarrow{\scriptstyle e_0}\\
#! P_1 & \stackrel{e_0}{\longrightarrow} & P_0
#! \end{array}
#! \qquad\qquad
#! \begin{array}{ccc}
#! P_2 & \stackrel{e_1}{\longrightarrow} & P_1\\
#! {\scriptstyle -f_1}\big\downarrow\phantom{{\scriptstyle -f_1}} && \phantom{{\scriptstyle f_0}}\big\downarrow{\scriptstyle f_0}\\
#! P_1 & \stackrel{e_0}{\longrightarrow} & P_0 .
#! \end{array}
#! ]]></Display>
#! </Alt>
#! <Alt Only="HTML noMathJax Text">Both squares go from the presentation e₁ to e₀. Their vertical pairs are (0,e₀) and (−f₁,f₀).</Alt>
#! The first square commutes because $e^2=0$. In the second,
#! $e_1 f_0=-f_1 e_0$ because $ef=-fe$. The minus sign matters
#! since $ef$ is nonzero over $\mathbf Q$.
#! @InsertChunk ExteriorRelations
#! The Freyd category of graded rows is the category of finitely
#! presented graded left $\Lambda$-modules. Let $\alpha$ and $\beta$
#! be the maps represented by $e_0$ and $f_0$, respectively.
#! The first sends the class of $1$ to the class of $e$, which is
#! zero in $M_0$. The second sends it to the class of $f$, which
#! is nonzero since $f\notin\Lambda e$.
#! @InsertChunk ExteriorFreydMaps
#!
#! @Subsection The first syzygy
#! Before taking the quotient of the target, the same $e_0$ induces
#! a monomorphism $i:M_1\to P_0$. Indeed, an element of $\Lambda$
#! is killed by right multiplication by $e$ exactly when it belongs
#! to $\Lambda e$. Thus $\ker(e_0)=\mathrm{im}(e_1)$, giving the
#! short exact sequence
#! $$0\longrightarrow M_1\stackrel{i}{\longrightarrow}P_0
#! \stackrel{p}{\longrightarrow}M_0\longrightarrow 0.$$
#! In particular $ip=\alpha$. We check that the induced map
#! $M_1\to\ker(p)$ is an isomorphism.
#! @InsertChunk ExteriorSyzygy
#! The first syzygy of $M_0$ is therefore a grading shift of $M_0$.
#! Repeating the calculation gives a graded free resolution with
#! multiplication by $e$ at every step.
#!
#! @Subsection The two squares in the stable models
#! Return to the category of arrows between graded rows. Its objects
#! <C>X1</C> and <C>X0</C> are the presentations $e_1$ and $e_0$.
#! Both squares are nonzero here.
#! @InsertChunk ExteriorSquares
#! For the first square the right component factors through the
#! target relation as $e_0=1_{P_1}e_0$. In the lifting construction
#! the remaining difference is $0-e_1$, which factors through a
#! weak kernel of $e_0$. We check that the intermediate arrows are
#! split epimorphisms and that the two factorizations recover the
#! original square.
#! @InsertChunk ExteriorWitnesses
#! In both stable models we divide out the ideal of squares that
#! factor through split epimorphisms. Only the first square becomes zero.
#! The comparison functors send the two classes to $\alpha$ and
#! $\beta$ in the Freyd category.
#! @InsertChunk ExteriorStableModels
