include("Intcode.jl")
# using .Intcode # this makes is so you can call the Intcode methods directly without Intcode.methodname

start_time = time();

line = readline("./05.txt")

# part 1
function part_1(line)
    codes = parse.(Int, split(line, ','))

    m = Intcode.Machine(codes)

    Intcode.set_input_values!(m, [1])
    # Intcode.set_input_values!(m, 1) also works

    Intcode.solve!(m)
    println("Part 1: ", last(Intcode.get_output_values(m)))
end

#part 2
function part_2(line)
    codes = parse.(Int, split(line, ','))

    m = Intcode.Machine(codes)

    # Intcode.clear_output_values!(m) not necessary here because use assign that overrides
    Intcode.set_input_values!(m, [5])
    # Intcode.set_input_values!(m, 5) also works

    Intcode.clear_output_values!(m) # to clear output of part 1

    Intcode.solve!(m)

    println("Part 2: ", last(Intcode.get_output_values(m)))
end

part_1(line)
part_2(line)
elapsed_time = time() - start_time
println("Elapsed time: ", elapsed_time, " seconds")