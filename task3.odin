package main

import "core:fmt"
import "core:os"
import "core:strings"


reset_array :: proc(arr: []int) {
	for i in 0 ..< len(arr) {
		arr[i] = -1
	}
}


task3 :: proc(file_name: string) {
	data, err := os.read_entire_file(file_name, context.allocator)
	if err != nil {
		//error
		return
	}
	text := string(data)
	//remove trailing new line
	text = strings.trim_right(text, "\n")

	splitted_text := strings.split(text, "\n", context.allocator)

	hash_pos_in_curr_row := make([]int, len(splitted_text))
	defer delete(hash_pos_in_curr_row, context.allocator)
	reset_array(hash_pos_in_curr_row)

	result := 0
	curr_ele_in_row := 0

	for line, row_idx in splitted_text {
		for letter, col_idx in strings.trim_null(line) {
			if letter == '#' {
				for pos in hash_pos_in_curr_row {
					if (pos == -1) {
						break
					}

					diff := col_idx - pos

					if diff + row_idx >= len(splitted_text) {
						continue
					}
					if splitted_text[diff + row_idx][col_idx] == '#' &&
					   splitted_text[diff + row_idx][pos] == '#' {
						result += 1
					}
				}
				hash_pos_in_curr_row[curr_ele_in_row] = col_idx
				curr_ele_in_row += 1
			}
		}
		reset_array(hash_pos_in_curr_row)
		curr_ele_in_row = 0
	}

	fmt.println("Number of squares: ", result)
}
