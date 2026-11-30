using Plots

start_time = time();

line = readline("./08.txt")


# part 1
function part_1(line)
    width = 25
    height = 6

    split = parse.(Int, collect(line)) # splits string tinto character array

    image = permutedims(reshape(split, width, height, :), (2, 1, 3))
    # reshape(array, a, b, c) takes a flat vector and puts a number of consecutive items into a column for b number of columns
    # it would do that for c number of layers, but we can use : so it figures it out itself
    # we than use the permutedims to swap the first and the second dimension
    # taking our column-row matrix into a row-column matrix

    min_zeros = typemax(Int)
    min_zeros_dim = nothing

    for z in axes(image, 3)
        num_zeros = count(==(0), image[:, :, z])

        if (num_zeros < min_zeros)
            min_zeros = num_zeros
            min_zeros_dim = z
        end
    end

    num_ones = count(==(1), image[:, :, min_zeros_dim])
    num_twos = count(==(2), image[:, :, min_zeros_dim])

    println("Part 1: ", num_ones * num_twos)
end

function flatten_image(image)
    flattened = zeros(Int, size(image[:, :, 1]))

    for y in axes(image, 1), x in axes(image, 2)
        z = 1
        while (image[y, x, z] == 2 && z < size(image, 3))
            z += 1
        end

        flattened[y, x] = image[y, x, z]
    end

    return flattened
end

# part 2
function part_2(line)
    width = 25
    height = 6

    split = parse.(Int, collect(line)) # splits string tinto character array

    image = permutedims(reshape(split, width, height, :), (2, 1, 3))

    flattened = flatten_image(image)

    flattened_plot = heatmap(flattened, color=:grays, clims=(0, 1), aspect_ratio=:equal, yflip=true)
    display(flattened_plot)
end

part_1(line)
part_2(line)
elapsed_time = time() - start_time
println("Elapsed time: ", elapsed_time, " seconds")