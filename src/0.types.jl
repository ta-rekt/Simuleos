struct SC_HOOK
    query::Vector
    fun::Function
end

# MARK: ScopeVariable
@kwdef mutable struct ScopeVariable
    key::String
    val::Any = nothing
    src::Union{Nothing, Symbol} = nothing
end
        
# MARK: Scope
struct Scope
    vars::Dict{String, ScopeVariable}
    meta::Dict{String, Any}
end
Scope(vars) = Scope(vars, Dict())
Scope() = Scope(Dict(), Dict())