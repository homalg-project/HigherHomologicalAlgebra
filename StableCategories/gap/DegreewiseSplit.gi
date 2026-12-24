# SPDX-License-Identifier: GPL-2.0-or-later
# Optional extension for bounded cochain complexes.

DeclareProperty( "IsDegreewiseSplitExactCategory", IsComplexesCategoryByCochains );
DeclareOperation( "AddDegreewiseSplitExactStructure", [ IsComplexesCategoryByCochains ] );

InstallMethod( AddDegreewiseSplitExactStructure, [ IsComplexesCategoryByCochains ],
  function ( D )
    local degrees, disks, inflation, deflation;

    degrees := function ( f )
        if not IsInt( LowerBound( f ) ) or not IsInt( UpperBound( f ) ) then
            Error( "the degreewise split structure requires finite bounds" );
        fi;
        return [ LowerBound( f ) .. UpperBound( f ) ];
    end;

    # A sum of elementary contractible complexes. In degree n the
    # differential takes (a,b) to (0,a). No homotopy test is used here.
    disks := function ( X, offset )
        local pair, objects, differential;
        if not IsInt( LowerBound( X ) ) or not IsInt( UpperBound( X ) ) then
            Error( "the disk construction requires finite bounds" );
        fi;
        pair := n -> [ X[n+offset], X[n+offset-1] ];
        objects := n -> DirectSum( pair( n ) );
        differential := n -> PreCompose( ProjectionInFactorOfDirectSum( pair( n ), 1 ),
            InjectionOfCofactorOfDirectSum( pair( n+1 ), 2 ) );
        return CreateComplex( D, objects, differential, LowerBound( X ) - offset, UpperBound( X ) + 1 - offset );
    end;

    # X -> I(X) has components (d^n,1), and P(X) -> X has components [1,d^(n-1)].
    inflation := X -> CreateComplexMorphism( D, X,
        n -> UniversalMorphismIntoDirectSum( [ X^n, IdentityMorphism( X[n] ) ] ), disks( X, 1 ) );
    deflation := X -> CreateComplexMorphism( D, disks( X, 0 ),
        n -> UniversalMorphismFromDirectSum( [ IdentityMorphism( X[n] ), X^(n-1) ] ), X );

    STABLE_CATEGORIES_ADD_EXACT_STRUCTURE( D,
        { cat, f } -> ForAll( degrees( f ), n -> IsSplitMonomorphism( f[n] ) ),
        { cat, f } -> ForAll( degrees( f ), n -> IsSplitEpimorphism( f[n] ) ) );
    AddFrobeniusStructure( D, inflation, deflation );
    SetIsDegreewiseSplitExactCategory( D, true );
end );
