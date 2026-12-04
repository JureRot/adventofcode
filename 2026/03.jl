start_time = time()

lines = readlines("./03.txt")

# part 1
function part_1(lines, print = true)
    # for each row we save indexes of locations of trees
    # than compare rows if they match
    map = Vector{Vector{Int}}()
    num_squares = 0

    for line in lines
        push!(map, findall(==('#'), line))
    end

    for i in 1:(length(map)-1), j in (i+1):length(map)
        dist = j - i

        for x in map[i]
            if (x in map[j])
                potential = x + dist

                if (potential in map[i] && potential in map[j])
                    num_squares += 1
                end
            end
        end
    end

    if (print)
        println("Part 1: ", num_squares)
    else
        return num_squares
    end
end

# part 2
function part_2(lines)
    #TODO: Needs understading and explanation

    map = Vector{Vector{Int}}()
    num_squares = 0

    for line in lines
        push!(map, findall(==('#'), line))
    end

    for i in 1:(length(map)-1), j in (i+1):length(map)
        vert_dist = j - i

        for x in map[i], y in map[j]
            # so we dont count double
            if (x > y)
                continue
            end

            horiz_dist = y - x

            # check if center between two points is not int / halfce
            if (isodd(vert_dist + horiz_dist))
                continue
            end

            # check if other 2 corners exist
            # get correct rows (trig)
            Arow = i + div(vert_dist - horiz_dist, 2)
            Acol = x + div(horiz_dist + vert_dist, 2)

            Brow = i + div(vert_dist + horiz_dist, 2)
            Bcol = x + div(horiz_dist - vert_dist, 2)


            if (any(<=(0), (Arow, Acol, Brow, Bcol))
                || any(>(length(map)), (Arow, Acol, Brow, Bcol))
                || (Arow == Brow && Acol == Bcol))
                continue
            end

            if (Acol in map[Arow] && Bcol in map[Brow])
                #println("($x,$i) ($y,$j) -> ($Acol,$Arow) ($Bcol,$Brow)")
                num_squares += 1
            end
        end
    end

    println("Part 2: ", num_squares)
end


part_1(lines)
part_2(lines)

elapsed_time = time() - start_time
println("Elapsed time: $elapsed_time seconds")