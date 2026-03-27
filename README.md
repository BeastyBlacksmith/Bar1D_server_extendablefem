# Bar 1D UMBridge server using ExtendableFEM.jl

This project provides a 'black box' FEM server through [`UMBridge.jl`](https://github.com/UM-Bridge/UMBridge.jl) for sampling the problem of a 1D Bar under longitudinal load.

The 1D Bar example is solved using [`ExtendableFEM.jl`](https://github.com/WIAS-PDELib/ExtendableFEM.jl) and is used in Example101 of [`StatFEM_EUCLID.jl](https://github.com/statFEM-EUCLID)

## Initial Setup
Assuming the julia programming language is installed you wil need to install the necessary packages with the following commands

```
julia --project=. 
using Pkg
Pkg.instantiate()
exit() # or Ctrl+D to exit julia
```

## Running the server
The server can be run by calling
```
julia --project=. runserver.jl
```
and exited with Ctrl+C
