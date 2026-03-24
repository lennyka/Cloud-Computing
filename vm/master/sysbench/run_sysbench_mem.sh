# Usage: ./sysbench_mem.sh <block_size> <total_size>

BLOCK_SIZE=${1:-1M}
TOTAL_SIZE=${2:-10G}

sysbench memory \
  --memory-block-size=$BLOCK_SIZE \
  --memory-total-size=$TOTAL_SIZE \
  run > ./sysbench_mem_${HOSTNAME}_${BLOCK_SIZE}_${TOTAL_SIZE}.txt