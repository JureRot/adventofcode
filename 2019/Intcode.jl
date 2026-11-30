module Intcode

export Machine, set_input_values!, push_input_value!, get_output_values, clear_output_values!, step!, solve!

const Word = Int128 # change to BigInt if not enought (but will be slower)

mutable struct Machine
    memory::Dict{Int, Word}
    index::Int
    base::Int
    inputs::Vector{Word}
    outputs::Vector{Word}
    halted::Bool
end

# constructor
function Machine(program::AbstractVector{<:Integer})
# if we used `function Machine(program::Vector{Word})` we would need to pass Int128 in it
# meaning that in the scripts we would have to parse.(Int128, ...)
# this just means that it can take in any type of integer
    mem = Dict{Int, Word}(i-1 => Word(v) for (i, v) in enumerate(program))
    # this is the same as
    # mem = Dict{Int, Word}()
    # for (i, v) in enumerate(program) # enumerate just adds indexes to array values or enumerable
    #   mem[i-1] = Word(v)
    # end
    Machine(mem, 0, 0, Word[], Word[], false)
    # initalizes the state/object
    # copy is used so machines dont share the same codes
end


# input
function set_input_values!(m::Machine, values)
    empty!(m.inputs) # empties
    append!(m.inputs, values) # and sets the new memory
end

function push_input_value!(m::Machine, value)
    push!(m.inputs, value) # pushes new value to the end
end

# output
function get_output_values(m::Machine)
    m.outputs
end

function clear_output_values!(m::Machine)
    empty!(m.outputs)
end

# helpers
function read_memory(m::Machine, address::Integer)
    get(m.memory, Int(address), zero(Word)) # zero(Word) is a default value
end

function write_memory(m::Machine, address::Integer, value::Integer)
    a = Int(address)

    if (a < 0)
        error("Negative address access")
    end

    m.memory[a] = Word(value)
end

function read_param(m::Machine, n, modes)
    # if parameter set we read direct value (raw), else we read value at that address
    mode = modes[n]
    if (mode == 0)
        # position mode (this is the address of the value)
        return read_memory(m, read_memory(m, m.index + n))
    elseif (mode == 1)
        # immediate mode (this is the value)
        return read_memory(m, m.index + n)
    elseif (mode == 2) 
        # relative mode (base + this is the address of the value)
        return read_memory(m, m.base + read_memory(m, m.index + n))
    end
end

function write_param!(m::Machine, n, modes, value)
    mode = modes[n]
    if (mode == 0)
        # position mode (this is the address to write to)
        write_memory(m, read_memory(m, m.index + n), value)
    elseif (mode == 2) 
        # relative mode (base + this is the address to write to)
        write_memory(m, m.base + read_memory(m, m.index + n), value)
    end
end

# instructions
# addition
function add!(m::Machine, modes)
    a = read_param(m, 1, modes)
    b = read_param(m, 2, modes)

    write_param!(m, 3, modes, a + b)

    m.index += 4
end

# multiplication
function mul!(m::Machine, modes)
    a = read_param(m, 1, modes)
    b = read_param(m, 2, modes)

    write_param!(m, 3, modes, a * b)

    m.index += 4
end

# reading input
function input!(m::Machine, modes)
    write_param!(m, 1, modes, popfirst!(m.inputs))

    m.index += 2
end

function output!(m::Machine, modes)
    output = read_param(m, 1, modes)
    push!(m.outputs, output)

    m.index += 2
end

# jump if true (jump if not zero)
function jnz!(m::Machine, modes)
    a = read_param(m, 1, modes)

    if (a != 0)
        b = read_param(m, 2, modes)
        m.index = b
    else
        m.index += 3
    end
end

# jump if false (jump if zero)
function jz!(m::Machine, modes)
    a = read_param(m, 1, modes)

    if (a == 0)
        b = read_param(m, 2, modes)
        m.index = b
    else
        m.index +=3
    end
end

# less than
function lt!(m::Machine, modes)
    a = read_param(m, 1, modes)
    b = read_param(m, 2, modes)

    write_param!(m, 3, modes, a < b ? 1 : 0)

    m.index +=4
end

# equals
function eq!(m::Machine, modes)
    a = read_param(m, 1, modes)
    b = read_param(m, 2, modes)

    write_param!(m, 3, modes, a == b ? 1 : 0)

    m.index +=4
end

function change_base!(m::Machine, modes)
    a = read_param(m, 1, modes)

    m.base += a

    m.index += 2
end

function step!(m::Machine)
    if (m.halted)
        error("Can't run instruction on finished program")
    end

    #=
    operation = lpad(string(memory[index]), 5, '0')
    opp_code = operation[4:end]
    parameters = Bool.(parse.(Int, [operation[3], operation[2], operation[1]]))
    =#
    # (somewhat) equivalent logic
    #instruction = m.memory[m.index]
    instruction = read_memory(m, m.index)
    opcode = instruction % 100 # get the last 2 digits
    modes  = (instruction ÷ 100 % 10, instruction ÷ 1000 % 10, instruction ÷ 10000 % 10)
    #modes  = (div(instruction, 100) % 10 == 1, div(instruction, 1000) % 10 == 1, div(instruction, 10000) % 10 == 1)

    if opcode == 1; add!(m, modes)
    elseif opcode == 2; mul!(m, modes)
    elseif opcode == 3; input!(m, modes)
    elseif opcode == 4; output!(m, modes)
    elseif opcode == 5; jnz!(m, modes)
    elseif opcode == 6; jz!(m, modes)
    elseif opcode == 7; lt!(m, modes)
    elseif opcode == 8; eq!(m, modes)
    elseif opcode == 9; change_base!(m, modes)
    elseif opcode == 99; m.halted = true
    else
        error("Unknown instruction")
    end

    return m
end

function solve!(m::Machine)
    while (!m.halted)
        step!(m)
    end

    return m
end

end