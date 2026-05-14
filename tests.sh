#!/bin/bash

PATRON_COUNTS=(10 )
SCHEDULERS=(0 )
SEEDS=(50 )
S=5  

mkdir -p results
mkdir -p results_stats

for patrons in "${PATRON_COUNTS[@]}"; do
    for sched in "${SCHEDULERS[@]}"; do
        for seed in "${SEEDS[@]}"; do
            echo "Running: patrons=$patrons sched=$sched seed=$seed"
            make run ARGS="$patrons $sched $S $seed" >> results/raw_${patrons}_${sched}_${seed}.txt
        done
    done
done

echo "All runs complete."