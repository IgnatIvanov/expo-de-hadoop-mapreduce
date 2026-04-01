#!/usr/bin python3

import sys

for line in sys.stdin:
    code = line.strip().split(',')[3]
    if code == 'code': continue
    print(code + '\t1')