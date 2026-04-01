import sys

code = ''
prev_code = None
prev_name = ''

for line in sys.stdin:
    code, date, name = line.split('\t')
    if code != prev_code:
        print(prev_code, prev_name, sep='|')
    prev_code = code
    prev_name = name

if prev_code is not None:
    print(prev_code, prev_name, sep='|')