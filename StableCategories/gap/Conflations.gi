# SPDX-License-Identifier: GPL-2.0-or-later

BindGlobal( "STABLE_CATEGORIES_CONNECTING_DATA", function ( S, i, p )
    local C, a, u, r;
    C := AmbientCategory( S );
    if not IsIdenticalObj( C, CapCategory( i ) ) or not IsIdenticalObj( C, CapCategory( p ) ) or
       not IsEqualForObjects( Target( i ), Source( p ) ) or
       ( CanCompute( C, "IsConflationPair" ) and not IsConflationPair( i, p ) ) then
        Error( "expected a conflation in the ambient Frobenius category" );
    fi;
    a := InflationIntoSomeExactInjectiveObject( Source( i ) );
    u := ExactInjectiveColift( i, a );
    r := ExactCokernelProjection( a );
    # The standard triangle uses j and q with k q = r and j q = 0.
    # Since p h = j - u k, the transported last arrow is d = h q.
    # p d = (j - u k) q = -u r. Compute d without constructing the cone.
    return rec( a := a, u := u, d := ColiftAlongDeflation( p, -PreCompose( u, r ) ) / S );
end );

InstallMethod( ConnectingMorphismOfConflation,
    [ IsStableCategory and IsStableCategoryFromExactStructure, IsCapCategoryMorphism, IsCapCategoryMorphism ],
    { S, i, p } -> STABLE_CATEGORIES_CONNECTING_DATA( S, i, p ).d );

InstallMethod( ExactTriangleFromConflation,
    [ IsStableCategory and IsStableCategoryFromExactStructure, IsCapCategoryMorphism, IsCapCategoryMorphism ],
  function ( S, i, p )
    local data, t, st, k, j, into, back, x, y;
    data := STABLE_CATEGORIES_CONNECTING_DATA( S, i, p );
    t := ExactTriangle( CategoryOfExactTriangles( S ), i / S, p / S, data.d );
    st := StandardExactTriangle( t^0 );
    k := InjectionOfFirstCofactorOfExactPushout( data.a, i );
    j := UnderlyingCell( st^1 );
    # i j = a k = i u k. Subtract u k to descend j along p without
    # changing its stable class. The map into the cone is h above.
    into := ColiftAlongDeflation( p, j - PreCompose( data.u, k ) );
    back := UniversalMorphismFromExactPushout( data.a, i, ZeroMorphism( Target( data.a ), Target( p ) ), p );
    x := IdentityMorphism( t[0] );
    y := IdentityMorphism( t[1] );
    SetWitnessIsomorphismIntoStandardExactTriangle( t, MorphismOfExactTriangles( t, x, y, into / S, st ) );
    SetWitnessIsomorphismFromStandardExactTriangle( t, MorphismOfExactTriangles( st, x, y, back / S, t ) );
    return t;
end );

InstallMethod( MorphismOfExactTrianglesFromMorphismOfConflations,
    [ IsCategoryOfExactTrianglesObject, IsCapCategoryMorphism, IsCapCategoryMorphism, IsCapCategoryMorphism, IsCategoryOfExactTrianglesObject ],
  function ( T, a, b, c, U )
    local S, i, p, j, q;
    S := CapCategory( T^0 );
    if not IsStableCategory( S ) or not HasIsStableCategoryFromExactStructure( S ) or
       not IsStableCategoryFromExactStructure( S ) or not IsIdenticalObj( S, CapCategory( U^0 ) ) then
        Error( "expected triangles in the same stable category of a Frobenius category" );
    fi;
    i := UnderlyingCell( T^0 );
    p := UnderlyingCell( T^1 );
    j := UnderlyingCell( U^0 );
    q := UnderlyingCell( U^1 );
    if not IsCongruentForMorphisms( PreCompose( i, b ), PreCompose( a, j ) ) or
       not IsCongruentForMorphisms( PreCompose( p, c ), PreCompose( b, q ) ) then
        Error( "the ambient squares must commute" );
    fi;
    return MorphismOfExactTriangles( T, a / S, b / S, c / S, U );
end );

InstallMethod( ConflationFromExactTriangle, [ IsCategoryOfExactTrianglesObject ],
  function ( T )
    local S, f, a, pair, i, p, R, into, back, to, from;
    S := CapCategory( T^0 );
    if not IsStableCategory( S ) or not HasIsStableCategoryFromExactStructure( S ) or
       not IsStableCategoryFromExactStructure( S ) then
        Error( "expected a triangle in the stable category of a Frobenius category" );
    fi;
    if not IsWellDefined( T ) then
        return fail;
    fi;
    f := UnderlyingCell( T^0 );
    a := InflationIntoSomeExactInjectiveObject( Source( f ) );
    pair := [ Target( a ), Target( f ) ];
    # Negating the inflation leaves the cokernel unchanged and gives +f
    # after projection to Y. The extension -pr_1 gives +q on the cone.
    i := UniversalMorphismIntoDirectSum( [ -a, f ] );
    p := UniversalMorphismFromDirectSum( [ InjectionOfFirstCofactorOfExactPushout( a, f ),
        InjectionOfSecondCofactorOfExactPushout( a, f ) ] );
    R := ExactTriangleFromConflation( S, i, p );
    into := WitnessIsomorphismIntoStandardExactTriangle( T );
    back := WitnessIsomorphismFromStandardExactTriangle( T );
    to := MorphismOfExactTriangles( R, IdentityMorphism( T[0] ),
        ProjectionInFactorOfDirectSum( pair, 2 ) / S, back[2], T );
    from := MorphismOfExactTriangles( T, IdentityMorphism( T[0] ),
        InjectionOfCofactorOfDirectSum( pair, 2 ) / S, into[2], R );
    return rec( inflation := i, deflation := p, triangle := R, toOriginal := to, fromOriginal := from );
end );
