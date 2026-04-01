import sys

name = ''
code = ''
prev_code = None

for line in sys.stdin:
    code, date, name = line.split('\t')
    if code != prev_code and prev_code is not None:
        print(code, name, sep='|')
    prev_code = code

if prev_code is not None:
    print(code, name, sep='|')