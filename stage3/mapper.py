import sys

code_names = {}
for line in open('code-and-name.txt'):
    try:
        code, name = line.split('|')
    except:
        continue
    code_names[code] = name

for line in sys.stdin:
    code, qty = line.split()
    code_prefix = code[:4]
    code_names.setdefault(code_prefix, 'ПРОЧЕЕ')
    name = code_names[code_prefix]
    sort_field = -1 * int(qty)
    print(sort_field, code_prefix, qty, name, sep='|')