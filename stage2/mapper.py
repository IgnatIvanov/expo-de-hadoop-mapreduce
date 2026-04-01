import sys

for line in sys.stdin:
    values = line.strip().split('|')
    print(
        values[0]+values[1],  # code
        values[3],  # date
        values[2],  # name
        sep='\t'
    )