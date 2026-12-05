start_time = time()

line = readline("./05.txt")


function parse_button(screen, button)
    if (occursin('*', button))
        screen = mw_multiply(screen, parse(Int, button[2:end]))
    elseif (occursin('/', button))
        screen = mw_divide(screen, parse(Int, button[2:end]))
    elseif (occursin("->", button))
        values = split(button, "->")
        screen = mw_replace(screen, values[1], values[2])
    elseif (button == "oct")
        screen = mw_oct(screen)
    elseif (button == "bksp")
        screen = mw_bksp(screen)
    else
        screen = mw_append(screen, parse(Int, button))
    end

    return screen
end

function mw_append(screen, n)
    return 10screen + n # same as 10 * screen + n
end

function mw_multiply(screen, n)
    return screen * n
end

function mw_divide(screen, n)
    return screen ÷ n
end

function mw_replace(screen, a, b)
    return parse(Int, replace(string(screen), a => b))
end

function mw_oct(screen)
    return parse(Int, string(screen, base=8))
    # string(n, base=8) converts number n into a string in base 8
end

function mw_bksp(screen)
    #screen ÷= 10
    return mw_divide(screen, 10)
end

# part 1
function part_1(line)
    found_numbers = Set{Int}()

    matches = eachmatch(r"\[([^\]]*)\]", line)
    # match everything between [ and ] into a group
    buttons = []
    for m in matches
        push!(buttons, m[1])
        # m[1] is the value of the first group captured
        # we only capture one group so we always address m[1]
    end

    #=
    ones = [t for t in Iterators.product(1:length(buttons))]
    twos = [t for t in Iterators.product(1:length(buttons), 1:length(buttons))]
    threes = [t for t in Iterators.product(1:length(buttons), 1:length(buttons), 1:length(buttons))]
    =#
    cart_prod = [t for k in 1:3 for t in Iterators.product(ntuple(_ -> 1:length(buttons), k)...)]
    # ntuple(f, k) creates a tuple of length k of calling the f(1), f(2), ..., f(k)
    # in our case it is annoymous function so it always just returns the range 1:len(buttons)
    # this is the same as above (1:len(b)), (1:len(b), 1:len(b)), (1:len(b), 1:len(b), 1:len(b))
    # iterators product creates the cartesian product of those
    # and the stuff infront is just to collect it in an array
    # so basically a double for loop for k in 1:3, for t in procut and we collect the inner t

    for p in cart_prod
        screen = 0

        for i in p
            screen = parse_button(screen, buttons[i])
        end
        push!(found_numbers, screen)

    end
    
    println("Part 1: ", sum(found_numbers))
end

function part_2(line)
    # different approach
    # we dont always start with screen showing 0 like part 1
    # here we will construct a "tree" of number that can be reached from 0

    # start with 0 and press each button on it to get all the values that can be gotten from it
    # then take any of those numbers and press each button on IT
    # repeat until you tried all of them

    found_numbers = Set{Int}(0)
    to_check = Set{Int}(0)

    matches = eachmatch(r"\[([^\]]*)\]", line)
    buttons = [m[1] for m in matches]
    # same as above but without the explicit for loop

    while (length(to_check) > 0)
        # take one element from to_check to set it to screen
        curr = pop!(to_check)

        for i in buttons
            screen = parse_button(curr, i)

            # only 4 digits on the display
            if (screen > 9999)
                continue
            end

            #if (!(screen in found_numbers))
            if (screen ∉ found_numbers)
                push!(to_check, screen)
            end
            push!(found_numbers, screen)
        end
    end

    println("Part 2: ", sum(found_numbers))
end

part_1(line)
part_2(line)

elapsed_time = time() - start_time
println("Elapsed time: $elapsed_time seconds")