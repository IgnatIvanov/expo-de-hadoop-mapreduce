import sys

for line in sys.stdin:
    try:
        _, code, qty, name = line.split('|')
    except:
        continue
    print(code, qty, name, sep='\t')