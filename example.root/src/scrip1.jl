using bla blo

# let
    # Doing my science
    # - From here into the directionof the PC doing work
    # - we capture its context using Simuleos.jl

    # ContextTree_Info = 
    #       Context of produced data (src -> data) +
    #       Context of user inputted data (user -> data) + 
    #       A single-bitengine of learning for humand (suggest shit the user with a yes/no formatting (or something simple, #OneClipShit) and learn from that) +
    #       src code parsing
    #       ...
    
    # Context Definition (WIP)

    # Coontext: 
    # - is a json like structure. 
    #   - why?
    # 
    # - Context1 + Context2 = Context3
    # 

    # ACCUMULATIVE

    using Distributions

    # monte carlo to compute pi

    ## --.- .- . -.- - . . . -.- . - -- - -- . .,.-. -
    # SCIENCE CODE
    let 
        nsamples = Int(1e18)

        successes = 0
        D = Uniform(-1,1) # assert !changed
        
        for it in 1:nsamples
            x0 = rand(D)
            x1 = rand(D)
            success = x0^2 + x1^2 < 1
            success || continue
            # success territory
            successes += 1
        end

        pi_ = (4 * successes) / nsamples

        @snapshot! "pi:founded"

        # label_asef8767 = "pi:founded"
        # variable space is a dict...

        # It is NOT the coder responsability to deal with 
        # WHAT THAT FUCK YOU NNED FROM THE SIMULATION
        # IT IS ONLY, DOING THE SIMULATION

        # WE MUST REDUCE THE COST OF TRAKING CTX + DATA[BLOB]

        # YOU CAN TAKE NOTES EVERYWHERE


        @show pi_ 

    end

    ## --.- .- . -.- - . . . -.- . - -- - -- . .,.-. -
    
    # TODO: TAREK
    # - make a repo in github
    #   - private

    # I am trying to do this...
    # HERE/wwe5fewf

    # context: I am writing a 3d lattice simulation, trying to change the proposition 
    # probabilities to reflect a new move called kink, in addition to the standard
    # bond add, bond removal

# end