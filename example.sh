#!/bin/sh

set -e # Exit on error

# Ensure the tool is built and ready
if ! test -x ./hs-path-tool; then
	echo "hs-path-tool not found or not executable. Building..."
	./build.sh
	ln -sf "$(cabal exec -- which hs-path-tool)" ./hs-path-tool
fi

# Predefined input data
input_data() {
	printf '%s\n' \
		'/path/to/file.txt' \
		'/path/to/archive.tar.gz' \
		'./relative/path/./file' \
		'no_extension' \
		'has_dot.in.path'
}

# --- Example Functions ---

ex_d() {
	echo "--- Running: -d (Directory Name) ---"
	input_data | ./hs-path-tool -d
}

ex_e() {
	echo "--- Running: -e (Extension) ---"
	input_data | ./hs-path-tool -e
}

ex_f() {
	echo "--- Running: -f (File Name) ---"
	input_data | ./hs-path-tool -f
}

ex_b() {
	echo "--- Running: -b (Base Name) ---"
	input_data | ./hs-path-tool -b
}

ex_n() {
	echo "--- Running: -n (Normalize) ---"
	input_data | ./hs-path-tool -n
}

ex_E() {
	echo "--- Running: -E (Drop Extension) ---"
	input_data | ./hs-path-tool -E
}

ex_all_extensions() {
	echo "--- Running: --all-extensions ---"
	input_data | ./hs-path-tool --all-extensions
}

ex_drop_all_extensions() {
	echo "--- Running: --drop-all-extensions ---"
	input_data | ./hs-path-tool --drop-all-extensions
}

ex_h() {
	echo "--- Running: -h (Help) ---"
	./hs-path-tool -h
}

all() {
	ex_d
	ex_e
	ex_f
	ex_b
	ex_n
	ex_E
	ex_all_extensions
	ex_drop_all_extensions
	ex_h
}

# --- Main Execution Logic ---

if [ $# -eq 0 ]; then
	# Run all examples if no arguments are provided
	all
else
	# Run only the specified example(s)
	for arg in "$@"; do
		if type "$arg" >/dev/null 2>&1; then
			"$arg"
		else
			echo "Error: Example '$arg' not found." >&2
			echo "Available examples: ex_d, ex_e, ex_f, ex_b, ex_n, ex_E, ex_all_extensions, ex_drop_all_extensions, ex_h, all"
			exit 1
		fi
	done
fi
