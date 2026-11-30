module IntcodeOld

export set_input_value, push_input_value, get_output_values, clear_output_values, add, mul, iteration, solve

# value to use as an input
# sort of like a state
const input_values = Int[]

# values set as an output
const output_values = Int[]

function set_input_value!(input)
    empty!(input_values) # empties
    append!(input_values, input) # and sets the new array
end

function push_input_value!(input)
    push!(input_values, input) # pushes new value to the end
end


# addition
function add(array, index, parameters)
    # if parameter set we read direct value, else we read value at that address
    a = parameters[1] ? array[index+1] : array[array[index+1]+1]
    b = parameters[2] ? array[index+2] : array[array[index+2]+1]

    index_c = array[index+3]
    array[index_c+1] = a + b

    return array, index+4
end

# multiplication
function mul(array, index, parameters)
    a = parameters[1] ? array[index+1] : array[array[index+1]+1]
    b = parameters[2] ? array[index+2] : array[array[index+2]+1]

    index_c = array[index+3]
    array[index_c+1] = a * b

    return array, index+4
end

# reading input
function input(array, index, parameters)
    array[array[index+1]+1] = popfirst!(input_values)

    return array, index+2
end

# writing output
function output(array, index, parameters)
    output = parameters[1] ? array[index+1] : array[array[index+1]+1]
    push!(output_values, output)

    return array, index+2
end

function get_output_values()
    output_values
end

function clear_output_values!()
    empty!(output_values)
end

# jump if true (jump if not zero)
function jnz(array, index, parameters)
    a = parameters[1] ? array[index+1] : array[array[index+1]+1]
    b = parameters[2] ? array[index+2] : array[array[index+2]+1]

    if (a != 0)
        return array, b+1
    end

    return array, index+3
end

# jump if false (jump if zero)
function jz(array, index, parameters)
    a = parameters[1] ? array[index+1] : array[array[index+1]+1]
    b = parameters[2] ? array[index+2] : array[array[index+2]+1]

    if (a == 0)
        return array, b+1
    end

    return array, index+3
end

# less than
function lt(array, index, parameters)
    a = parameters[1] ? array[index+1] : array[array[index+1]+1]
    b = parameters[2] ? array[index+2] : array[array[index+2]+1]

    index_c = array[index+3]
    array[index_c+1] = a < b ? 1 : 0

    return array, index+4
end

# equals
function eq(array, index, parameters)
    a = parameters[1] ? array[index+1] : array[array[index+1]+1]
    b = parameters[2] ? array[index+2] : array[array[index+2]+1]

    index_c = array[index+3]
    array[index_c+1] = a == b ? 1 : 0

    return array, index+4
end

function iteration(array, index)
    operation = lpad(string(array[index]), 5, '0')
    opp_code = operation[4:end]
    parameters = Bool.(parse.(Int, [operation[3], operation[2], operation[1]]))
    # this could be done with something like parameters = [operation[3], operation[2], operation[1]] .== "1"
    # but it doesnt seem to work
    # the idea: broadcast == operation to each element meaning each element is replaces with true or false based on if == 1
    # e.g.: ["1", "0", "1"] -> [true, false, true]

    if (opp_code == "01")
        array, index = add(array, index, parameters)
    elseif (opp_code == "02")
        array, index = mul(array, index, parameters)
    elseif (opp_code == "03")
        array, index = input(array, index, parameters)
    elseif (opp_code == "04")
        array, index = output(array, index, parameters)
    elseif (opp_code == "05")
        array, index = jnz(array, index, parameters)
    elseif (opp_code == "06")
        array, index = jz(array, index, parameters)
    elseif (opp_code == "07")
        array, index = lt(array, index, parameters)
    elseif (opp_code == "08")
        array, index = eq(array, index, parameters)
    elseif (opp_code == "99")
        return array, 0
    else
        error("Unknown instruction")
        return nothing, -1
    end

    return array, index
end

function solve(array)
    index = 1
    while (index > 0)
        array, index = iteration(array, index)
    end

    return array
end

end