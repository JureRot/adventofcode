start_time = time()

lines = readlines("./02.txt")

# part 1
function part_1(lines)
    for line in lines
        println(line)
    end

    println("Part 1: ", "buhtek")
end

part_1(lines)

elapsed_time = time() - start_time
println("Elapsed time: $elapsed_time seconds")