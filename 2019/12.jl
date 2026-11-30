start_time = time();

lines = readlines("./12.txt")

mutable struct Moon
    x::Int
    y::Int
    z::Int
    vx::Int
    vy::Int
    vz::Int
    starting_state::NTuple{6, Int}
end

Moon(x, y, z, vx, vy, vz) = Moon(x, y, z, vx, vy, vz, (x, y, z, vx, vy, vz))

function update_velocity!(origin::Moon, satelite::Moon)
    if (origin.x < satelite.x)
        origin.vx += 1
    elseif (origin.x > satelite.x)
        origin.vx -= 1
    end

    if (origin.y < satelite.y)
        origin.vy += 1
    elseif (origin.y > satelite.y)
        origin.vy -= 1
    end

    if (origin.z < satelite.z)
        origin.vz += 1
    elseif (origin.z > satelite.z)
        origin.vz -= 1
    end
end

function update_position!(moon::Moon)
    moon.x += moon.vx
    moon.y += moon.vy
    moon.z += moon.vz
end

function get_potential_energy(moon::Moon)
    return abs(moon.x) + abs(moon.y) + abs(moon.z)
end

function get_kinetic_energy(moon::Moon)
    return abs(moon.vx) + abs(moon.vy) + abs(moon.vz)
end

function get_total_energy(moon::Moon)
    return get_potential_energy(moon) * get_kinetic_energy(moon)
end

# part 1
function part_1(lines)
    moons = Moon[]
    t = 1000

    for line in lines
        stripped = replace(line,
            "<x=" => "",
            ", y=" => ";",
            ", z=" => ";",
            ">" => ""
            )
        x, y, z = parse.(Int, split(stripped, ';'))

        push!(moons, Moon(x, y, z, 0, 0, 0))
    end

    for _ in 1:t
        for i in 1:(length(moons)-1)
            for j in (i+1):length(moons)
                if (i != j)
                    # update velocities of both moons
                    update_velocity!(moons[i], moons[j])
                    update_velocity!(moons[j], moons[i])
                end
            end
        end

        #update positions of all moons
        for moon in moons
            update_position!(moon)
        end
    end

    total_energy = 0
    for moon in moons
        total_energy += get_total_energy(moon)
    end
    
    println("Part 1: ", total_energy)
end

function check_state(moon::Moon)
    curr_state = (moon.x, moon.y, moon.z, moon.vx, moon.vy, moon.vz)
    return curr_state == moon.starting_state
end

# part 2
function part_2(lines)
    moons = Moon[]
    t = 0

    for line in lines
        stripped = replace(line,
            "<x=" => "",
            ", y=" => ";",
            ", z=" => ";",
            ">" => ""
            )
        x, y, z = parse.(Int, split(stripped, ';'))

        push!(moons, Moon(x, y, z, 0, 0, 0))
    end
    
    while (true)
        for i in 1:(length(moons)-1)
            for j in (i+1):length(moons)
                if (i != j)
                    # update velocities of both moons
                    update_velocity!(moons[i], moons[j])
                    update_velocity!(moons[j], moons[i])
                end
            end
        end

        # update t
        t += 1

        returned_to_start = Bool[]
        for moon in moons
            # update position
            update_position!(moon)
            
            # update state
            push!(returned_to_start, check_state(moon))
        end

        if (all(returned_to_start))
            break
        end
    end

    println("Part 2: ", t)
end

function get_states_by_dimension(moons)
    x_state =Tuple{Int, Int}[]
    y_state =Tuple{Int, Int}[]
    z_state =Tuple{Int, Int}[]
    for moon in moons
        push!(x_state, (moon.x, moon.vx))
        push!(y_state, (moon.y, moon.vy))
        push!(z_state, (moon.z, moon.vz))
    end

    return x_state, y_state, z_state
end

# part 2 take 2
function part_2_take2(lines)
    # x, y and z are independent
    # so figure out how long it takes for each axis to repeat itself and find the least common multiple
    # by axis is meant x for all stars

    moons = Moon[]
    t = 0

    for line in lines
        stripped = replace(line,
            "<x=" => "",
            ", y=" => ";",
            ", z=" => ";",
            ">" => ""
            )
        x, y, z = parse.(Int, split(stripped, ';'))

        push!(moons, Moon(x, y, z, 0, 0, 0))
    end

    # set initial states for each dimension
    x_repeated = 0
    y_repeated = 0
    z_repeated = 0
    x_initial_state, y_initial_state, z_initial_state = get_states_by_dimension(moons)

    while (x_repeated==0 || y_repeated==0 || z_repeated==0)
        for i in 1:(length(moons)-1)
            for j in (i+1):length(moons)
                if (i != j)
                    # update velocities of both moons
                    update_velocity!(moons[i], moons[j])
                    update_velocity!(moons[j], moons[i])
                end
            end
        end

        for moon in moons
            # update position
            update_position!(moon)
        end

        # update t
        t += 1

        # check states
        x_curr_state, y_curr_state, z_curr_state = get_states_by_dimension(moons)
        if (x_repeated==0 && isequal(x_curr_state, x_initial_state))
            x_repeated = t
        end
        if (y_repeated==0 && isequal(y_curr_state, y_initial_state))
            y_repeated = t
        end
        if (z_repeated==0 && isequal(z_curr_state, z_initial_state))
            z_repeated = t
        end
    end

    println("Part 2: ", lcm(x_repeated, y_repeated, z_repeated))
end

part_1(lines)
#part_2(lines) # this takes way too long
part_2_take2(lines) # this takes way too long
elapsed_time = time() - start_time
println("Elapsed time: ", elapsed_time, " seconds")