#!/bin/bash

# Usage: ./sysbench_mem.sh <block_size> <total_size>
# Example: ./sysbench_mem.sh 1M 100G

BLOCK_SIZE=${1:-1M}
TOTAL_SIZE=${2:-1G}

sysbench --test=memory \
  --memory-block-size=$BLOCK_SIZE \
  --memory-total-size=$TOTAL_SIZE \
  run > ./sysbench_mem_${BLOCK_SIZE}_${TOTAL_SIZE}.txt