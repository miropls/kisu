package main

import "core:fmt"
import "core:io"
import "core:os"

main :: proc() {
	args := os.args
	paths := args[1:]

	for path, i in paths {
		buffer := [4096]byte{}
		handle, err := os.open(path, 0, 0)
		if err != nil {
			fmt.panicf("No such file: %s", path)
		}

		stream := os.stream_from_handle(handle)

		if len(paths) > 1 {
			fmt.printf("%s:\n\n", path)
		}

		for {
			bytes_read, err := io.read(stream, buffer[:])
			if err != nil {
				if err == io.Error.EOF {
					break
				} else {
					fmt.eprintln(err)
					return
				}
			}

			io.write(os.stream_from_handle(os.stdout), buffer[:bytes_read])
		}

		if len(paths) > 1 && i != len(paths) - 1 {
			fmt.printf(
				"\n================================================================================\n\n",
			)
		}
	}
}
