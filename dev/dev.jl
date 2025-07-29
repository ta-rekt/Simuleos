using Simuleos


## -- .. - .-- .-. . .... -- -- -- .. ...
# MARK: sc_sel_hook!
sc_reset_sel_hooks!()
sc_sel_hook!([
    "scope-1",
], 1) do scv::ScopeVariable
    scv.key == "A"  && return :ignore
    return :include
end

sc_sel_hook!([
    "scope-1",
    ["store.data", "end"]
], 1) do scv::ScopeVariable
    startswith(scv.key, "_") && return :ignore
    return :include
end

# MARK: sc_call_hook!

sc_reset_call_hooks!()

# MARK: ..init_block
sc_call_hook!([
    "scope-1",
    ["store.data"]
]) do sc::Scope

end


## -- .. - .-- .-. . .... -- -- -- .. ...
let
    @sc_label "scope-1"
    
    while true

        # SCIENCE
        A = rand()
        B = rand()
        
        @sc_call "store.data"
        
    end # while true

    @sc_call "end"
end




let
    @sc_label "scope-2"
    
    while true

        # SCIENCE
        A = rand()
        B = rand()
        C = rand()
        
        @sc_call "store.ts"
        
    end # while true

    @sc_call "end"
end

