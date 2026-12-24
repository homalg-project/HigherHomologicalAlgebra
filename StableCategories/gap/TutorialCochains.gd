# SPDX-License-Identifier: GPL-2.0-or-later

#! @Chapter Bounded cochain complexes
#! @Section The degreewise split exact structure
#! We illustrate Theorem 3.29 of the thesis and then compare the
#! triangles computed in the two models.
#! A bounded cochain complex $T$ has maps $d^n:T^n\to T^{n+1}$ with
#! $d^n d^{n+1}=0$, and only finitely many nonzero terms. A cochain map
#! commutes with all differentials. We take conflations to be sequences
#! of cochain maps that split in every degree. For each adjacent pair
#! of degrees this gives a diagram with split rows.
#!
#! <Alt Not="HTML noMathJax Text">
#! <Display><![CDATA[
#! \begin{array}{ccccc}
#! X^n & \stackrel{i^n}{\longrightarrow} & Y^n & \stackrel{p^n}{\longrightarrow} & Z^n\\
#! {\scriptstyle d_X^n}\big\downarrow\phantom{{\scriptstyle d_X^n}} && \phantom{{\scriptstyle d_Y^n}}\big\downarrow{\scriptstyle d_Y^n} && \phantom{{\scriptstyle d_Z^n}}\big\downarrow{\scriptstyle d_Z^n}\\
#! X^{n+1} & \stackrel{i^{n+1}}{\longrightarrow} & Y^{n+1} & \stackrel{p^{n+1}}{\longrightarrow} & Z^{n+1}
#! \end{array}
#! ]]></Display>
#! </Alt>
#! <Alt Only="HTML noMathJax Text">The rows are split conflations in the base category. The vertical maps are the differentials.</Alt>
#! The splittings need not commute with the differentials. The
#! homotopy category identifies two maps if their difference is a
#! boundary $d_X h+h d_Y$ for a family $h^n:X^n\to Y^{n-1}$. A complex is
#! contractible if its identity is a boundary.
#!
#! @Section Contractible approximations
#! Use finite bounds and a base for which the component split tests and
#! the required kernels, cokernels and lifts of complexes are computable.
#! For a complex $T$, the chosen contractible complexes are
#! $I(T)^n=T^{n+1}\oplus T^n$ and $P(T)^n=T^n\oplus T^{n-1}$.
#! Both differentials send $(a,b)$ to $(0,a)$. The inflation is
#! $t\mapsto(d^n(t),t)$ and the deflation is $(a,b)\mapsto a+d^{n-1}(b)$.
#!
#! <Alt Not="HTML noMathJax Text">
#! <Display><![CDATA[
#! \begin{array}{ccccc}
#! P(T)^n & \stackrel{p^n}{\longrightarrow} & T^n & \stackrel{i^n}{\longrightarrow} & I(T)^n\\
#! {\scriptstyle d_P^n}\big\downarrow\phantom{{\scriptstyle d_P^n}} && \phantom{{\scriptstyle d_T^n}}\big\downarrow{\scriptstyle d_T^n} && \phantom{{\scriptstyle d_I^n}}\big\downarrow{\scriptstyle d_I^n}\\
#! P(T)^{n+1} & \stackrel{p^{n+1}}{\longrightarrow} & T^{n+1} & \stackrel{i^{n+1}}{\longrightarrow} & I(T)^{n+1}
#! \end{array}
#! ]]></Display>
#! </Alt>
#! <Alt Only="HTML noMathJax Text">The contractible approximations are cochain maps. Project to T on the left and include T on the right.</Alt>
#! Each $p^n$ has the section $a\mapsto(a,0)$ and each $i^n$ has
#! the retraction $(a,b)\mapsto b$. The homotopy $(a,b)\mapsto(b,0)$
#! contracts both approximations. A map out of $P(T)$ is determined by
#! its values on the first summands and a map into $I(T)$ by its
#! components in the second summands. These components lift or extend
#! using degreewise splittings. Thus $P(T)$ is projective and $I(T)$
#! is injective. Writing $B^n=T^{n-1}$ with differential $-d_T^{n-1}$ gives
#! $P(T)=I(B)$ on terms and differentials. Consequently both types are projective-injective. Their retracts give
#! all projectives and all injectives.
#!
#! Loading both StableCategories and ComplexesCategories makes
#! <C>AddDegreewiseSplitExactStructure</C> available. On a fresh base category
#! <C>C</C>, construct its cochain category before the homotopy category,
#! since the first call caches the result.
#! In <F>examples/Cochains.g</F> take <C>C</C> to be the
#! category of modules over the dual numbers. Loading HomotopyCategories
#! also loads ComplexesCategories.
#! @InsertChunk CochainCategories
#!
#! @Subsection A map invisible on cohomology
#! Let $M$ be the simple module and $P$ the regular module over the dual
#! numbers. Composing a projection onto $M$ with an inclusion of $M$ into
#! $P$ gives multiplication by $x$ up to a nonzero scalar. Form the
#! two-term complex $T=(P\to P)$ in degrees zero and one.
#! @InsertChunk TwoTermComplex
#! The map $f=(x,x)$ is a boundary with $h^1=1_P$. It factors through both
#! contractible approximations. The map $g=(x,0)$ acts trivially on cohomology
#! but cannot be a boundary, since multiplication by $x$ commutes with every
#! endomorphism of $P$. The endomorphism space has dimension three before
#! quotienting and dimension two in both quotients. The script
#! <F>tst/BoundedCochains.tst</F> also verifies the homotopies and
#! the comparison of cones.
#!
#! @Section From the pushout to the mapping cone
#! Use the signed shift $T[1]^n=T^{n+1}$ with differential $-d^{n+1}$.
#! For a cochain map $g:T\to T$, order the terms of its mapping cone as
#! $T^{n+1}\oplus T^n$ with differential
#! $(a,y)\mapsto(-d^{n+1}(a),g^{n+1}(a)+d^n(y))$.
#! Write $\sigma:\Sigma T\to T[1]$ for the comparison. The map
#! $(a,b)\mapsto a-d^n(b)$ identifies the cokernel of the inflation
#! with the signed shift. Together with the identity on the target of $g$,
#! it induces an isomorphism $U$ from the exact pushout to the mapping cone by
#! $((a,b),y)\mapsto(a-d^n(b),g^n(b)+y)$. The example verifies both triangle
#! squares as equalities of cochain maps.
#!
#! <Alt Not="HTML noMathJax Text">
#! <Display><![CDATA[
#! \begin{array}{ccccc}
#! T & \stackrel{j_g}{\longrightarrow} & C(g) & \stackrel{q_g}{\longrightarrow} & \Sigma T\\
#! {\scriptstyle 1}\big\downarrow\phantom{{\scriptstyle 1}} && \phantom{{\scriptstyle U}}\big\downarrow{\scriptstyle U} && \phantom{{\scriptstyle \sigma}}\big\downarrow{\scriptstyle \sigma}\\
#! T & \stackrel{j}{\longrightarrow} & \mathrm{Cone}(g) & \stackrel{q}{\longrightarrow} & T[1]
#! \end{array}
#! ]]></Display>
#! </Alt>
#! <Alt Only="HTML noMathJax Text">The comparison U takes the pushout to the mapping cone. It fixes the target and induces the signed shift comparison sigma.</Alt>
#! Here $j(y)=(0,y)$ and $q(a,y)=a$. The formula for $U$ is well
#! defined because the two descriptions of a point in the pushout,
#! via $i_T(t)$ and via $g(t)$, both give $(0,g(t))$. An inverse sends
#! $(a,y)$ to the class of $((a,0),y)$.
#!
#! @Section The triangulated equivalence
#! With $S$ and $K$ constructed above, the following CAP functors act by
#! keeping the underlying cochain complexes and cochain maps.
#! @InsertChunk CochainEquivalence
#!
#! A map through a contractible complex is null-homotopic. Conversely,
#! given $f^n=d_X^n h^{n+1}+h^n d_Y^{n-1}$, the maps
#! $(a,b)\mapsto h^{n+1}(a)+d_Y^{n-1}(h^n(b))$
#! define a cochain map from $I(X)$ to $Y$ extending $f$ along the
#! inflation of $X$. Thus both quotients identify exactly the same maps,
#! so the functors are mutually inverse.
#!
#! The component $\eta_X:F(\Sigma X)\to F(X)[1]$ is induced by
#! $r_X^n(a,b)=a-d_X^n(b)$. It is natural because a cochain map commutes
#! with the differentials. The reverse comparison
#! $G(Y[1])\to\Sigma G(Y)$ descends the cokernel projection along $r_Y$.
#! Consequently the comparisons cancel on each round trip. On a triangle
#! with last arrow $c:Z\to\Sigma X$, the functor on triangles uses
#! $F(c)\eta_X$. The pushout comparison above works for any cochain
#! map in place of $g$, identifying this triangle with a mapping cone
#! triangle. The example checks the two transported triangles explicitly.
#!
#! <Alt Not="HTML noMathJax Text">
#! <Display><![CDATA[
#! \begin{array}{ccccccc}
#! F(X) & \stackrel{F(f)}{\longrightarrow} & F(Y) & \stackrel{F(j_f)}{\longrightarrow} & F(C(f)) & \stackrel{F(q_f)}{\longrightarrow} & F(\Sigma X)\\
#! {\scriptstyle 1}\big\downarrow\phantom{{\scriptstyle 1}} && \phantom{{\scriptstyle 1}}\big\downarrow{\scriptstyle 1} && \phantom{{\scriptstyle U}}\big\downarrow{\scriptstyle U} && \phantom{{\scriptstyle \eta_X}}\big\downarrow{\scriptstyle \eta_X}\\
#! F(X) & \stackrel{F(f)}{\longrightarrow} & F(Y) & \stackrel{j}{\longrightarrow} & \mathrm{Cone}(F(f)) & \stackrel{q}{\longrightarrow} & F(X)[1]
#! \end{array}
#! ]]></Display>
#! </Alt>
#! <Alt Only="HTML noMathJax Text">After applying F, the comparison on the third object is U and the last comparison is the natural shift isomorphism eta.</Alt>
#! The top row becomes a triangle in the homotopy category after
#! postcomposing its last map with $\eta_X$. The diagram then exhibits
#! its isomorphism to a standard mapping cone triangle.
