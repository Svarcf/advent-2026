package main

import "core:fmt"
import "core:os"
import "core:sort"

Color :: enum int {
	RED    = 0,
	ORANGE = 1,
	YELLOW = 2,
	GREEN  = 3,
	BLUE   = 4,
	VIOLET = 5,
}

color_weight :: proc(c: u8) -> int {
	switch c {
	case 'r':
		return 6
	case 'o':
		return 1
	case 'y':
		return 2
	case 'g':
		return 3
	case 'b':
		return 4
	case 'v':
		return 5
	}

	return -1
}

color_compare :: proc(a, b: u8) -> int {
	return color_weight(b) - color_weight(a)
}

rerange_program :: proc(program: string) -> string {
	chars := make([]u8, len(program))
	copy(chars, transmute([]u8)program)

	sort.quick_sort_proc(chars, color_compare)
	return string(chars)
}

task2 :: proc(filepath: string) {
	data, err := os.read_entire_file(filepath, context.allocator)
	if err != nil {
		// could not read file
		return
	}
	defer delete(data, context.allocator)

	path := "roygbv"
	length := len(path)
	program := string(data)
	currPos := 0
	result := 0
	currColor: Color

	program = rerange_program(program)

	for letter in program {
		switch letter {
		case 'r':
			currColor = .RED
		case 'o':
			currColor = .ORANGE
		case 'y':
			currColor = .YELLOW
		case 'g':
			currColor = .GREEN
		case 'b':
			currColor = .BLUE
		case 'v':
			currColor = .VIOLET
		case:
			continue
		}

		currColorValue := int(currColor)
		if currPos == currColorValue {
			result += length
		} else if currPos < currColorValue {
			result += currColorValue - currPos
		} else {
			result += length - currPos + currColorValue
		}
		currPos = currColorValue
	}


	fmt.println("Robot has traveled: ", result)
}
