package main
import "core:fmt"
import "core:os"
import "core:slice"
import "core:strings"

main :: proc() {
	defer free_all(context.temp_allocator)

	file_bytes, err := os.read_entire_file(
		"./day-02/input1.txt",
		allocator = context.temp_allocator,
	)
	if (err != nil) {
		fmt.println("loading err. Tried running as 'odin run day-02'?", err)
		return
	}
	file := strings.trim_space(cast(string)file_bytes)

	pattern := []rune{'r', 'o', 'y', 'g', 'b', 'v'}
	cursor := 0
	distance := 0

	// -------------------- Second Day

	bytes := transmute([]u8)file // safe to mutate here since file_bytes came from temp_allocator
	slice.sort_by(bytes, proc(a, b: u8) -> bool {
		return strings.index_byte("rvbgyo", a) < strings.index_byte("rvbgyo", b)
	})
	sorted := string(bytes)
	fmt.println("debug", sorted)

	for char, _ in sorted { 	// file for day 1
		cursor_char := pattern[cursor]

		for {
			cursor = (cursor + 1) % len(pattern)
			cursor_char = pattern[cursor]
			distance += 1

			// fmt.println(" roygbv  -> run", char_index, char)
			// fmt.println(strings.repeat(" ", cursor, allocator = context.temp_allocator), "^")

			if cursor_char == char do break
		}
	}

	fmt.println("distance", distance)
}
