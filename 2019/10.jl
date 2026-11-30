start_time = time();

lines = readlines("./10.txt")
locs = CartesianIndex{2}[]
station_location = Int[]

function reduce_direciton(dx, dy)
    g = gcd(dx, dy) # get greatest common divider
    return (div(dx, g), div(dy, g)) # whole number division
end

# part 1
function part_1(lines)
    rows = Vector{Vector{Bool}}()

    for line in lines
        row = collect(line) .== '#'
        push!(rows, row)
    end

    map = stack(rows; dims=1)
    # transformt vector of vectors (or collection of arrays) in to a matrix (or array with an extra dimension)
    # dims=1 tells which dimension the original araays are laid along (1=rows, 2=columns)

    most_sightlines = 0

    global locs = findall(map) # (y, x) # use global for part 2
    for i in eachindex(locs)
        sightlines = Set{Tuple{Int, Int}}()
        for j in eachindex(locs)
            if (j != i)
                dx = locs[j][2] - locs[i][2]
                dy = locs[j][1] - locs[i][1]
                push!(sightlines, reduce_direciton(dx, dy))
            end
        end

        if (length(sightlines) > most_sightlines)
            most_sightlines = length(sightlines)
            global station_location = [locs[i][2], locs[i][1]] # used for part 2
        end
    end

    println("Part 1: ", most_sightlines)
end

function get_distance(a::Tuple{Int,Int}, b::Tuple{Int,Int})
    return abs(a[1] - b[1]) + abs(a[2] - b[2])
end

# part 2
function part_2(lines)
    # reuse part 1
    # need map, locs (that we need to order), best station_location
    x = station_location[1]
    y = station_location[2]

    filter!(!=(CartesianIndex(y, x)), locs) # remove the selected location of base from all locations

    sightlines_map = Dict{Tuple{Int, Int}, Vector{Tuple{Int, Int}}}()

    for i in locs
        dx = i[2] - x
        dy = i[1] - y

        reduced = reduce_direciton(dx, dy)

        if (haskey(sightlines_map, reduced))
            push!(sightlines_map[reduced], (i[2], i[1]))
        else
            sightlines_map[reduced] = [(i[2], i[1])]
        end
    end

    # sort the locations for each sightline from closest to farthes
    for k in keys(sightlines_map)
        sort!(sightlines_map[k], by = b -> get_distance((x, y), b))
    end

    loc_keys = collect(keys(sightlines_map))
    sort!(loc_keys, by = k -> mod2pi(atan(k[1], -k[2])))
    # atan give the angle from the pozitive horizontal axis between -pi and pi being at 0 at the horizontal axis
    # it would normally be atan(y,x) and it would give the counterclockwise angle from the positive x axis
    # but we swap the x and the y so we get angle in clockwise direction from the positive y axis
    # we also add - to the y coordinate because our y acces points down
    # mod2pi normalizes the values from -pi to pi into 0 to 2pi meaning the negative values (left side in our case) now come at the end
    # this number is than give to the sort function `by k ->` which it uses to sort the values
    #println(loc_keys)

    to_remove = 200
    index = 1 # for loc_keys (needs to wrap back again to beginning)
    last_deleted = Int[]
    while (to_remove > 0)

        if (length(sightlines_map[loc_keys[index]]) > 0)
            last_deleted = popfirst!(sightlines_map[loc_keys[index]])
            to_remove -=1
        end

        # if sightline has not more asteroids, remove it
        # in this case we dont update the index, because nex element is not this element
        if (length(sightlines_map[loc_keys[index]]) == 0)
            deleteat!(loc_keys, index)
        else
            index = mod1(index+1, length(loc_keys))
        end
    end

    println("Part 2: ", 100*(last_deleted[1]-1) + (last_deleted[2]-1)) # -1 because we use julia 1based inexing

end

part_1(lines)
part_2(lines)
elapsed_time = time() - start_time
println("Elapsed time: ", elapsed_time, " seconds")