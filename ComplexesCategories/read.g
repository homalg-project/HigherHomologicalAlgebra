# SPDX-License-Identifier: GPL-2.0-or-later
# ComplexesCategories: Category of (co)chain complexes of an additive category
#
# Reading the implementation part of the package.
#

ReadPackage( "ComplexesCategories", "gap/HomStructure.gi" );
ReadPackage( "ComplexesCategories", "gap/Monoidal.gi" );
ReadPackage( "ComplexesCategories", "gap/ClosedMonoidal.gi" );
ReadPackage( "ComplexesCategories", "gap/Categories.gi" );
ReadPackage( "ComplexesCategories", "gap/Objects.gi" );
ReadPackage( "ComplexesCategories", "gap/Morphisms.gi" );
ReadPackage( "ComplexesCategories", "gap/Functors.gi" );
ReadPackage( "ComplexesCategories", "gap/NaturalTransformations.gi" );
ReadPackage( "ComplexesCategories", "gap/Resolutions.gi" );
ReadPackage( "ComplexesCategories", "gap/Tools.gi" );

#= comment for Julia
ReadPackage( "ComplexesCategories", "gap/LaTeX.gi" );

if IsPackageMarkedForLoading( "JuliaInterface", ">= 0.2" ) then
    ReadPackage( "ComplexesCategories", "gap/Julia.gi" );
fi;
# =#
