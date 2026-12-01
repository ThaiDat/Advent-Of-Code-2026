#!bash
if (($# < 1 || $# > 2)); then
  echo "Usage: $0 'command and args' [runs]" >&2
  exit 2
fi

command_string=$1
runs=${2:-100}
total_ns=0

for ((i = 1; i <= runs; i++)); do
  start=$(date +%s%N)
  eval "$command_string" >/dev/null
  end=$(date +%s%N)

  total_ns=$((end - start + total_ns))
done

printf "Average runtime: %.3f ms\n" $((total_ns / runs / 1000000))
