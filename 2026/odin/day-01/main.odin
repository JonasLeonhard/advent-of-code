package main
import "core:fmt"
import "core:os"
import "core:slice"
import "core:strconv"
import "core:strings"

main :: proc() {
	defer free_all(context.temp_allocator)

	file_bytes, err := os.read_entire_file(
		"./day-01/input1.txt",
		allocator = context.temp_allocator,
	)
	if (err != nil) {
		fmt.println("loading err. Tried running as 'odin run day-01'?", err)
		return
	}
	file := cast(string)file_bytes

	id_counter := make(map[string]int, allocator = context.temp_allocator)

	for line in strings.split_lines_iterator(&file) {
		count, found := id_counter[line]
		if (!found) {
			id_counter[line] = 1
		} else {
			id_counter[line] = count + 1
		}
	}

	counted_lines, counted_err := slice.map_entries(id_counter)
	if (counted_err != nil) {
		fmt.println("conversion error", err)
		return
	}

	slice.sort_by(counted_lines, proc(a, b: slice.Map_Entry(string, int)) -> bool {
		return a.value > b.value
	})
	print_result("first part: ", counted_lines)

	slice.sort_by(counted_lines, proc(a, b: slice.Map_Entry(string, int)) -> bool {
		return a.value < b.value
	})
	print_result("second part: ", counted_lines)
}

print_result :: proc(premsg: string, counted_lines: []slice.Map_Entry(string, int)) {
	first_e := counted_lines[0]
	second_e := counted_lines[1]
	third_e := counted_lines[2]

	first, first_ok := strconv.parse_int(first_e.key, 0); if (!first_ok) do return
	second, second_ok := strconv.parse_int(second_e.key, 0); if (!second_ok) do return
	third, third_ok := strconv.parse_int(third_e.key, 0); if (!third_ok) do return
	fmt.println(premsg, first * second * third)
}
