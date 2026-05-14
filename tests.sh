#!/bin/bash

PATRON_COUNTS=(10 20 30 50 100)
SCHEDULERS=(0 1 2 3)
SEEDS=(50 100 500 800 1000)
S=5  

mkdir -p results

for patrons in "${PATRON_COUNTS[@]}"; do
    for sched in "${SCHEDULERS[@]}"; do
        for seed in "${SEEDS[@]}"; do
            echo "Running: patrons=$patrons sched=$sched seed=$seed"
            make run ARGS="$patrons $sched $S $seed" >> results/raw_${patrons}_${sched}_${seed}.txt
        done
    done
done

echo "All runs complete."