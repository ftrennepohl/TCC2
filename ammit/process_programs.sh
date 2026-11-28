#!/bin/bash

# FLAGS=("O0" "O1" "O2" "O3" "bcf" "sub" "fla" "ollvm")
FLAGS=("O0" "O1" "O2" "O3")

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
    echo "$args"
}

# Find all .c files recursively

total_time=0
num_programs=0

while read -r cfile; do

    num_programs=$((num_programs + 1))

    dir=$(dirname "$cfile")
    base=$(basename "$cfile" .c)

    # Set output binary names
    clang_bin="${dir}/${base}_clang"
    gcc_bin="${dir}/${base}_gcc"

    # Compile with clang and gcc
    
    # clang -g -ggdb -O3 -Wall -fno-stack-protector -no-pie "$cfile" -o "$clang_bin"
    # gcc -g -ggdb -O3 -Wall -fno-stack-protector -no-pie "$cfile" -o "$gcc_bin"



    for ((f=0; f<${#FLAGS[@]}; f++)); do

        flag=${FLAGS[f]}


        case "${flag}" in

            "bcf")
                args1="-mllvm -bcf"
                ;;

            "sub")
                args1="-mllvm -sub"
                ;;

            "fla")
                args1="-mllvm -fla"
                ;;

            "ollvm")
                args1="-mllvm -fla -mllvm -sub -mllvm -bcf"
                ;;

            *)
                args1="-${flag}"
                ;;
        esac

        start=$EPOCHREALTIME

        clang  -g -ggdb ${args1} -Wall -fno-stack-protector -no-pie "$cfile" -o "${clang_bin}_${flag}"
        gcc -g -ggdb ${args1} -Wall -fno-stack-protector -no-pie "$cfile" -o "${gcc_bin}_${flag}"

        chmod a+x "${clang_bin}_${flag}"
        chmod a+x "${gcc_bin}_${flag}"


        # # Generate .map files
        # cfggrind_asmmap "${clang_bin}_${flag}" > "${clang_bin}_${flag}.map"
        # cfggrind_asmmap "${gcc_bin}_${flag}" > "${gcc_bin}_${flag}.map"

        # # Generate 8 random numbers
        args=$(generate_random_args)


        "${clang_bin}_${flag}" ${args}

        "${gcc_bin}_${flag}" ${args}

        # # Run valgrind with cfggrind
        # valgrind -q --tool=cfggrind --cfg-outfile="${clang_bin}_${flag}.cfg" --instrs-map="${clang_bin}_${flag}.map" --cfg-dump="${clang_bin}_${flag}" "${clang_bin}_${flag}" $args
        # valgrind -q --tool=cfggrind --cfg-outfile="${gcc_bin}_${flag}.cfg" --instrs-map="${gcc_bin}_${flag}.map" --cfg-dump="${gcc_bin}_${flag}" "${gcc_bin}_${flag}" $args
        # # Generate JSON output with cfggrind_info


        # cfggrind_info -s program -i "${clang_bin}_${flag}.map" -m json "${clang_bin}_${flag}.cfg" > "${clang_bin}_${flag}.hist"
        # cfggrind_info -s program -i "${gcc_bin}_${flag}.map" -m json "${gcc_bin}_${flag}.cfg" > "${gcc_bin}_${flag}.hist"

        end=$EPOCHREALTIME
        runtime=$(echo "$end - $start" | bc)
        total_time=$(echo "$total_time + $runtime" | bc)

    done
done < <(find . -type f -name "*.c" -a ! -name "kth*") 

echo "Salvando tempo"
echo "${num_programs}" > "./runtime_compile.txt"
echo "${total_time}" >> "./runtime_compile.txt"

echo "✅ All C programs processed."

