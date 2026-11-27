#!/bin/bash
#SBATCH --job-name=primus-demo
#SBATCH --partition=dev-g
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --gpus-per-node=4
#SBATCH --cpus-per-task=28
#SBATCH --mem-per-gpu=60G
#SBATCH --time=00:15:00
#SBATCH --output=slurm-%j.out

set -euo pipefail
module --force purge
module load Local-LAIF lumi-aif-singularity-bindings
SIF=/appl/local/laifs/containers/lumi-multitorch-u24r72f21m50t211-20261028_090706/lumi-multitorch-plus-u24r72f21m50t211-20261028_090706.sif

# One container; Primus starts the four workers.
srun --ntasks=1 --kill-on-bad-exit=1 singularity exec "$SIF" bash -c '
set -euo pipefail
DEMO_ROOT="$1"
[[ -d "$DEMO_ROOT/.venv" ]] || python -m venv --system-site-packages "$DEMO_ROOT/.venv"
source "$DEMO_ROOT/.venv/bin/activate"
cd "$DEMO_ROOT/Primus"
export PYTHONPATH="$PWD/third_party/Megatron-LM:$PWD${PYTHONPATH:+:$PYTHONPATH}"
export PRIMUS_WORKSPACE="$DEMO_ROOT/output"
export PRIMUS_SKIP_PIP=1 PRIMUS_AUTO_INSTALL=0 PRIMUS_AUTO_DEPS_SYNC=0
export NNODES=1 NODE_RANK=0 GPUS_PER_NODE=4 OMP_NUM_THREADS=7
exec bash runner/primus-cli direct -- train pretrain \
    --config "$DEMO_ROOT/demo.yaml" --backend_path "$PWD/third_party/Megatron-LM"
' bash "$SLURM_SUBMIT_DIR"
