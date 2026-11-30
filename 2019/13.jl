include("Intcode.jl")

start_time = time();

line = readline("./13.txt")


# part 1
function part_1!(line)
    codes = parse.(Int, split(line, ','))

    m = Intcode.Machine(codes)

    Intcode.solve!(m)

    result = Intcode.get_output_values(m)
    println(typeof(result))
    result_iterator = collect(Iterators.partition(result, 3))

    num_blocks = 0

    for i in result_iterator
        if (i[3] == 2) # 2 is a block tile
            num_blocks +=1
        end

        # for part 2
        if (i[1] > x_dim)
            global x_dim =i[1]
        end
        if (i[2] > y_dim)
            global y_dim =i[2]
        end
    end

    println("Part 1: ", num_blocks)
end

#=
function print_screen(screen)
    for y in axes(screen, 1)
        for x in axes(screen, 2)
            if (screen[y, x]==0); print(" ")
            elseif (screen[y, x]==1); print("#")
            elseif (screen[y, x]==2); print("X")
            elseif (screen[y, x]==3); print("_")
            elseif (screen[y, x]==4); print("o")
            end
        end
        println()
    end
    println("-------------------")
end
=#

# part 2
function part_2(line, x_dim, y_dim)
    # maybe we actually need to simulate for part 2

    codes = parse.(Int, split(line, ','))
    codes[1] = 2
    screen = zeros(Int, y_dim+1, x_dim+1)
    score = 0

    m = Intcode.Machine(codes)

    while (!m.halted) # maybe checking if any blocks, not if halted
        # check ball an paddle positions and set input
        ball_loc = findfirst(==(4), screen)
        paddle_loc = findfirst(==(3), screen)
        if (!isnothing(ball_loc) && !isnothing(paddle_loc))
            if (ball_loc[2] == paddle_loc[2])
                Intcode.set_input_values!(m, 0)
            elseif (ball_loc[2] < paddle_loc[2])
                # ball is to the left -> go left
                Intcode.set_input_values!(m, -1)
            elseif (ball_loc[2] > paddle_loc[2])
                # ball is to the right -> go right
                Intcode.set_input_values!(m, 1)
            end
        end

        while (length(Intcode.get_output_values(m)) < 3 && !m.halted)
            Intcode.step!(m)
        end

        if (m.halted)
            break
        end

        x, y, op = Intcode.get_output_values(m)
        Intcode.clear_output_values!(m)

        if (x == -1 && y == 0)
            score = op
        else
            x += 1
            y += 1
            screen[y, x] = op
            #print_screen(screen)
        end
    end

    println("Part 2: ", score)
end

x_dim = 0
y_dim = 0

part_1!(line)
part_2(line, x_dim, y_dim)
elapsed_time = time() - start_time
println("Elapsed time: ", elapsed_time, " seconds")