package main

import "core:fmt"
import "core:log"
import "core:os"
import "core:slice"
import "core:strconv"
import "core:strings"

Op :: enum {
	Add,
	Mul,
}

part1 :: proc(data: []u8) -> int {
	text := string(data)

    total: int
	for line in strings.split_lines_iterator(&text) {
		i := strings.index(line, ": ")
		answer := strconv.atoi(line[:i])

		words := strings.split(line[i + 2:], " ")
		defer delete(words)

		factors := make([]int, len(words))
		defer delete(factors)

		for word, i in words {
			factors[i] = strconv.atoi(word)
		}

		num_ops := u32(len(factors) - 1)
		num_perm := 1 << num_ops

		ops := make([]Op, num_ops)
		defer delete(ops)

		for j in 0 ..< num_perm {
			for k in 0 ..< num_ops {
				ops[k] = j & (1 << k) > 0 ? .Mul : .Add
			}

			value := factors[0]
			for k in 0 ..< num_ops {
				switch ops[k] {
				case .Add:
					value += factors[k + 1]
				case .Mul:
					value *= factors[k + 1]
				}
			}

            if value == answer {
                total += answer
                break
            }
		}
	}

	return total
}

main :: proc() {
	data, ok := os.read_entire_file("in.txt")
	if !ok {
		fmt.panicf("Couldn't read input file.")
	}
	defer delete(data)

	fmt.println("Part 1:", part1(data))
	// fmt.println("Part 2:", part2(data))
}

import "core:testing"

@(test)
test_part1 :: proc(t: ^testing.T) {
	data, ok := os.read_entire_file("ex.txt")
	if !ok do return
	defer delete(data)
	testing.expect_value(t, part1(data), 3749)
}

@(test)
test_part2 :: proc(t: ^testing.T) {
	data, ok := os.read_entire_file("ex.txt")
	if !ok do return
	defer delete(data)
	// testing.expect_value(t, part2(data), 9)
}
