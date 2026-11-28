#!/bin/bash  

# RD == ROUXINOL_DIRECTORY
# ROD == ROUXINOL_OUTPUT_DIRECTORY

ROUXINOL_DIRECTORY=/CC-Artifact/Rouxinol
ROUXINOL_OUTPUT_DIRECTORY=/CC-Artifact/ammit-artifact-data

ROUNDS=10
GAMES=3


# Figures 5 - 7
	for (( g=0; g<${GAMES}; g++ )); do 
		./ammit_data_classifier.sh \
			--out-dir ${ROUXINOL_OUTPUT_DIRECTORY} \
			--dataset ${ROUXINOL_OUTPUT_DIRECTORY}/bcf/statistics/workload.yml \
			--rouxinol ${ROUXINOL_DIRECTORY} \
			--rounds ${ROUNDS} \
			--game ${g}
	done
