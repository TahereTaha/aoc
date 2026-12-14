
function get_input ()
	local fileName = arg[1]

	local file = io.open(fileName, "r")

	local raw_text = file:read("*a")

	local raw_text = raw_text:sub(1, #raw_text - 1)

	local map = {}
	for line in raw_text:gmatch("[^\n]+") do
		local row = {}
		for cell in line:gmatch("[%.#]") do
			table.insert(row, cell)
		end
		table.insert(map, row)
	end
	return map
end

function find_squares_starting_at (map, x, y)
	if map[y][x] ~= "#" then
		return 0
	end
	local max_size = math.min(#map - y + 1, #(map[1]) - x + 1)
	local count = 0
	local size = 2
	while size <= max_size do
		if map[y][x + size - 1] == "#" 
			and map[y + size - 1][x] == "#"
			and map[y + size - 1][x + size - 1] == "#"
		then
			print(y, x)
			print(map[y][x])
			conut = count + 1
		end
		size = size + 1
	end
	return size
end

function main()

	local map = get_input()

	print("map:")
	for _, row in pairs(map) do
		for _, cell in pairs(row) do
			io.write(cell)
		end
		io.write("\n")
	end

	local answer_1 = 0

	for y, row in pairs(map) do
		for i, cell in pairs(row) do
			if cell == "#" and y ~= #map and x ~= #row then
				answer_1 = answer_1 + find_squares_starting_at(map, i, y)
			end
		end
	end

	print("first part is:", answer_1)

end

main()
os.exit()
