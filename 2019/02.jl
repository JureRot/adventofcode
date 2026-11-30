start_time = time();

line = readline("./02.txt")

function intcode_add(array, start_index)
    index_a = array[start_index+1]
    index_b = array[start_index+2]
    index_c = array[start_index+3]

    a = array[index_a+1]
    b = array[index_b+1]

    array[index_c+1] = a + b

    return array
end

function intcode_mul(array, start_index)
    index_a = array[start_index+1]
    index_b = array[start_index+2]
    index_c = array[start_index+3]

    a = array[index_a+1]
    b = array[index_b+1]

    array[index_c+1] = a * b

    return array
end

function iteration(array, index)
    if (array[index] == 1)
        array = intcode_add(array, index)
    elseif (array[index] == 2)
        array = intcode_mul(array, index)
    elseif (array[index] == 99)
        return array, 0
    else
        error("Unknown instruction")
        return nothing, -1
    end

    return array, index+4
end

# part 1
function part_1(line)
    # JULIA IS 1-BASED INDEXED!!
    index = 1
    codes = parse.(Int, split(line, ','))
    # parse.() is broadcasting the method
    # broadcasting means that the function or operation will be applied to each element of array or collection individually
    # this is equivalent to map() but can also be applied to other non-function operations like + or ^ or many more
    # other way of achieving this would be to write a loop

    codes[2] = 12
    codes[3] = 2

    while (index > 0)
        codes, index = iteration(codes, index)
    end

    println("Part 1: ", codes[1])
end

function part_2(line)
    # appraoch a
    # brute force
    # double for loop to check until first one matches

    codes = parse.(Int, split(line, ','))

    for x in 0:99, y in 0:99
        index = 1
        temp_codes = copy(codes)

        temp_codes[2] = x
        temp_codes[3] = y

        while (index > 0)
            temp_codes, index = iteration(temp_codes, index)
        end

        if (temp_codes[1] == 19690720)
            println("Part 2: ", 100*x + y)
            break
        end
    end

end

function part_2_optimised(line)
    # approach b
    # system of linear equation
    # check how much the noun changes the result from 0,0 to 1,0
    # check how much the verb changes the result from 0,0 to 0,1
    # than you have 0*noun + 0*verb + remainder = a
    # 1*noun + 0*verb + remainder = b
    # 0*noun + 1*verb + remainder = c
    # than solve for Xnoun + Yverb = 19690720

    codes = parse.(Int, split(line, ','))

    # first equation 0*noun + 0*verb + remainder = a  =>  remainder = a
    index = 1
    arr1 = copy(codes)
    arr1[2] = 0
    arr1[3] = 0
    while (index > 0)
        arr1, index = iteration(arr1, index)
    end
    a = arr1[1]

    # second equaton equation 1*noun + 0*verb + remainder = b  =>  noun + a = b
    index = 1
    arr2 = copy(codes)
    arr2[2] = 1
    arr2[3] = 0
    while (index > 0)
        arr2, index = iteration(arr2, index)
    end
    b = arr2[1]

    # third equaton equation 0*noun + 1*verb + remainder = c  =>  verb + a = c
    index = 1
    arr3 = copy(codes)
    arr3[2] = 0
    arr3[3] = 1
    while (index > 0)
        arr3, index = iteration(arr3, index)
    end
    c = arr3[1]

    # constructed system of linear equations
    system = [
        0 0 1 # first equation
        1 0 1 # second equation
        0 1 1 # third equation
    ]

    results = [a, b, c]

    # solve for noun, verb, remainder
    noun, verb, remainder = round.(Int, system \ results)

    # target for final equation N*noun + M*verb + z = target
    target = 19690720

    #remove the constant remainder
    remaining = target - remainder

    # find N and M, choosing the largest N
    N = remaining ÷ noun # whole numbe rdivision (same as N = div(remaining, noun))
    M = remaining % noun

    println("Part 2 (optimized): ", 100*N + M)
end

part_1(line)
part_2(line)
part_2_optimised(line)
elapsed_time = time() - start_time
println("Elapsed time: ", elapsed_time, " seconds")