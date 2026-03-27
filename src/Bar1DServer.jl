# Copyright (c) 2025-2026 Jan Philipp Thiele
# SPDX-License-Identifier: MIT


module Bar1DServer
include("Bar1D.jl")
using .Bar1D
using UMBridge


export get_model


"""
    eval_longitudinal_load(input::Vector{Any}, config::Dict{String, Any})

Function matching the UMBridge interface to evaluate the `longitudinal_load` function of the Bar1D example
"""
function eval_longitudinal_load(input::Vector{Any}, config::Dict{String, Any})
    youngs_modulus = Float64(input[1][1])
    return [Bar1D.longitudinal_load(youngs_modulus)]
end


"""
    get_model()

Set up a UMBridge model `Bar1D.FEM` using `eval_longitudinal_load` as evaluate function
"""
function get_model()
    n_nodes = Bar1D.number_of_nodes()
    fem = UMBridge.Model(
        name = "Bar1D.FEM",
        inputSizes = [1],
        outputSizes = [n_nodes]
    )
    UMBridge.define_evaluate(fem, eval_longitudinal_load)
    return fem
end


end