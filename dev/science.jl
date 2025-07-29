using Simuleos

## -- .. - .-- .-. . .... -- -- -- .. ...
include("hooks.jl")


## -- .. - .-- .-. . .... -- -- -- .. ...
let
    Simuleos.@sc_label "scope-1"
    
    for it in 1:10

        # SCIENCE
        A = rand()
        B = rand()
        
        Simuleos.@sc_call "store.data"
        
    end # while true

    Simuleos.@sc_call "end"
end

