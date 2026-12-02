print(arg[1])
fileName = arg[1]

file = io.open(fileName, "r")

raw_text = file:read("*a")

raw_text = raw_text:sub(1, #raw_text - 1)

content = {}
for raw_id in raw_text:gmatch("%d+") do
	table.insert(content, tonumber(raw_id))
end

frecuencie = {}
for k, v in pairs(content) do
	frecuencie[v] = frecuencie[v] and frecuencie[v] + 1 or 0
end

for k, v in pairs(frecuencie) do 
	print(string.format("the val %5d ocurs %5d", k, v))
end

flip_frecuencie = {}
for k, v in pairs(content) do flip_frecuencie[v] = k end

local counts = {}
for _,v in pairs(frecuencie) do counts[#counts + 1] = k end

table.sort(counts)

local sorted_list = {}
for i, v in ipairs(counts) do
	sorted_list[i] = flip_frecuencie[v]
end

print("the most comon are.")
for _, v in ipairs(sorted_list) do 
	print("\t"..v)
end

