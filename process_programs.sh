#!/bin/bash

FLAGS=("O0" "O1" "O2" "O3" "sub" "fla" "ollvm")

set -e

# Check for required tools
for cmd in clang gcc cfggrind_asmmap valgrind cfggrind_info; do
    if ! command -v $cmd &>/dev/null; then
        echo "Error: $cmd not found in PATH."
        exit 1
    fi
done

# Function to generate 8 random integers (between 0 and 99)
generate_random_args() {
    args=""
    for _ in {1..8}; do
        args+=" $((RANDOM % 100))"
    done
}

# Find all .c files recursively
find . -type f -name "*.c" | while read -r cfile; do
    dir=$(dirname "$cfile")
    base=$(basename "$cfile" .c)


    # Set output binary names
    clang_bin="${dir}/${base}_clang_static_O0"
    gcc_bin="${dir}/${base}_gcc_static_O0"

    # Compile with clang and gcc
    
    clang -g -ggdb -O0 -static -Wall -fno-stack-protector -no-pie "$cfile" -o "$clang_bin"
    gcc -g -ggdb -O0 -static -Wall -fno-stack-protector -no-pie "$cfile" -o "$gcc_bin"

    # for ((f=0; f<${#FLAGS[@]}; f++)); do

    #     flag=${FLAGS[f]}

    #     case "${flag}" in

    #         "bcf")
    #             args="-mllvm -bcf"
    #             ;;

    #         "sub")
    #             args="-mllvm -sub"
    #             ;;

    #         "fla")
    #             args="-mllvm -fla"
    #             ;;

    #         "ollvm")
    #             args="-mllvm -fla -mllvm -sub -mllvm -bcf"
    #             ;;

    #         *)
    #             args=${flags}
    #             ;;
    #     esac

        clang -g -ggdb ${args} -Wall -fno-stack-protector -no-pie "$cfile" -o "$clang_bin"
        gcc -g -ggdb ${args} -Wall -fno-stack-protector -no-pie "$cfile" -o "$gcc_bin"

        # Generate .map files
        cfggrind_asmmap "$clang_bin" > "${clang_bin}_${flag}.map"
        cfggrind_asmmap "$gcc_bin" > "${gcc_bin}_${flag}.map"

        # Generate 8 random numbers
        args=$(generate_random_args)

        # Run valgrind with cfggrind
        valgrind -q --tool=cfggrind --cfg-outfile="${clang_bin}_${flag}.cfg" --instrs-map="${clang_bin}_${flag}.map" --cfg-dump="$clang_bin" "$clang_bin" $args
        valgrind -q --tool=cfggrind --cfg-outfile="${gcc_bin}_${flag}.cfg" --instrs-map="${gcc_bin}_${flag}.map" --cfg-dump="$gcc_bin" "$gcc_bin" $args

        # Generate JSON output with cfggrind_info
        cfggrind_info -s program -i "${clang_bin}_${flag}.map" -m json "${clang_bin}_${flag}.cfg" > "${clang_bin}_${flag}.hist"
        cfggrind_info -s program -i "${gcc_bin}_${flag}.map" -m json "${gcc_bin}_${flag}.cfg" > "${gcc_bin}_${flag}.hist"

    echo "Finished: $cfile"
    done
done

echo "✅ All C programs processed."

