# SPDX-License-Identifier: GPL-2.0-or-later
#
# Pushout comparisons as in K. Saleh, PhD thesis, Theorem 5.29.
# j(f) and m(f) are the legs from Y and I(X) into C(f), respectively.

BindGlobal( "STABLE_CATEGORIES_ADD_TRIANGLE_WITNESSES", function ( S, i, p, span, E )
    local j, m, q, octahedral_map;

    j := f -> UnderlyingCell( MorphismIntoStandardConeObject( f ) );
    m := f -> E.InjectionOfCofactorOfPushout( span( f ), 1 );
    q := f -> UnderlyingCell( MorphismFromStandardConeObject( f ) );

    # TR2. Subtract the extension through I(Y) so the map out of I(X)
    # annihilates X. This gives the sign -Sigma(f) on the last arrow.
    AddWitnessIsomorphismIntoStandardConeObjectByRotationAxiomWithGivenObjects( S,
      function ( cat, X, f, Z )
        local a, b, t, r;
        a := span( f )[1];
        b := DomainMorphismByRotationAxiom( f );
        t := E.ExactInjectiveColift( a, PreCompose( UnderlyingCell( f ), span( b )[1] ) );
        r := PreCompose( m( f ), j( b ) ) - PreCompose( t, m( b ) );
        return StableCategoryMorphism( X, E.ExactCokernelColift( a, r ), Z );
    end );

    AddWitnessIsomorphismFromStandardConeObjectByRotationAxiomWithGivenObjects( S,
      function ( cat, Z, f, X )
        local d, r;
        d := span( DomainMorphismByRotationAxiom( f ) );
        r := E.UniversalMorphismFromPushout( d, [ ZeroMorphism( Target( d[1] ), UnderlyingCell( X ) ), q( f ) ] );
        return StableCategoryMorphism( Z, r, X );
    end );

    # Inverse rotation. Write P(C(f)) -> C(f) as a m(f) + b j(f).
    # On Omega C(f), b agrees with d f up to a map through a projective,
    # where d is the actual representative chosen by the shift adjunction.
    AddWitnessIsomorphismFromStandardConeObjectByInverseRotationAxiomWithGivenObjects( S,
      function ( cat, Z, f, Y )
        local d, e, k, a, b, defect, r;
        d := span( DomainMorphismByInverseRotationAxiom( f ) );
        e := p( Target( j( f ) ) );
        k := E.ExactKernelEmbedding( e );
        a := E.ExactProjectiveLift( PreCompose( e, q( f ) ), E.ExactCokernelProjection( span( f )[1] ) );
        b := E.LiftAlongInflation( j( f ), e - PreCompose( a, m( f ) ) );
        defect := PreCompose( d[2], UnderlyingCell( f ) ) - PreCompose( k, b );
        r := PreCompose( E.ExactInjectiveColift( d[1], k ), b ) + E.extendZero( defect );
        return StableCategoryMorphism( Z, E.UniversalMorphismFromPushout( d, [ r, UnderlyingCell( f ) ] ), Y );
    end );

    # A stable isomorphism w becomes a split epimorphism [w,p_Y].
    # The first component of a section represents its stable inverse.
    AddInverseForMorphisms( S, function ( cat, iso )
        local w, e, section, r;
        w := UnderlyingCell( iso );
        e := p( Target( w ) );
        section := E.section( UniversalMorphismFromDirectSum( [ w, e ] ) );
        r := ComponentOfMorphismIntoDirectSum( section, [ Source( w ), Source( e ) ], 1 );
        return StableCategoryMorphism( Target( iso ), r, Source( iso ) );
    end );

    AddWitnessIsomorphismIntoStandardConeObjectByInverseRotationAxiomWithGivenObjects( S,
      { cat, Y, f, Z } -> InverseForMorphisms( cat,
          WitnessIsomorphismFromStandardConeObjectByInverseRotationAxiomWithGivenObjects( Z, f, Y ) ) );

    # TR4. For h = f g only stably, choose D with i_X D = f g - h.
    # Use the identity on I(X), so u and j(h) still give a pushout of
    # j(f) and g. A generic filler of the square need not do this.
    AddDomainMorphismByOctahedralAxiomWithGivenObjects( S,
      function ( cat, U, f, g, h, W )
        local d, defect, t, r;
        d := span( f );
        defect := PreCompose( d[2], UnderlyingCell( g ) ) - UnderlyingCell( h );
        t := E.extendZero( defect );
        r := E.UniversalMorphismFromPushout( d, [ m( h ) + PreCompose( t, j( h ) ),
            PreCompose( UnderlyingCell( g ), j( h ) ) ] );
        return StableCategoryMorphism( U, r, W );
    end );

    # Compare i_Y and j(f) i_C(f). Recover D from u itself, so no
    # independent choice of colift can change the second square.
    octahedral_map := function ( f, g, h )
        local u, t, mu, r, v;
        u := UnderlyingCell( DomainMorphismByOctahedralAxiom( f, g, h ) );
        t := E.LiftAlongInflation( j( h ), PreCompose( m( f ), u ) - m( h ) );
        mu := E.ExactInjectiveColift( PreCompose( j( f ), i( Source( u ) ) ), span( g )[1] );
        r := PreCompose( [ m( f ), i( Source( u ) ), mu, m( g ) ] ) - PreCompose( t, j( g ) );
        v := E.UniversalMorphismFromPushout( span( h ), [ r, j( g ) ] );
        return [ PreCompose( mu, m( g ) ), v ];
    end;

    AddMorphismIntoConeObjectByOctahedralAxiomWithGivenObjects( S,
      { cat, W, f, g, h, V } -> StableCategoryMorphism( W, octahedral_map( f, g, h )[2], V ) );

    # The connecting morphism q(g) Sigma(j(f)) is supplied by
    # TriangulatedCategories. Compare C(g) with the standard cone of u.
    AddWitnessIsomorphismFromStandardConeObjectByOctahedralAxiomWithGivenObjects( S,
      function ( cat, Z, f, g, h, V )
        local u, pair;
        u := DomainMorphismByOctahedralAxiom( f, g, h );
        pair := octahedral_map( f, g, h );
        return StableCategoryMorphism( Z, E.UniversalMorphismFromPushout( span( u ), pair ), V );
    end );

    AddWitnessIsomorphismIntoStandardConeObjectByOctahedralAxiomWithGivenObjects( S,
      function ( cat, V, f, g, h, Z )
        local u, lambda, r;
        u := DomainMorphismByOctahedralAxiom( f, g, h );
        lambda := E.ExactInjectiveColift( span( g )[1], PreCompose( j( f ), span( u )[1] ) );
        r := E.UniversalMorphismFromPushout( span( g ), [ PreCompose( lambda, m( u ) ), PreCompose( j( h ), j( u ) ) ] );
        return StableCategoryMorphism( V, r, Z );
    end );
end );
