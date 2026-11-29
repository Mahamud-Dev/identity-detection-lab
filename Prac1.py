with open("sample.log") as f:
    lines = f.readlines()

for line in lines:
    if "Ban" in line:
        print(line)

if "Ban" in line:
    match = re.search(r"Ban (\d+\.\d+\.\d+\.\d+)", line)
    if match:
        print(match.group(1)) 