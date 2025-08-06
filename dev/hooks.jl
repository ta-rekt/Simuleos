## -- .. - .-- .-. . .... -- -- -- .. ...
# MARK: sc_sel_hook!
Simuleos.sc_reset_sel_hooks!()
Simuleos.sc_sel_hook!([
    "scope-1",
], 1) do scv::Simuleos.ScopeVariable
    # scv.key == "A"  && return :ignore
    return :include
end

# sc_sel_hook!([
#     "scope-1",
#     ["store.data", "end"]
# ], 1) do scv::Simuleos.ScopeVariable
#     startswith(scv.key, "_") && return :ignore
#     return :include
# end

## -- .. - .-- .-. . .... -- -- -- .. ...
# MARK: sc_call_hook!
Simuleos.sc_reset_call_hooks!()

# MARK: ..init_block
Simuleos.sc_call_hook!([
    "scope-1",
    ["store.data"]
]) do sc::Simuleos.Scope
    
    
    @show sc.vars["it"]
end

