start_time = time()

line = readline("./02.txt")


function parse_roygbv(char)
    if char == 'r'
        output = 0
    elseif char == 'o'
        output = 1
    elseif char == 'y'
        output = 2
    elseif char == 'g'
        output = 3
    elseif char == 'b'
        output = 4
    elseif char == 'v'
        output = 5
    end

    return output
end

# part 1
function part_1(line)
    position = 0

    for c in line
        color = position % 6
        move = parse_roygbv(c)

        if (color == move) # same letter
            position += 6
        elseif (color < move) # next letter is after it in roygbv sequence
           position += (move - color) 
        else # next letter is before it in the roygbv sequence
            position += (6-color) + move
        end
    end

    println("Part 1: ", position)
end

# part 2
function part_2(line)
    # need to order the input first
    moves = collect(line) # create a vector of characters from string

    order = "rvbgyo"
    ordered = sort(moves, by = c -> findfirst(==(c), order))
    # custom sort by custom order

    position = 0

    for c in ordered
        color = position % 6
        move = parse_roygbv(c)

        if (color == move) # same letter
            position += 6
        elseif (color < move) # next letter is after it in roygbv sequence
           position += (move - color) 
        else # next letter is before it in the roygbv sequence
            position += (6-color) + move
        end
    end

    println("Part 2: ", position)
end

part_1(line)
part_2(line)

elapsed_time = time() - start_time
println("Elapsed time: $elapsed_time seconds")