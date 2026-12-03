print(arg[1])
fileName = arg[1]

file = io.open(fileName, "r")

raw_text = file:read("*a")

raw_text = raw_text:sub(1, #raw_text - 1)

content = {}
for raw_id in raw_text:gmatch("%d+") do
	table.insert(content, tonumber(raw_id))
end

index = 1
frecuencie = {}
key_index = {}
for _, v in pairs(content) do
	if not key_index[v] then
		print(v)
		frecuencie[index] = {id=v, count=1}
		key_index[v] = index
		index = index + 1
	else 
		frecuencie[key_index[v]]["count"] = frecuencie[key_index[v]]["count"] + 1
	end
end

table.sort(frecuencie, function (t1, t2) return t1.count > t2.count end)

for k, v in pairs(frecuencie) do
	print(k, v["id"], v["count"])
end

answere1 = frecuencie[1].id * frecuencie[2].id * frecuencie[3].id
print("answere1: ", answere1)

table.sort(frecuencie, function (t1, t2) return t1.count < t2.count end)

for k, v in pairs(frecuencie) do
	print(k, v["id"], v["count"])
end


answere2 = frecuencie[1].id * frecuencie[2].id * frecuencie[3].id
print("answere2: ", answere2)
