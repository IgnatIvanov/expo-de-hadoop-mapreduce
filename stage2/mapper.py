import sys

for line in sys.stdin:
    values = line.strip().split('|')
    if len(values) < 4: continue
    date = values[3].split('.')

    try:
        date = f'{date[2]}.{date[1]}.{date[0]}'
    except:
        # print(f'ERROR {date} FROM {line}')
        continue
    
    print(
        values[0]+values[1],  # code
        date,  # date
        values[2],  # name
        sep='\t'
    )