package main

import "core:fmt"
import "core:os"

Color :: enum int {
	RED    = 0,
	ORANGE = 1,
	YELLOW = 2,
	GREEN  = 3,
	BLUE   = 4,
	VIOLET = 5,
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
