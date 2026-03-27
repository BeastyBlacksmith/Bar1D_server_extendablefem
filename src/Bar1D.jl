# Copyright (c) 2025-2026 Jan Philipp Thiele
# SPDX-License-Identifier: MIT

"""
    Bar1D

    Provides an implementation of the 1D bar under longitudinal load
"""
module Bar1D


using ExtendableFEM: Unknown, ProblemDescription, solve,
    H1Pk, FESpace, id, grad, assign_unknown!, assign_operator!,
    BilinearOperator, LinearOperator, HomogeneousBoundaryData, ON_BFACES
using ExtendableGrids: simplexgrid, Coordinates

export longitudinal_load, number_of_nodes, create_grid

"""
    number_of_nodes()

The number of grid nodes is hard coded to 50 for this example
"""
function number_of_nodes()::Int64
    return 50
end


"""
    create_grid()

Create a uniform 1D grid with number_of_nodes() unknowns.
"""
function create_grid()
    length::Float64 = 100.0
    return simplexgrid(LinRange(0, length, number_of_nodes()))
end

"""
    longitudinal_load(youngs_modulus::Float64)

Return the solution to a bar under longitudinal load.

The bar with cross sectional area 20 is fully constrained on the left side 
and has a fixed load of 800 in x-direction on the right side.
The youngs_modulus can be varied and defaults to 200
"""
function longitudinal_load(youngs_modulus::Float64 = 200.0)
    cross_sectional_area::Float64 = 20.0
    longitudinal_load::Float64 = 800.0


    u = Unknown("u"; name = "displacement")
    PD = ProblemDescription("1D Bar with longitudinal load")

    xgrid = create_grid()

    assign_unknown!(PD, u)
    assign_operator!(
        PD, BilinearOperator(
            [grad(u)];
            factor = youngs_modulus * cross_sectional_area
        )
    )
    assign_operator!(
        PD, LinearOperator(
            [id(u)];
            factor = longitudinal_load, entities = ON_BFACES, regions = [2]
        )
    )
    assign_operator!(PD, HomogeneousBoundaryData(u; regions = [1]))

    FEType = H1Pk{1, 1, 1}
    FES = FESpace{FEType}(xgrid)

    sol = solve(PD, FES; timeroutputs = :hide)
    return sol.entries
end

end
