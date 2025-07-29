# Basic functionality relating with the scope
# Scope: The current set of variables 'visible' in a line
# Functionalities: 
# - capturing: returns all scope variables
# - injecting: inject an scope into the julia 
# - filtering: specify tracked variables in a file somewhere?
# - asserting interface: march the scope to a pattern

# -- .- .-- -. . ---- .- .- . -.. - -- -.. --- -...
# MARK: st_rawscope
function _sc_rawscope_ex()
    return quote
        let
            local _loc = Base.@locals  # local scope variables
            local _names = names(Main; imported = false)  # global scope excluding imports
            local _glob = Dict{Symbol, Any}()
            for f in _names
                isdefined(Main, f) || continue
                _glob[f] = getfield(Main, f)
            end
            local _scope = Dict{String, Simuleos.ScopeVariable}()

            for (k, v) in _glob
                k = string(k)
                _scope[k] = Simuleos.ScopeVariable(;
                    key = k,
                    val = v, 
                    src = :glob,
                )
            end

            for (k, v) in _loc
                k = string(k)
                _scope[k] = Simuleos.ScopeVariable(;
                    key = k,
                    val = v, 
                    src = :local,
                )
            end
            
            # Extract file metadata and add it to the scope dictionary
            # local _file = $(__source__.file) # filename
            # local _line = $(__source__.line) # line
            _meta = Dict{String, Any}()
            # _meta["__file__"] = _file
            # _meta["__line__"] = _line
            # # _meta["__ttag__"] = time()
            # _meta["__dir__"] = dirname(_file)
            
            # @show _meta

            # save time and do not hash
            Simuleos.Scope(_scope, _meta)
        end
    end |> esc
end

macro sc_rawscope()
    return _sc_rawscope_ex()
end

# MARK: sc_scope
macro sc_scope(lb = "")
    quote
        let
            # create label
            isempty($(lb)) || Simuleos.@sc_label $(lb)
            local rsc = Simuleos.@sc_rawscope()
            Simuleos.sc_check_for_local_label(rsc)
            Simuleos.sc_run_sel_hooks(rsc)
        end
    end |> esc
end

# MARK: st_show_scope
# TODO/ pretty print this (use StyledString) 
macro sc_show_scope(lb="")
    quote 
        let
            sc = sc_scope($(lb))
            println(sc)
        end
    end |> esc
end

