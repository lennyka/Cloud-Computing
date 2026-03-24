#!/bin/bash

# Usage: ./run_sysbench.sh <max_prime>
# Example: ./run_sysbench.sh 15000

if [ -z "$1" ]; then
  echo "Usage: $0 <cpu-max-prime>"
  exit 1
fi

parameter="$1"
sysbench --test=cpu --cpu-max-prime="$parameter" run > ./sysbench_maxprime_"$parameter".txt