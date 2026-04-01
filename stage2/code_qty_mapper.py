import sys

for line in sys.stdin:
    code, qty = line.strip().split()
    print(code + '\t' + 'qty' + '\t' + qty)