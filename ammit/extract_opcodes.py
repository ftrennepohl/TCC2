import os
import json

def extract_opcodes(root_dir, output_file):
    all_vectors = []

    for subdir, _, files in os.walk(root_dir):
        for file in files:
            if file.endswith(".hist"):
                filepath = os.path.join(subdir, file)
                with open(filepath, "r") as f:
                    data = json.load(f)

                # Extract "opcodes" from "dynamic"
                opcodes = data.get("dynamic", {}).get("instructions", {}).get("opcodes", {})
                
                # Convert dictionary to vector (sorted by key for consistency)
                vector = [opcodes[k] for k in sorted(opcodes.keys())]
                all_vectors.append(vector)

    # Write all vectors to file
    with open(output_file, "w") as out:
        for vec in all_vectors:
            out.write(" ".join(map(str, vec)) + "\n")


if __name__ == "__main__":
    root_directory = "."
    output_filename = "vectors.txt"
    extract_opcodes(root_directory, output_filename)
    print(f"Vectors written to {output_filename}")
