using Plots
include("Intcode.jl")

start_time = time();

line = readline("./11.txt")

mutable struct Robot
    x::Int
    y::Int
    direction::Int # 0=up, 1=right, 2=down, 3=left
end

function move_robot!(robot, command)
    if (command == 0)
        #left
        robot.direction = mod(robot.direction-1, 4)
    else
        # right
        robot.direction = mod(robot.direction+1, 4)
    end

    if robot.direction == 0; robot.y -= 1
    elseif robot.direction == 1; robot.x += 1
    elseif robot.direction == 2; robot.y += 1
    elseif robot.direction == 3; robot.x -= 1
    end
end

# part 1
function part_1(line)
    codes = parse.(Int, split(line, ','))

    dimension = 100
    map = zeros(Int, 2, 2*dimension, 2*dimension)

    robot = Robot(dimension, dimension, 0)

    # 2 layers of a 2d array
    # all both zeros at the start
    # first layer is for colors
    # second layer is a counter how many times the cell was written to
    # than use intcode to manyually step 

    m = Intcode.Machine(codes)

    while (!m.halted)
        # set input
        Intcode.set_input_values!(m, map[1, robot.y, robot.x])

        # do the step
        while (length(Intcode.get_output_values(m)) < 2 && !m.halted)
            Intcode.step!(m)
        end

        if (m.halted)
            break
        end

        # read the outpu
        command = Intcode.get_output_values(m)

        # pain the cell accordingly (both layers)
        map[1, robot.y, robot.x] = command[1]
        map[2, robot.y, robot.x] += 1

        # move the robot accordingly
        move_robot!(robot, command[2])

        # clear output
        Intcode.clear_output_values!(m)
    end

    println("Part 1: ", count(>(0), map[2, :, :]))
end

# part 2
function part_2(line)
    # very similar to part 1 just start on a white tile
    # and instead of count of painted we need to display

    codes = parse.(Int, split(line, ','))

    dimension = 100
    map = zeros(Int, 2*dimension, 2*dimension)
    map[dimension, dimension] = 1

    robot = Robot(dimension, dimension, 0)

    # 2 layers of a 2d array
    # all both zeros at the start
    # first layer is for colors
    # second layer is a counter how many times the cell was written to
    # than use intcode to manyually step 

    m = Intcode.Machine(codes)

    while (!m.halted)
        Intcode.set_input_values!(m, map[robot.y, robot.x])

        # do the step
        while (length(Intcode.get_output_values(m)) < 2 && !m.halted)
            Intcode.step!(m)
        end

        if (m.halted)
            break
        end

        # read the outpu
        command = Intcode.get_output_values(m)

        # pain the cell accordingly (both layers)
        map[robot.y, robot.x] = command[1]

        # move the robot accordingly
        move_robot!(robot, command[2])

        # clear output
        Intcode.clear_output_values!(m)
    end

    flattened_plot = heatmap(map, color=:grays, clims=(0, 1), aspect_ratio=:equal, yflip=true)
    display(flattened_plot)
end


part_1(line)
part_2(line)
elapsed_time = time() - start_time
println("Elapsed time: ", elapsed_time, " seconds")