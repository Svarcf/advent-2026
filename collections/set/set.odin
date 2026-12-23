package set

import "core:fmt"
Set :: map[int]struct{}

set_add :: proc(s: ^Set, value: int) {
	s^[value] = {}
}

set_contains :: proc(s: ^Set, value: int) -> bool {
	_, exists := s[value]
	return exists
}

set_remove :: proc(s: ^Set, value: int) {
	delete_key(s, value)
}

print_set :: proc(s: Set) {
	for value in s {
		fmt.println(value)
	}
}

sum_set :: proc(s: Set) -> int {
	sum := 0
	for value in s {
		sum += value
	}
	return sum
}
