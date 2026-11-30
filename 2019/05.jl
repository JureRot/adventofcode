include("Intcode_old.jl")
# using .Intcode # this makes is so you can call the Intcode methods directly without Intcode.methodname

start_time = time();

line = readline("./05.txt")

# part 1
function part_1(line)
    codes = parse.(Int, split(line, ','))

    IntcodeOld.set_input_value!([1])
    # IntcodeOld.set_input_value!(1) also works

    codes = IntcodeOld.solve(codes)
    println("Part 1: ", last(IntcodeOld.get_output_values()))
end

#part 2
function part_2(line)
    codes = parse.(Int, split(line, ','))

    # IntcodeOld.clear_output_values!() not necessary here because use assign that overrides
    IntcodeOld.set_input_value!([5])
    # IntcodeOld.set_input_value!(5) also works

    IntcodeOld.clear_output_values!() # to clear output of part 1

    codes = IntcodeOld.solve(codes)

    println("Part 2: ", last(IntcodeOld.get_output_values()))
end

part_1(line)
part_2(line)
elapsed_time = time() - start_time
println("Elapsed time: ", elapsed_time, " seconds")