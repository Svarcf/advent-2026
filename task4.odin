package main

import fmt "core:fmt"
import os "core:os"
import "core:strings"


task4 :: proc(file_path: string) {
	data, err := os.read_entire_file(file_path, context.allocator)
	if err != nil {
		fmt.println("Error occured")
		return
	}

	text := string(data)
	//remove trailing new line
	text = strings.trim_right(text, "\n")
	splitted_text := strings.split(text, "\n", context.allocator)

	result := 0
	for barcode in splitted_text {
		code_size := 1
		for k in 0 ..< len(barcode) {
			isCode := true
			for i in 0 ..< code_size {
				lastChar := -1

				for j := i; j < len(barcode); j += code_size {
					if (barcode[j] != '?') {
						if (lastChar == -1) {
							lastChar = int(barcode[j])
						} else if (lastChar != int(barcode[j])) {
							isCode = false
							break
						}
					}
				}
			}
			if isCode {
				result += code_size
				break
			}
			code_size += 1
		}
	}
	fmt.println("Result", result)
}
