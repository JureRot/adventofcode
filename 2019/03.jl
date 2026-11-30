start_time = time();

lines = readlines("./03.txt")

function write_move(board, x, y, index, dx, dy, amount)
    for _ in 1:amount
        x += dx
        y += dy

        if (board[y, x] == 0 || board[y, x] == index)
            # empty cell or cell of same wire
            board[y, x] = index
        else
            # crossing of wires
            board[y, x] = 3
        end
    end

    return board, x, y
end

function parse_opp(operation)
    direction = first(operation)
    amount = parse(Int, operation[2:end])

    return direction, amount
end

function get_dx_dy(direction)
    dx = 0
    dy = 0

    if (direction == 'U')
        dy = -1
    elseif (direction == 'D')
        dy = 1
    elseif (direction == 'L')
        dx = -1
    elseif (direction == 'R')
        dx = 1
    end

    return dx, dy
end

function move(board, x, y, index, operation)
    direction, amount = parse_opp(operation)

    dx, dy = get_dx_dy(direction)
    board, x, y = write_move(board, x, y, index, dx, dy, amount)

    return board, x, y
end

# part 1
function part_1(lines)
    dimension = 10000
    wire1 = split(lines[1], ',')
    wire2 = split(lines[2], ',')

    board = zeros(Int, 2*dimension, 2*dimension)

    # path of wire 1
    x = dimension
    y = dimension

    for opp in wire1
        board, x, y = move(board, x, y, 1, opp)
    end

    # path of wire 2
    x = dimension
    y = dimension

    for opp in wire2
        board, x, y = move(board, x, y, 2, opp)
    end

    crossings = findall(==(3), board)

    smallest_dist = typemax(Int)

    for idx in crossings
        y, x = Tuple(idx)

        temp_dist = abs(y - dimension) + abs(x - dimension)
        if (temp_dist < smallest_dist)
            smallest_dist = temp_dist
        end
    end

    println("Part 1: ", smallest_dist)
end

function write_move_with_steps(board, x, y, index, step, dx, dy, amount)
    for _ in 1:amount
        x += dx
        y += dy

        # update index dimension
        if (board[index, y, x] == 0)
            # if not already current wire, we update the steps
            board[index, y, x] = step
        end

        # update 3rd dimension (combined wires (same as part 1))
        # 3 is the non-specific dimension for keeping track of both wires
        if (board[3, y, x] == 0 || board[3, y, x] == index)
            # empty cell or cell of same wire
            board[3, y, x] = index
        else
            # crossing of wires
            board[3, y, x] = 3
        end

        step += 1
    end

    return board, x, y, step
end

function move_with_steps(board, x, y, index, operation, step)
    direction, amount = parse_opp(operation)

    dx, dy = get_dx_dy(direction)
    board, x, y, step = write_move_with_steps(board, x, y, index, step, dx, dy, amount)

    return board, x, y, step
end

function part_2(lines)
    # create 2 more dimenision for 2D array of zeros
    # each will hold the path values for each whire
    # than just check all crossings for the smallest combined

    dimension = 10000
    board = zeros(Int, 3, 2*dimension, 2*dimension)
    # one dimension for wire1, one for wire2 and one the same as part 1 so we get easy locations of crossings

    wire1 = split(lines[1], ',')
    wire2 = split(lines[2], ',')
    
    # path of wire 1
    x = dimension
    y = dimension
    step = 1

    for opp in wire1
        board, x, y, step = move_with_steps(board, x, y, 1, opp, step)
    end

    # path of wire 2
    x = dimension
    y = dimension
    step = 1

    for opp in wire2
        board, x, y, step = move_with_steps(board, x, y, 2, opp, step)
    end

    crossings = findall(==(3), board[3, :, :])

    shortest_path = typemax(Int)

    for idx in crossings
        y, x = Tuple(idx)
        
        curr_path = board[1, y, x] + board[2, y, x]

        if (curr_path < shortest_path)
            shortest_path = curr_path
        end
    end

    println("Part 2: ", shortest_path)
end


part_1(lines)
part_2(lines)
elapsed_time = time() - start_time
println("Elapsed time: ", elapsed_time, " seconds")