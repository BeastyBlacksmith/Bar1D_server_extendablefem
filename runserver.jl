include("src/Bar1DServer.jl")
using .Bar1DServer:get_model
using UMBridge

UMBridge.serve_models([get_model()],4343)