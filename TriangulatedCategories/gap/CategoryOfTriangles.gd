# SPDX-License-Identifier: GPL-2.0-or-later
# TriangulatedCategories: Framework for triangulated categories
#
# Declarations
#

#! @Chapter Category of triangles
#! @Section Gap categories

#! @Description
#! The &GAP; category for the category of triangles over some triangulated category.
#! @Arguments T
#! @Returns true or false
DeclareCategory( "IsCategoryOfExactTriangles", IsCapCategory );

#! @Description
#! The &GAP; category for exact triangles.
#! @Arguments triangle
#! @Returns true or false
DeclareCategory( "IsCategoryOfExactTrianglesObject", IsCapCategoryObject );

#! @Description
#! The &GAP; category for morphism of exact triangles
#! @Arguments mu
#! @Returns true or false
DeclareCategory( "IsCategoryOfExactTrianglesMorphism", IsCapCategoryMorphism );

######
#! @Section Constructors

#! @Description
#! The argument is some triangulated category $\mathcal{T}$.
#! The output is the category of exact triangles over $\mathcal{T}$.
#! @Arguments T
#! @Returns a CAP category
DeclareAttribute( "CategoryOfExactTriangles", IsCapCategory );

#! @Description
#! The argument is a category of triangles over some triangulated category $\mathcal{T}$.
#! The output is $\mathcal{T}$.
#! @Arguments C
#! @Returns a CAP category
DeclareAttribute( "UnderlyingCategory", IsCategoryOfExactTriangles );

######

#! @Description
#! The arguments are three morphisms $\alpha:A\to B$, $\iota:B\to C$ and $\pi:C\to\Sigma A$ in some triangulated
#! category $\mathcal{T}$.
#! The output the exact triangle $A\to B \to C \to \Sigma A$ defined by them.
#! @Arguments cat, alpha, iota, pi
#! @Returns an exact triangle
DeclareOperation( "ExactTriangle", [ IsCapCategory, IsCapCategoryMorphism, IsCapCategoryMorphism, IsCapCategoryMorphism ] );

#! @Description
#! The arguments is an exact triangle defined by three morphisms
#! $\alpha:A\to B$, $\iota:B\to C$ and $\pi:C\to\Sigma A$.
#! The output is $\alpha:A\to B$.
#! @Arguments t
#! @Returns a morphism
DeclareAttribute( "DomainMorphism", IsCategoryOfExactTrianglesObject );

#! @Description
#! The arguments is an exact triangle defined by three morphisms
#! $\alpha:A\to B$, $\iota:B\to C$ and $\pi:C\to\Sigma A$.
#! The output is $\iota:B\to C$.
#! @Arguments t
#! @Returns a morphism
DeclareAttribute( "MorphismIntoConeObject", IsCategoryOfExactTrianglesObject );

#! @Description
#! The arguments is an exact triangle defined by three morphisms
#! $\alpha:A\to B$, $\iota:B\to C$ and $\pi:C\to\Sigma A$.
#! The output is $\pi:C\to\Sigma A$.
#! @Arguments t
#! @Returns a morphism
DeclareAttribute( "MorphismFromConeObject", IsCategoryOfExactTrianglesObject );

#! @Description
#! The arguments is an exact triangle defined by three morphisms
#! $\alpha:A\to B$, $\iota:B\to C$ and $\pi:C\to\Sigma A$ and an integer $i\in\{0,1,2,3\}$.
#! The output is $A$ if $i=0$, $B$ if $i=1$, $C$ if $i=2$ and $\Sigma A$ if $i=3$.
#! @Arguments t, i
#! @Returns an object
KeyDependentOperation( "ObjectAt", IsCategoryOfExactTrianglesObject, IsInt, ReturnTrue );

#= comment for Julia
#! @Description
#! Delegates to the operation <C>ObjectAt</C>.
#! @Arguments t, i
#! @Returns an object
DeclareOperation( "\[\]", [ IsCategoryOfExactTrianglesObject, IsInt ] );
# =#

#! @Description
#! The arguments is an exact triangle defined by three morphisms
#! $\alpha:A\to B$, $\iota:B\to C$ and $\pi:C\to\Sigma A$ and an integer $i\in\{0,1,2\}$.
#! The output is $\alpha$ if $i=0$, $\iota$ if $i=1$, $\pi$ if $i=2$.
#! @Arguments t, i
#! @Returns a morphism
KeyDependentOperation( "MorphismAt", IsCategoryOfExactTrianglesObject, IsInt, ReturnTrue );

#= comment for Julia
#! @Description
#! Delegates to the operation <C>MorphismAt</C>.
#! @Arguments t, i
#! @Returns a morphism
DeclareOperation( "\^", [ IsCategoryOfExactTrianglesObject, IsInt ] );
# =#

#! @Description
#! The arguments is a morphism $\alpha:A\to B$ in some triangulated
#! category $\mathcal{T}$.
#! The output the standard exact triangle $A\to B \to C(\alpha) \to \Sigma A$ defined by $\alpha$.
#! @Arguments alpha
#! @Returns an standard exact triangle
DeclareAttribute( "StandardExactTriangle", IsCapCategoryMorphism );

#! @Description
#! The arguments is an exact triangle $t=(\alpha,\iota,\pi)$.
#! The output the standard exact triangle $(\alpha,\iota(\alpha),\pi(\alpha))$.
#! @Arguments t
#! @Returns an standard exact triangle
DeclareAttribute( "StandardExactTriangle", IsCategoryOfExactTrianglesObject );

#! @Description
#! The argument is an exact triangle $t=(\alpha,\iota,\pi)$. The operation checks whether $t$ is
#! standard exact triangle or not. I.e., it checks whether $\iota=\iota(\alpha)$
#! and $\pi=\pi(\alpha)$.
#! @Arguments t
#! @Returns true or false
DeclareProperty( "IsStandardExactTriangle", IsCategoryOfExactTrianglesObject );

#! @Description
#! The argument is an exact triangle $t=(\alpha,\iota,\pi)$.
#! The output is an isomorphism of triangles from $t$ into the standard
#! exact triangle $(\alpha,\iota(\alpha),\pi(\alpha))$.
#! @Arguments t
#! @Returns a morphism of triangles
DeclareAttribute( "WitnessIsomorphismIntoStandardExactTriangle", IsCategoryOfExactTrianglesObject );

#! @Description
#! The argument is an exact triangle $t=(\alpha,\iota,\pi)$.
#! The output is an isomorphism of triangles from the standard
#! exact triangle $(\alpha,\iota(\alpha),\pi(\alpha))$ into t.
#! This isomorphism is equal to the inverse of the witness isomorphism into
#! the standard exact triangle.
#! @Arguments t
#! @Returns a morphism of triangles
DeclareAttribute( "WitnessIsomorphismFromStandardExactTriangle", IsCategoryOfExactTrianglesObject );

#! @Description
#! The argument is a morphism $\mu:t_1\to t_2$ of exact triangles.
#! The output is the list $[\mu_0,\mu_1,\mu_2]$ of its three defining component morphisms.
#! @Arguments mu
#! @Returns a list
DeclareAttribute( "DefiningTripleOfMorphisms", IsCategoryOfExactTrianglesMorphism );

#! @Description
#! The argument is an exact triangle $t=(\alpha,\iota,\pi)$.
#! The output is the list $[\alpha,\iota,\pi]$ of its three defining morphisms.
#! @Arguments t
#! @Returns a list
DeclareAttribute( "DefiningTripleOfMorphisms", IsCategoryOfExactTrianglesObject );

#! @Description
#! The arguments are an exact triangle $t_1$, three morphisms
#! $\mu_0:t_1[0]\to t_2[0]$, $\mu_1:t_1[1]\to t_2[1]$, $\mu_2:t_1[2]\to t_2[2]$
#! and an exact triangle $t_2$.
#! The output is the morphism of exact triangles from $t_1\to t_2$ defined by these morphisms.
#! @Arguments t_1, mu_0, mu_1, mu_2, t_2
#! @Returns a morphism $t_1\to t_2$
DeclareOperation( "MorphismOfExactTriangles",
      [ IsCategoryOfExactTrianglesObject, IsCapCategoryMorphism, IsCapCategoryMorphism, IsCapCategoryMorphism, IsCategoryOfExactTrianglesObject ] );

#! @Description
#! The arguments is a morphism $\mu:t_1\to t_2$ of exact triangles defined by three morphisms
#! $\mu_0:t_1[0]\to t_2[0]$, $\mu_1:t_1[1]\to t_2[1]$ and $\mu_2:t_1[2]\to t_2[2]$; and an integer $i\in\{0,1,2\}$.
#! The output is $\mu_0$ if $i=0$, $\mu_1$ if $i=1$, $\mu_2$ if $i=2$.
#! @Arguments phi, i
#! @Returns a morphism
KeyDependentOperation( "MorphismAt", IsCategoryOfExactTrianglesMorphism, IsInt, ReturnTrue );

#= comment for Julia
#! @Description
#! Delegates to the operation <C>MorphismAt</C>.
#! @Arguments phi, i
#! @Returns a morphism
DeclareOperation( "\[\]", [ IsCategoryOfExactTrianglesMorphism, IsInt ] );
# =#

#! @Description
#!  The arguments are an exact triangle $t_1$, two morphisms $\mu_0:t_1[0]\to t_2[0]$, $\mu_1:t_1[1]\to t_2[1]$,
#!  and an exact triangle $t_2$. The output is some morphism $\mu_2:t_1[2]\to t_2[2]$ such that
#!  $(t_1,\mu_0,\mu_1,\mu_2,t_2)$ is a morphism of exact triangles.
#! @Arguments t_1, mu_0, mu_1, t_2
#! @Returns a morphism
DeclareOperation( "MorphismBetweenConeObjects",
    [ IsCategoryOfExactTrianglesObject, IsCapCategoryMorphism, IsCapCategoryMorphism, IsCategoryOfExactTrianglesObject ] );

#! @Description
#!  The arguments are an exact triangle $t_1$, two morphisms $\mu_0:t_1[0]\to t_2[0]$, $\mu_1:t_1[1]\to t_2[1]$,
#!  and an exact triangle $t_2$. The output is some morphism of exact triangles $(t_1,\mu_0,\mu_1,\mu_2,t_2)$.
#!  The morphism $\mu_2$ will be computed by using the operation <C>MorphismBetweenConeObjects</C>.
#! @Arguments t_1, mu_0, mu_1, t_2
#! @Returns a morphism
DeclareOperation( "MorphismOfExactTriangles",
    [ IsCategoryOfExactTrianglesObject, IsCapCategoryMorphism, IsCapCategoryMorphism, IsCategoryOfExactTrianglesObject ] );

#! @Description
#! The arguments are two morphisms $\alpha:A\to B$, $\beta:B\to C$. The output is the exact triangle
#! defined by the Octahedral axiom.
#! Use the named argument <C>compute_witnesses := true</C> to also compute and store the
#! witness isomorphisms into/from the standard exact triangle.
#! @Arguments alpha, beta, gamma
#! @Returns a triangle
DeclareOperation( "ExactTriangleByOctahedralAxiom", [ IsCapCategoryMorphism, IsCapCategoryMorphism, IsCapCategoryMorphism ] );

#! @Description
#! The arguments are three exact triangles $t_1,t_2,t_3$ such that $t_1[1]=t_2[0]$,
#! $t_1[0]=t_3[0]$, $t_2[1]=t_3[1]$ and $t_2^0\circ t_1^0=t_3^0$.
#! The output is the exact triangle defined by the Octahedral axiom.
#! Use the named argument <C>compute_witnesses := true</C> to also compute and store the
#! witness isomorphisms into the standard exact triangle.
#! @Arguments t_1, t_2, t_3
#! @Returns a triangle
DeclareOperation( "ExactTriangleByOctahedralAxiom", [ IsCategoryOfExactTrianglesObject, IsCategoryOfExactTrianglesObject, IsCategoryOfExactTrianglesObject ] );

DeclareAttribute( "RotationOfExactTriangle", IsCategoryOfExactTrianglesObject );
DeclareSynonym( "HasRotation", HasRotationOfExactTriangle );
DeclareSynonym( "SetRotation", SetRotationOfExactTriangle );

DeclareAttribute( "InverseRotationOfExactTriangle", IsCategoryOfExactTrianglesObject );
DeclareSynonym( "HasInverseRotation", HasInverseRotationOfExactTriangle );
DeclareSynonym( "SetInverseRotation", SetInverseRotationOfExactTriangle );

#! @Description
#! For an exact triangle $t=(f,g,h)$ with vertices $X,Y,Z,\Sigma X$,
#! returns the rotation $(g,h,-\Sigma f)$. The rotated triangle is cached.
#! The named argument <C>compute_witnesses := true</C> computes mutually
#! inverse comparison morphisms with its standard cone triangle, with
#! identities on the first two vertices. A later call with this option
#! fills missing witnesses on the same cached triangle. An already stored
#! comparison in either direction is retained.
#! Supplied comparisons must have identities on the first two vertices.
#! For a nonstandard input, a comparison with its standard triangle must
#! be computable by the existing witness operations. The construction
#! transports the rotation-axiom comparisons through this comparison,
#! using <C>MorphismBetweenStandardConeObjects</C>.
#! For constructive rotation witnesses see K. Saleh,
#! <Emph>Constructive Category Theory and Tilting Equivalences via Strong
#! Exceptional Sequences</Emph> (PhD thesis, University of Siegen, 2022;
#! <URL Text="full text">https://d-nb.info/1263210279/34</URL>),
#! Definition 5.1 (TR'2, p. 122) and Theorem 5.9 (proof of TR'2, p. 126).
#! The inverse correction below follows from Lemma B.6 (p. 221) applied
#! to rotated triangles; the correction formula is a consequence of the
#! lemma, rather than a formula stated there.
#! The objective is to construct mutually inverse rotation comparisons
#! without relying on a separate, potentially expensive computation of
#! <C>Inverse</C>. Both directions are constructed using triangle
#! operations, and one is then corrected using addition and composition.
#!
#! To describe the inverse correction, consider two exact triangles
#! with the same first arrow:
#! $$A\xrightarrow{f}B\xrightarrow{g}C\xrightarrow{h}\Sigma A,$$
#! $$A\xrightarrow{f}B\xrightarrow{g'}C'\xrightarrow{h'}\Sigma A.$$
#! Suppose $w:C\to C'$ and $v:C'\to C$ are comparison maps which,
#! together with identities on $A$ and $B$, give morphisms of triangles.
#! Composites are written in execution order: $wv$ means first $w$,
#! then $v$. The triangle equations are
#! $$gw=g',\qquad wh'=h,\qquad g'v=g,\qquad vh=h'.$$
#! Both comparison maps are isomorphisms, but computing them independently
#! does not ensure $wv=1_C$ and $vw=1_{C'}$.
#!
#! The errors have a special form. Put $\delta=wv-1_C$. The triangle
#! equations give
#! $$g\delta=g'v-g=0,\qquad \delta h=wvh-h=wh'-h=0.$$
#! Rotate the first triangle to obtain
#! $$B\xrightarrow{g}C\xrightarrow{h}\Sigma A
#!   \xrightarrow{-\Sigma f}\Sigma B.$$
#! Apply the contravariant part of Lemma B.6 to this triangle with
#! $U=C$. It states that the sequence
#! $$\mathrm{Hom}(\Sigma A,C)\xrightarrow{a\mapsto ha}
#!   \mathrm{Hom}(C,C)\xrightarrow{b\mapsto gb}\mathrm{Hom}(B,C)$$
#! is exact. Since $g\delta=0$, there exists $a:\Sigma A\to C$
#! with $\delta=ha$. The other equation, $\delta h=0$, now gives
#! $$\delta^2=\delta(ha)=(\delta h)a=0.$$
#! Applying the same argument on $C'$ gives
#! $\varepsilon^2=0$ for $\varepsilon=vw-1_{C'}$. Thus the errors
#! can be nonzero, but each becomes zero after being applied twice.
#! The factor $a$ is needed only for the proof; it is not computed.
#!
#! Retain $w$ and replace $v$ by
#! $$v'=v+v-vwv.$$
#! Then
#! $$wv'=2wv-(wv)^2=2(1_C+\delta)-(1_C+\delta)^2=1_C,$$
#! $$v'w=2vw-(vw)^2=2(1_{C'}+\varepsilon)-(1_{C'}+\varepsilon)^2=1_{C'}.$$
#! The correction is still a
#! morphism of triangles: its first two components are $1+1-1=1$.
#! In other words, the inverse formula $(1+\delta)^{-1}=1-\delta$
#! terminates after two terms because $\delta^2=0$.
#! If only $v$ was stored, correct $w$ instead.
#!
#! <Emph>A shear example.</Emph> Take the cone triangle of a zero map
#! $A\to B$, with $C=\Sigma A\oplus B$. In the row-matrix convention,
#! its inclusion and projection, and a comparison with itself, are:
#! <Display><![CDATA[
#! g=\begin{pmatrix}0&1_B\end{pmatrix},\qquad
#! h=\begin{pmatrix}1_{\Sigma A}\\0\end{pmatrix},\qquad
#! w=\begin{pmatrix}1_{\Sigma A}&a\\0&1_B\end{pmatrix},
#! ]]></Display>
#! where $a:\Sigma A\to B$. We have $gw=g$ and $wh=h$, so $w$ is a
#! valid comparison fixing the first two vertices. The identity
#! $v=1_C$ is also a valid comparison in the reverse direction, but
#! $wv=w$ is not the identity when $a$ is nonzero. The correction gives
#! <Display><![CDATA[
#! v'=2\,1_C-w=\begin{pmatrix}1_{\Sigma A}&-a\\0&1_B\end{pmatrix}=w^{-1}.
#! ]]></Display>
#! For a concrete instance in $K^b(\mathrm{Rows}(\mathbf Q))$, take
#! $A$ to be a one-dimensional stalk in degree $1$ and $B$ one in
#! degree $0$. Identify $\Sigma A$ with $B$ and take $a=1_B$.
#!
#! All these equalities hold in the triangulated category. In a homotopy
#! category they are equalities modulo homotopy; the representing chain
#! maps need only be mutually inverse up to homotopy.
#! The correction uses only addition, additive inverses and composition;
#! $2v$ means $v+v$ and requires no scalar multiplication or division.
#! Thus the newly constructed comparison is inverted by this formula,
#! avoiding the cost of a separate call to <C>Inverse</C>.
#! Obtaining witnesses for a nonstandard input may still require
#! <C>Inverse</C>.
#! @Arguments t
#! @Returns a triangle
DeclareOperation( "Rotation", [ IsCategoryOfExactTrianglesObject ] );

#! @Description
#! For a triangle $A \xrightarrow{\alpha} B \xrightarrow{\iota} C
#! \xrightarrow{\pi} \Sigma A$, write $\Omega$ for the inverse shift.
#! In CAP composition order the inverse rotation has arrows
#! $(-\Omega(\pi)\varepsilon_A,\alpha,\iota\eta_C)$.
#! Here $\varepsilon_A$ is <C>CounitOfShiftAdjunction</C> at $A$
#! and $\eta_C$ is <C>UnitOfShiftAdjunction</C> at $C$.
#! Use the named argument <C>compute_witnesses := true</C> to also compute and store the
#! witness isomorphisms into/from the standard exact triangle.
#! A later call with this option fills missing witnesses on the same cached triangle.
#! The same input-comparison hypotheses and inverse correction as for
#! <C>Rotation</C> apply. Shifting a triangle by an odd integer negates
#! its last arrow using the additive inverse; an even shift keeps its sign.
#! @Arguments t
#! @Returns a triangle
DeclareOperation( "InverseRotation", [ IsCategoryOfExactTrianglesObject ] );

if false then
  KeyDependentOperation( "Shift", IsCategoryOfExactTrianglesObject, IsInt, ReturnTrue );
  KeyDependentOperation( "Shift", IsCategoryOfExactTrianglesMorphism, IsInt, ReturnTrue );
fi;

DeclareOperation( "ViewExactTriangle", [ IsCategoryOfExactTrianglesObject ] );
DeclareOperation( "ViewMorphismOfExactTriangles", [ IsCategoryOfExactTrianglesMorphism ] );

