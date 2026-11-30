start_time = time();

lines = readlines("./14.txt")

# part 1
function part_1(lines)
    reactants = Dict{String, Tuple{Int, Vector{Tuple{String, Int}}}}()

    # parse lines into a useful datastrcutre (dict)
    # keys are names of the results of reactions
    # the first element of value tuple is the quantity of the result_name
    # the second element of value tuple is the list of reactants for the reaction
    # reactants are also in tuple form (name, quantity)
    for line in lines
        lr = split(line, " => ")
        result_quantity, result_name = split(last(lr), ' ')
        result_quantity = parse(Int, result_quantity)
        components = split(first(lr), ", ")

        comps = Vector{Tuple{String, Int}}()
        for c in components
            c_quantity, c_name = split(c, ' ')
            push!(comps, (c_name, parse(Int, c_quantity)))
        end

        reactants[result_name] = (result_quantity, comps)
    end

    for (k, v) in reactants
        println(k, ": ", v)
    end

    need = Dict{String, Int}()
    need["FUEL"] = 1
    storage = Dict{String, Int}()

    println(need)

end


part_1(lines)
#part_2(lines)
elapsed_time = time() - start_time
println("Elapsed time: ", elapsed_time, " seconds")