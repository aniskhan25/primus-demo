# Primus on LAIF

Llama 3.1 8B smoke test on four LUMI GPUs: 10 steps, BF16, TP=4, mock data.

Uses the October 28 LAIF **plus** image with Transformer Engine, Primus **v26.10.0**, and its matched Megatron Core **0.19.2**. No custom source patches or package installs.

From this directory on LUMI:

```bash
bash setup.sh
sbatch --account=YOUR_PROJECT run.sh
```

The job creates a container venv and runs Primus. Check `slurm-JOBID.out` and `output/lumi/$USER/primus-laif-demo/logs/pre_trainer/rank-3/debug.log` for ten completed iterations and finite loss. Check Slurm for exit code 0.

The TE configuration passed on four GPUs; this simplified launcher has only been syntax-checked. Real-data and multi-node training are untested.
