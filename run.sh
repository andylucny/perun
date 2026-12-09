#!/bin/bash
set -e

srun --account=p9999-26-t --partition=gpu_short \
     --nodes=1 --ntasks=1 --cpus-per-task=8 \
     --gres=gpu:1 --time=00:30:00 --pty bash 
