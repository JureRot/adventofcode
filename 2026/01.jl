start_time = time()

lines = readlines("./01.txt")

# part 1
function part_1(lines)
    ids = Dict{Int, Int}()

    for line in lines
        id = parse(Int, line)
        if (!haskey(ids, id))
            ids[id] = 1
        else
            ids[id] += 1
        end
    end

    ordered_ids = sort(collect(keys(ids)), by = k -> ids[k], rev = true)
    # keys gets the (sort of) of enumerator of keys
    # collects creates a real vector of keys
    # sort would normaly just order them but we add a by condition
    #   where we sort base on the value in the dictionary

    println("Part 1: ", ordered_ids[1]*ordered_ids[2]*ordered_ids[3])
end

# part 2
function part_2(lines)
    # same as part 1, just reversed order
    # should be done better without repeating the code, but its so simple i dont care for now

    ids = Dict{Int, Int}()

    for line in lines
        id = parse(Int, line)
        if (!haskey(ids, id))
            ids[id] = 1
        else
            ids[id] += 1
        end
    end

    ordered_ids = sort(collect(keys(ids)), by = k -> ids[k])
    # only difference is not rev = true

    println("Part 2: ", ordered_ids[1]*ordered_ids[2]*ordered_ids[3])
end

part_1(lines)
part_2(lines)

elapsed_time = time() - start_time
println("Elapsed time: $elapsed_time seconds")