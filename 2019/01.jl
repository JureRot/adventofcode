start_time = time();

lines = readlines("./01.txt")

# part 1
function part_1(lines)
    sum = 0

    for line in lines
        sum += floor(Int, parse(Int, line) / 3) - 2
        # floor(Int, value) returns int instead of a floored float
    end

    println("Part 1: ", sum)
end

function calculate_fuel(weight)
    max(0, floor(Int, weight / 3) - 2)
end

# part 2
function part_2(lines)
    sum = 0

    for line in lines
        fuel = calculate_fuel(parse(Int, line))
        sum += fuel

        while (fuel > 0)
            fuel = calculate_fuel(fuel)
            sum += fuel
        end
    end

    println("Part 2: ", sum)
end

part_1(lines)
part_2(lines)
elapsed_time = time() - start_time
println("Elapsed time: ", elapsed_time, " seconds")

# other way of timing things
#=
@time begin
    println("neki")
end
=#