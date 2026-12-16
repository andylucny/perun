#!/bin/bash
#SBATCH --job-name=ncut-training
#SBATCH --account=p9999-26-t
#SBATCH --partition=gpu_short
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=8
#SBATCH --gres=gpu:1
#SBATCH --mem=256G
#SBATCH --time=12:00:00
#SBATCH --output=train-%j.log

set -e
module load Python/3.12.3-GCCcore-13.3.0
source "$HOME/venvs/perun/bin/activate"

export HF_TOKEN=hf_XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
python -u model_training.py

# usage:  sbatch train.sh
