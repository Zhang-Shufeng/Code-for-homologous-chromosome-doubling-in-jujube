import sys
input_file = sys.argv[1]
output_file = sys.argv[2]

f1 = open(input_file, "r")
content = f1.read()
f1.close()
t = content.replace("\t",",")
with open(output_file, "w") as f2:
        f2.write(t)
