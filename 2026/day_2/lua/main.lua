function get_way_point_index (way_point)
	if way_point == 'r' then
		return 1
	elseif way_point == 'o' then
		return 2
	elseif way_point == 'y' then
		return 3
	elseif way_point == 'g' then
		return 4
	elseif way_point == 'b' then
		return 5
	else
		return 6
	end
end

function get_way_point_order (way_point)
	if way_point == 'r' then
		return 1
	elseif way_point == 'o' then
		return 6
	elseif way_point == 'y' then
		return 5
	elseif way_point == 'g' then
		return 4
	elseif way_point == 'b' then
		return 3
	else
		return 2
	end
end

function distance_to_next_way_point (current_way_point, next_way_point)
	if (current_way_point == next_way_point) then
		return 6
	elseif (current_way_point < next_way_point) then
		return next_way_point - current_way_point
	else
		return 6 - (current_way_point - next_way_point)
	end
end

function program_distance(program)
	local distance = 0
	local current_way_point = get_way_point_index('r')
	for i=1, #program do
		local next_way_point = get_way_point_index(program[i])
		distance = distance + distance_to_next_way_point(current_way_point, next_way_point);
		current_way_point = next_way_point
	end
	return distance
end

function main()
	local fileName = arg[1]

	local file = io.open(fileName, "r")

	local raw_text = file:read("*a")

	local raw_text = raw_text:sub(1, #raw_text - 1)

	local content = {}
	for next_way_point in raw_text:gmatch("%a") do
		table.insert(content, next_way_point)
	end

	for i, next_way_point in pairs(content) do
		print(i, next_way_point)
	end

	answer_1 = program_distance(content)
	print ("normal distance traveled is:", answer_1)

	table.sort(content, function (t1, t2)
		return get_way_point_order(t1) < get_way_point_order(t2)
	end)
	for _, val in pairs(content) do
			print(val)
	end
	answer_2 = program_distance(content)
	print ("moded distance traveled is:", answer_2)

end

main()
os.exit()
