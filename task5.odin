package main

import Collections "collections/set"
import "core:fmt"
import "core:os"
import "core:strconv"
import "core:strings"
import "core:terminal"
import "core:text/regex"

Command_Type :: enum {
	NUMBER,
	MULTIPLY,
	DIVIDE,
	REPLACE,
	OCT,
	BACKSPACE,
}

Command :: struct {
	reg:  regex.Regular_Expression,
	type: Command_Type,
}

create_regex :: proc(pattern: string) -> regex.Regular_Expression {
	reg, err := regex.create(pattern)
	if err != nil {
		panic("Error occured")
	}

	return reg
}

create_commands :: proc() -> [6]Command {
	number_cmd := Command{create_regex(`\[(\d)\]`), .NUMBER}
	multiply_cmd := Command{create_regex(`\[\*(\d)\]`), .MULTIPLY}
	divide_cmd := Command{create_regex(`\[\/(\d)\]`), .DIVIDE}
	replace_cmd := Command{create_regex(`\[(\d)->(\d)\]`), .REPLACE}
	oct_cmd := Command{create_regex(`\[oct\]`), .OCT}
	bckspc_cmd := Command{create_regex(`\[bksp\]`), .BACKSPACE}

	return [6]Command{number_cmd, multiply_cmd, divide_cmd, replace_cmd, oct_cmd, bckspc_cmd}
}

convert_number :: proc(s: string) -> int {
	n, ok := strconv.parse_int(s, 10)
	if !ok {
		fmt.println("NOT A NUMBER:", s)
	}

	return n
}

execute_input :: proc(terminal: string, input: string, commands: [6]Command) -> string {
	buffer: [64]u8
	for command in commands {
		capture, matched := regex.match_and_allocate_capture(command.reg, input)

		if matched {
			groups := capture.groups
			switch command.type {
			case .NUMBER:
				if terminal == "0" {
					return groups[1]
				}
				return strings.concatenate({terminal, groups[1]})
			case .MULTIPLY:
				num := convert_number(terminal)
				multiplier := convert_number(groups[1])
				result := num * multiplier
				conv, ok := strconv.write_int(buffer[:], i64(result), 10)
				return strings.clone(conv)
			case .DIVIDE:
				num := convert_number(terminal)
				divider := convert_number(groups[1])
				result := num / divider
				conv, _ := strconv.write_int(buffer[:], i64(result), 10)
				return strings.clone(conv)
			case .REPLACE:
				replace, ok := strings.replace(terminal, groups[1], groups[2], -1)
				return replace
			case .OCT:
				n := convert_number(terminal)
				conv, _ := strconv.write_int(buffer[:], i64(n), 8)
				return strings.clone(conv)
			case .BACKSPACE:
				if len(terminal) == 1 {
					return "0"
				}
				return terminal[:len(terminal) - 1]}
		}

	}
	return "0"
}

execute_and_save :: proc(
	terminal: string,
	input: string,
	commands: [6]Command,
	set: ^Collections.Set,
) -> string {
	terminal := execute_input(terminal, input, commands)
	Collections.set_add(set, convert_number(terminal))
	return terminal
}

task_5_recursion :: proc(
	terminal: string,
	input_commands: []string,
	available_commands: [6]Command,
	current_command: int,
	set: ^Collections.Set,
) {
	if (len(terminal) > 4) {
		return
	}
	curr_terminal := execute_input(terminal, input_commands[current_command], available_commands)
	curr_terminal_num := convert_number(curr_terminal)
	if (Collections.set_contains(set, curr_terminal_num) || len(curr_terminal) > 4) {
		return
	}

	Collections.set_add(set, curr_terminal_num)
	for i in 0 ..< len(input_commands) {
		task_5_recursion(curr_terminal, input_commands, available_commands, i, set)
	}
}

task5 :: proc(file_path: string) {
	data, err := os.read_entire_file(file_path, context.allocator)
	if err != nil {
		fmt.println("Error occured", err)
		return
	}

	available_cmds := create_commands()
	commands := strings.split(strings.trim_right(string(data), "\n"), " ", context.allocator)
	numbers := make(Collections.Set)
	defer delete(numbers)
	task_5_recursion("0", commands, available_cmds, 0, &numbers)
	fmt.println("SUM IS:", Collections.sum_set(numbers))
}
