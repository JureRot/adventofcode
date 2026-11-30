start_time = time();

line = readline("./04.txt")

function get_smallest_nondecreasing(counter)
    digit = counter[1]

    for i in 2:length(counter)
        if (counter[i] < digit)
            counter[i] = digit
        end
        digit = counter[i]
    end

    return counter
end

function increase_counter(counter)
    i = findlast(<(9), counter)

    if (isnothing(i))
        return nothing # max value reached, only 9s
    end

    counter[i] += 1

    for n in i:length(counter)
        counter[n] = counter[i]
    end

    return counter
end

function has_adjacent(counter)
    digit = counter[1]

    for i in 2:length(counter)
        curr_digit= counter[i]
        if (curr_digit == digit)
            return true
        end
        digit = curr_digit
    end

    return false
end

function adjacent_count(counter)
    digit = counter[1]
    count = Set()
    curr = 1

    for i in 2:length(counter)
        curr_digit= counter[i]
        if (curr_digit == digit)
            curr += 1
        end

        if (curr_digit != digit)
            push!(count, curr)
            curr = 1
            digit = curr_digit
        end
    end

    push!(count, curr)

    return count
end

function array_to_number(array)
    return foldl((acc, x) -> 10acc + x, array)
end

# part 1
function part_1(line)
    # instead of checking all numers in the range for 2 criteria
    # maybe it is better to create the numbers and check if they satisfy the range

    range = parse.(Int, split(line, '-'))

    counter = reverse(digits(range[1], pad=6))
    counter = get_smallest_nondecreasing(counter)
    # set a counter to the smallest possible

    num_acceptable = 0

    while (!isnothing(counter) && array_to_number(counter)<=range[2])
        if (has_adjacent(counter))
            num_acceptable += 1
        end
        counter = increase_counter(counter)
    end

    println("Part 1: ", num_acceptable)
end

function part_2(line)
    # similar to part 1 but stricter has adjacent
    # now needs exactly 2 somewhere in the number

    range = parse.(Int, split(line, '-'))

    counter = reverse(digits(range[1], pad=6))
    counter = get_smallest_nondecreasing(counter)

    num_acceptable = 0

    while (!isnothing(counter) && array_to_number(counter)<=range[2])
        if (2 in adjacent_count(counter))
            num_acceptable += 1
        end
        counter = increase_counter(counter)
    end

    println("Part 2: ", num_acceptable)
end

part_1(line)
part_2(line)
elapsed_time = time() - start_time
println("Elapsed time: ", elapsed_time, " seconds")