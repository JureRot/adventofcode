start_time = time();

lines = readlines("./06.txt")


# part 1
#=
function part_1(lines)
    map = Dict{String, String}()
    map["COM"] = ""
    # key = object that orbits
    # value = center around which it orbits

    for line in lines
        instruction = split(line, ')')
        center = instruction[1]
        orbit = instruction[2]

        map[orbit] = center
    end

    for (k, v) in map
        println("$v <- $k")
    end

    # this work but is not usable
    # we need centers to be keys, not values so we can BFS on that
end
=#

mutable struct Orbits
    orbits::Vector{String}
    num::Int
end

function count_orbits(map, center)
    count = 0

    for i in map[center].orbits
        if (!haskey(map, i))
            # is leaf
            count += 1
        else
            if (map[i].num == 0)
                map = count_orbits(map, i)
            end

            count += map[i].num + 1
        end
    end

    map[center].num = count

    return map
end

function part_1(lines)
    map = Dict{String, Orbits}()

    for line in lines
        instruction = split(line, ')')
        center = instruction[1]
        orbit = instruction[2]

        if (haskey(map, center))
            push!(map[center].orbits, orbit)
        else
            map[center] = Orbits([orbit], 0)
        end

    end

    count_orbits(map, "COM")

    num_orbits = 0
    for (k, v) in map
        num_orbits += v.num
    end

    println("Part 1: ", num_orbits)
end

function construct_path(map, node, path)
    if (haskey(map, node))
        push!(path, map[node])
        path = construct_path(map, map[node], path)
    end

    return path
end

function find_first_matching(a, b)
    len_a = length(a)
    len_b = length(b)

    for i in 0:min(len_a, len_b)
        if (a[len_a-i] != b[len_b-i])
            return len_a-i, len_b-i
        end
    end
    
    return -1, -1
end

# part 2
function part_2(lines)
    map = Dict{String, String}()
    # key = object
    # value = what it is orbiting around
    # reverse as part 1

    for line in lines
        instruction = split(line, ')')
        center = instruction[1]
        orbit = instruction[2]

        map[orbit] = center

    end

    you_path = construct_path(map, "YOU", [])
    san_path = construct_path(map, "SAN", [])

    you_len, sen_len = find_first_matching(you_path, san_path)

    println("Part 2: ", you_len + sen_len)
end

part_1(lines)
part_2(lines)
elapsed_time = time() - start_time
println("Elapsed time: ", elapsed_time, " seconds")