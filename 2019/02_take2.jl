include("Intcode_old.jl")
# using .IntcodeOld # this makes is so you can call the Intcode methods directly without Intcode.methodname

start_time = time();

line = readline("./02.txt")

# part 1
function part_1(line)
    codes = parse.(Int, split(line, ','))

    codes[2] = 12
    codes[3] = 2

    codes = IntcodeOld.solve(codes)

    println("Part 1: ", codes[1])
end

function part_2(line)
    codes = parse.(Int, split(line, ','))

    for x in 0:99, y in 0:99
        index = 1
        temp_codes = copy(codes)

        temp_codes[2] = x
        temp_codes[3] = y

        temp_codes = IntcodeOld.solve(temp_codes)

        if (temp_codes[1] == 19690720)
            println("Part 2: ", 100*x + y)
            break
        end
    end

end

part_1(line)
part_2(line)
elapsed_time = time() - start_time
println("Elapsed time: ", elapsed_time, " seconds")