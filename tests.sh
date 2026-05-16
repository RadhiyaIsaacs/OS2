#!/bin/bash

PATRON_COUNTS=(10 40 100 200 400 800)
SCHEDULERS=(0 1 2 3)
SEEDS=(50 100 150 200 250)
S=5  

mkdir -p results
mkdir -p results_stats

for patrons in "${PATRON_COUNTS[@]}"; do
    for sched in "${SCHEDULERS[@]}"; do
        for seed in "${SEEDS[@]}"; do
            echo "Running: patrons=$patrons sched=$sched seed=$seed"
            make run ARGS="$patrons $sched $S $seed" >> results/validate_${patrons}_${sched}_${seed}.txt
        done
    done
done

echo "All runs complete."