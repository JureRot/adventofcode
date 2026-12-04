start_time = time()

lines = readlines("./04.txt")


function find_mask_if_possible(barcode, l)
    mask = fill('?', l) #make array of ?s of length l

    for i in 1:l:length(barcode)
        for j in 0:(l-1)

            if (i + j > length(barcode))
                return mask
            end
            if (mask[j+1] == '?')
                # if mask not yet set 
                mask[j+1] = barcode[i+j]
                continue
            elseif (barcode[i+j] == '?')
                # does not break any rule
                continue
            elseif (mask[j+1] == barcode[i+j])
                # does match
                continue
            elseif (mask[j+1] != barcode[i+j])
                # does break rule, mask is not ok
                return nothing
            end
        end
    end

    return mask
end

# part 1
function part_1(lines)
    pattern_lengths = 0

    for line in lines
        #println(line)
        barcode = collect(line)
        #replace!(barcode, '?' => ' ')

        for i in 1:length(barcode)
            mask = find_mask_if_possible(barcode, i)
            if (!isnothing(mask))
                #println(length(mask), " ", mask)
                pattern_lengths += length(mask)
                break
            end
        end
    end

    println("Part 1: ", pattern_lengths)
end

# part 2
function part_2(lines)
    println("Note: part 2 takes about 10 seconds")
    barcode = ""
    for line in lines
        barcode *= line
    end

    for i in 1:length(barcode)
        mask = find_mask_if_possible(barcode, i)
        if (!isnothing(mask))
            println("Part 1: ", length(mask))
            break
        end
    end

end

part_1(lines)
part_2(lines)

elapsed_time = time() - start_time
println("Elapsed time: $elapsed_time seconds")