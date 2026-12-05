package main

import "core:fmt"
import "core:os"
import "core:strings"


find_all_squares :: proc(row_idx: int, col_idx: int, text: []string) -> int {
	result := 0
	diffy, diffx: int
	for i := row_idx; i < len(text); i += 1 {
		for j := col_idx + 1; j < len(text[i]); j += 1 {
			if (text[i][j] == '#') {
				if (col_idx < j) {
					diffx = j - col_idx
					diffy = i - row_idx

					if (i + diffx >= len(text) ||
						   j - diffy < 0 ||
						   row_idx + diffx >= len(text) ||
						   col_idx - diffy < 0) {
						continue
					}

					if (text[i + diffx][j - diffy] == '#' &&
						   text[row_idx + diffx][col_idx - diffy] == '#') {
						result += 1
					}

				} else {
					diffx = col_idx - j
					diffy = i - row_idx

					if (i + diffx >= len(text) ||
						   j + diffy >= len(text[i]) ||
						   row_idx + diffx >= len(text) ||
						   col_idx + diffy >= len(text)) {
						continue
					}

					if (text[i + diffx][j + diffy] == '#' &&
						   text[row_idx + diffx][col_idx + diffy] == '#') {
						result += 1
					}
				}
			}

		}

	}
	return result
}


task3_2 :: proc(fileName: string) {
	data, err := os.read_entire_file(fileName, context.allocator)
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

	for line, row_idx in splitted_text {
		for letter, col_idx in strings.trim_null(line) {
			if letter == '#' {
				result += find_all_squares(row_idx, col_idx, splitted_text)
			}
		}
	}

	fmt.println("Number of squares: ", result)
}
