using Combinatorics
include("Intcode.jl")
# using .Intcode # this makes is so you can call the Intcode methods directly without Intcode.methodname
include("Intcode_old.jl")

start_time = time();

line = readline("./07.txt")


# part 1
function part_1_old(line)
    codes = parse.(Int, split(line, ','))

    perms = collect(permutations(0:4))
    # use library to create all permutations

    largest_thrust = 0

    for p in perms
        input = 0

        for i in 1:5
            # copy of the codes
            temp_codes = copy(codes)

            # clear input and output
            # set input (both)
            IntcodeOld.clear_output_values!()
            IntcodeOld.set_input_value!([p[i], input]) # first one should be set from permutations

            # run program
            temp_codes = IntcodeOld.solve(temp_codes)

            # note output
            input = last(IntcodeOld.get_output_values())
        end

        if (input > largest_thrust)
            largest_thrust = input
        end
    end

    println("Part 1 (old): ", largest_thrust)
end

function part_1(line)
    codes = parse.(Int, split(line, ','))

    perms = collect(permutations(0:4))
    # use library to create all permutations

    largest_thrust = 0

    for p in perms
        input = 0

        for i in 1:5
            m = Intcode.Machine(codes)

            Intcode.set_input_values!(m, [p[i], input])

            # run program
            Intcode.solve!(m)

            # note output
            input = last(Intcode.get_output_values(m))
        end

        if (input > largest_thrust)
            largest_thrust = input
        end
    end

    println("Part 1: ", largest_thrust)
end

# part 2
function part_2(line)
    codes = parse.(Int, split(line, ','))

    perms = collect(permutations(5:9))
    # use library to create all permutations

    # maybe manual iteration for this
    # so iterate first one until it ouputs
    # add this output as an input for second
    # than switch to second and iterate until it outpust
    # ...
    # iterate fifth until it outpust
    # add this ouput as an input for first
    # than switch to first and iterate until it ouputs
    # ...
    # untill they all halt?

    # need separate indexes and codes for each

    # this also needs multiple intances of Intcode running at the same time, which is not possible now

    largest_thrust = 0

    for p in perms
        input = 0

        a = Intcode.Machine(codes)
        Intcode.set_input_values!(a, [p[1], input])
        b = Intcode.Machine(codes)
        Intcode.push_input_value!(b, p[2])
        c = Intcode.Machine(codes)
        Intcode.push_input_value!(c, p[3])
        d = Intcode.Machine(codes)
        Intcode.push_input_value!(d, p[4])
        e = Intcode.Machine(codes)
        Intcode.push_input_value!(e, p[5])

        amps = [a, b, c, d, e]
        i = 1

        while (true)
            # clear this amp
            Intcode.clear_output_values!(amps[i])

            # run current amp until it ouputs
            while (!amps[i].halted && length(Intcode.get_output_values(amps[i])) == 0)
                Intcode.step!(amps[i])
            end

            # exit loop if program ended
            if (amps[i].halted)
                break
            end

            # set input for next amp
            next_i = mod1(i + 1, 5) # builtin modulo that does +1 automatically (because julia is 1 based counting)
            Intcode.push_input_value!(amps[next_i], last(Intcode.get_output_values(amps[i])))

            # switch to next amp
            i = next_i
        end
        
        curr_thrust = last(Intcode.get_output_values(amps[5]))

        if (curr_thrust > largest_thrust)
            largest_thrust = curr_thrust
        end
    end

    println("Part 2: ", largest_thrust)
end


part_1_old(line)
part_1(line)
part_2(line)
elapsed_time = time() - start_time
println("Elapsed time: ", elapsed_time, " seconds")