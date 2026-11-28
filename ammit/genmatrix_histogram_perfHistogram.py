import os
import json
import math
import numpy as np
import matplotlib.pyplot as plt
import pandas as pd
import yaml
from collections import defaultdict

OPTS = ["O0", "O1", "O2", "O3"]
HIST_TYPES = ["static", "dynamic"]
K_LIST = [1, 3, 5, 10]
# K_LIST = [1]

def load_histograms(base_dir, hist_type ,opt):
    histograms = {}
    for root, _, files in os.walk(base_dir):
        for file in files:
            if file.endswith(".hist"):
                path = os.path.join(root, file)
                algo, compiler, bin_opt = file.replace(".hist", "").rsplit("_", 2)
                if bin_opt != opt:
                    continue
                with open(path) as f:
                    data = json.load(f)
                    hist = data[hist_type]["instructions"]["opcodes"]
                    histograms.setdefault(algo, {}).setdefault(compiler, {}).update(hist)
            if file.endswith(".yml"):
                if "elapsed" in file or "workload" in file:
                    continue
                path = os.path.join(root, file)
                compiler = "gcc" if "gcc" in path else "clang"
                bin_opt = path.rsplit("/", 4)[1]
                algo = f"{file.replace('.yml', '')}"
                if bin_opt != opt:
                    continue
                with open(path) as f:
                    data = yaml.safe_load(f)
                    hist = data
                    histograms.setdefault(algo, {}).setdefault(compiler, {}).update(hist)
                        

    return histograms

def build_opcode_set(histograms):
    opcodes = set()
    for compilers in histograms.values():
        for hist in compilers.values():
            opcodes.update(hist.keys())
    opcodes.remove("unknown")
    return sorted(opcodes)

def histogram_to_vector(hist, opcode_list):
    return np.array([hist.get(op, 0) for op in opcode_list])

def euclidean_distance(vec1, vec2):
    return math.sqrt(np.sum((vec1 - vec2) ** 2))

def compute_distance_matrix(histograms, opcode_list):
    algos = sorted(histograms.keys())
    n = len(algos)
    matrix = np.zeros((n, n))

    for i, algo_gcc in enumerate(algos):
        vec_gcc = histogram_to_vector(histograms[algo_gcc].get("gcc", {}), opcode_list)
        for j, algo_clang in enumerate(algos):
            vec_clang = histogram_to_vector(histograms[algo_clang].get("clang", {}), opcode_list)
            matrix[i, j] = euclidean_distance(vec_gcc, vec_clang)
    return algos, algos, matrix

def save_matrix_csv(row_names, col_names, matrix, filename="distance_matrix.csv"):
    df = pd.DataFrame(matrix, index=row_names, columns=col_names)
    df.to_csv(filename)
    print(f"Matrix saved to {filename}")

def plot_heatmap(row_names, col_names, matrix, filename="distance_matrix.png"):
    plt.figure(figsize=(8, 6))
    plt.imshow(matrix, cmap="viridis", interpolation="nearest")
    plt.colorbar(label="Euclidean Distance")
    plt.xticks(range(len(col_names)), col_names, rotation=45)
    plt.yticks(range(len(row_names)), row_names)
    plt.title("GCC vs Clang Distance Matrix")
    plt.tight_layout()
    plt.savefig(filename)
    plt.close()
    print(f"Heatmap saved to {filename}")

def detect_matches(row_names, col_names, matrix, filename="matches.txt"):
    matches = []
    with open(filename, "w") as f:
        for i, algo in enumerate(row_names):
            row = matrix[i]
            diag = row[i]
            min_val = row.min()
            if math.isclose(diag, min_val, rel_tol=0.1, abs_tol=1):
                f.write(f"{algo}: MATCH (diag={diag:.6f}, min={min_val:.6f})\n")
                matches.append(algo)
            else:
                f.write(f"{algo}: no match (diag={diag:.6f}, min={min_val:.6f}, {col_names[row.argmin()]}),\n")
    print(f"Match results saved to {filename}")
    return matches

# def detect_matches_topk(row_names, col_names, matrix, k, filename="matches.txt"):
#     matches = []
#     with open(filename, "w") as f:
#         for i, algo in enumerate(row_names):
#             row = matrix[i]
#             diag = row[i]
#             min_val = row.min()
#             top_k = sorted(row)[:k]
#             row_matches=[]
#             for j in top_k:
#                 if math.isclose(diag, j, rel_tol=1e-9, abs_tol=1e-12):
#                     row_matches.append(j)
#             if row_matches:
#                 f.write(f"{algo}: MATCH (diag={diag:.6f}, matches={str(row_matches)})\n")
#                 matches.append(algo)
#             else:
#                 f.write(f"{algo}: no match (diag={diag:.6f}, min={min_val:.6f}),\n")
#     print(f"Match results saved to {filename}")
#     return matches

def detect_matches_topk(row_names, col_names, matrix, k_list, filename="matches.txt"):
    stats = {}
    with open(filename, "w") as f:
        for k in k_list:
            precision = 0
            matches = 0
            for i, algo in enumerate(row_names):
                row = matrix[i]
                diag = row[i]
                min_val = row.min()
                top_k = sorted(row)[:k]
                for j, val in enumerate(top_k):
                    k = j+1
                    if math.isclose(diag, val, rel_tol=1e-9, abs_tol=1e-12):
                        f.write(f"{algo}: MATCH (diag={diag:.6f}, min={min_val:.6f})\n")
                        precision += 1/k
                        matches += 1
                    else:
                        #f.write(f"{algo}: no match (diag={diag:.6f}, min={min_val:.6f}),\n")
                        continue
            map = precision/len(matrix)*100
            recall = matches/len(matrix)*100
            f.write(f"Matches@{k}: {matches}\n")
            f.write(f"MAP@{k}: {map}%\n")
            f.write(f"Recall@{k}: {recall}%\n")
            stats[k] = (matches, map, recall)
    print(f"Match results saved to {filename}")
    return stats


def plot_topk_stats(stats, filename="topk_metrics.png"):

    k_values = sorted(stats.keys())

    matches = [stats[k][0] for k in k_values]
    map_scores = [stats[k][1] for k in k_values]
    recall_scores = [stats[k][2] for k in k_values]

    plt.figure(figsize=(8, 5))

    #plt.plot(k_values, matches, marker='o', label='Matches@K')
    plt.plot(k_values, map_scores, marker='s', label='MAP@K (%)')
    #plt.plot(k_values, recall_scores, marker='^', label='Recall@K (%)')

    plt.xticks(k_values)
    plt.xlabel("K")
    plt.ylabel("Valor")
    plt.title("Desempenho Top-K")
    plt.grid(True, linestyle='--', alpha=0.5)
    plt.legend()

    plt.tight_layout()
    plt.savefig(filename)
    plt.close()

    print(f"Gráfico salvo em {filename}")

def plot_opt_comparison(all_stats, metric="recall",
                        filename="comparison.png"):

    metric_idx = {
        "matches": 0,
        "map": 1,
        "recall": 2
    }[metric]

    opts = sorted(all_stats.keys())      # O0, O1, O2, O3
    k_values = sorted(next(iter(all_stats.values())).keys())

    x = np.arange(len(k_values))
    width = 0.05 / len(opts)

    plt.figure(figsize=(10, 5))

    for i, opt in enumerate(opts):
        values = [
            all_stats[opt][k][metric_idx]
            for k in k_values
        ]

        plt.bar(
            x + i * width - (len(opts)-1)*width/2,
            values,
            width=width,
            label=opt
        )

    plt.xticks(x, [f"K={k}" for k in k_values])
    # plt.xlabel("K")
    plt.ylabel(metric.capitalize())
    plt.title(f"{metric.capitalize()} por valor de K")
    plt.legend(title="Optimization")
    plt.tight_layout()

    plt.savefig(filename)
    plt.close()

    print(f"Gráfico salvo em {filename}")


def plot_histogram_comparison(
        all_stats,
        k=1,
        filename="histogram_comparison.png"):

    plt.rcParams.update({'font.size': 16})

    histogram_types = ["static", "dynamic"]
    opts = sorted(next(iter(all_stats.values())).keys())

    x = np.arange(len(opts))
    width = 0.4

    plt.figure(figsize=(10, 5))

    for i, hist_type in enumerate(histogram_types):

        values = []

        for opt in opts:
            values.append(
                all_stats[hist_type][opt][k][1]
            )

        offset = (i - (len(histogram_types)-1)/2) * width

        plt.bar(
            x + offset,
            values,
            width=width,
            label="Estático" if hist_type == "static" else "Dinâmico"
        )

    plt.xticks(x, opts)
    plt.legend(title="Tipo de histograma")
    plt.grid(visible=True, axis="y", linestyle="--")

    plt.tight_layout()
    plt.savefig(filename)
    plt.close()

    print(f"Gráfico salvo em {filename}")


if __name__ == "__main__":
    base_dir = "."  # <-- replace with your folder path
    total_matches = 0
    stats = defaultdict(dict)
    save_folder = "distance_matrixes_histogram_perfHistogram"
    if not os.path.exists(save_folder): os.mkdir(save_folder)
    for h in HIST_TYPES:
        for o in OPTS:
            histograms = load_histograms(base_dir, h, o)
            opcode_list = build_opcode_set(histograms)
            row_names, col_names, matrix = compute_distance_matrix(histograms, opcode_list)

            save_folder = "distance_matrixes_histogram_perfHistogram"

            if not os.path.exists(save_folder): os.mkdir(save_folder)

            save_matrix_csv(row_names, col_names, matrix, f"{save_folder}/distance_matrix_{o}_{h}.csv")
            plot_heatmap(row_names, col_names, matrix, f"{save_folder}/distance_matrix_{o}_{h}.png")

            # matches = detect_matches(row_names, col_names, matrix, f"{save_folders}/matches_{o}_{h}.txt")
            stats[h][o] = detect_matches_topk(row_names, col_names, matrix, K_LIST, f"{save_folder}/matches_performanceHistogram_{o}_{h}.txt")
    plot_histogram_comparison(
    stats,
    k=1,
    filename=f"{save_folder}/precision_k1.png"
)
