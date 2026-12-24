# SPDX-License-Identifier: GPL-2.0-or-later
# StableCategories: Stable categories of additive categories
#
# This file is a script which compiles the package manual.
#
if fail = LoadPackage( "AutoDoc", "2025.12.19" ) then
    
    Error( "AutoDoc version 2025.12.19 or newer is required." );
    
fi;

AutoDoc( rec(
    autodoc := rec(
        files := [ "doc/Doc.autodoc" ],
        scan_dirs := [ "doc", "gap", "examples" ],
    ),
    extract_examples := rec(
        units := "Single",
    ),
    gapdoc := rec( LaTeXOptions := rec( LateExtraPreamble := """
        %\usepackage{lmodern}
        % Allow the long WithGiven operation names to fit in headings.
        \geometry{left=20.75mm,right=20.75mm}
    """ ) ),
    scaffold := rec(
        entities := rec( homalg := "homalg", CAP := "CAP" ),
    ),
) );

QUIT;
