include("Intcode.jl")
# using .Intcode # this makes is so you can call the Intcode methods directly without Intcode.methodname

start_time = time();

line = readline("./02.txt")

# part 1
function part_1(line)
    codes = parse.(Int, split(line, ','))

    codes[2] = 12
    codes[3] = 2

    m = Intcode.Machine(codes)

    Intcode.solve!(m)

    println("Part 1: ", get(m.memory, 0, nothing))
end

function part_2(line)
    codes = parse.(Int, split(line, ','))

    for x in 0:99, y in 0:99
        temp_codes = copy(codes)

        temp_codes[2] = x
        temp_codes[3] = y

        m = Intcode.Machine(temp_codes)

        Intcode.solve!(m)

        if (get(m.memory, 0, nothing) == 19690720)
            println("Part 2: ", 100*x + y)
            break
        end
    end

end

part_1(line)
part_2(line)
elapsed_time = time() - start_time
println("Elapsed time: ", elapsed_time, " seconds")