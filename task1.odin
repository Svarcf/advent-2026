package main

import "core:fmt"
import "core:os"
import "core:strconv"
import "core:strings"


create_map :: proc(data: []byte) -> map[string]int {
	it := string(data)
	result := make(map[string]int)
	for line in strings.split_lines_iterator(&it) {
		value, ok := result[line]
		if ok {
			result[line] = value + 1
		} else {
			result[line] = 1
		}
	}

	return result
}

task1 :: proc(filepath: string) {
	data, err := os.read_entire_file(filepath, context.allocator)
	if err != nil {
		// could not read file
		return
	}
	defer delete(data, context.allocator)

	result := create_map(data)

	keys: [3]string
	values: [3]int

	for i in 0 ..< 3 {
		values[i] = max(int)
	}

	for key, value in result {
		current_val := value
		current_key := key
		for i in 0 ..< 3 {
			if current_val < values[i] {
				temp := values[i]
				values[i] = current_val
				current_val = temp

				temp_key := keys[i]
				keys[i] = current_key
				current_key = temp_key
			}
		}
	}

	fmt.println(keys)
	id_1, _ := strconv.parse_int(keys[0], 10)
	id_2, _ := strconv.parse_int(keys[1], 10)
	id_3, _ := strconv.parse_int(keys[2], 10)

	fmt.println(id_1 * id_2 * id_3)
}
