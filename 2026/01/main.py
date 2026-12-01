import sys
from functools import reduce
from operator import mul

file_path = sys.argv[1]
with open(file_path, "r") as f:
    inp = [int(x) for x in f.read().splitlines()]


def part1():
    result = {}
    for x in inp:
        result[x] = result.get(x, 0) + 1
    result = sorted(result.items(), key=lambda x: x[1], reverse=True)
    result = [x[0] for x in result[:3]]
    result = reduce(mul, result)
    print(result)


def part2():
    result = {}
    for x in inp:
        result[x] = result.get(x, 0) + 1
    result = sorted(result.items(), key=lambda x: x[1])
    result = [x[0] for x in result[:3]]
    result = reduce(mul, result)
    print(result)

[part1, part2][int(sys.argv[2]) - 1]()
