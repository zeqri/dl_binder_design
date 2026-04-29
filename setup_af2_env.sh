#!/bin/bash
#SBATCH --job-name=af2
#SBATCH --account=atmlaml
#SBATCH --partition=booster
#SBATCH --time=1:30:00
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=12
#SBATCH --cpus-per-task=1
#SBATCH --gres=gpu:1
#SBATCH --output=job_%j.out
#SBATCH --error=job_%j.err


module load Stages/2024
module load GCCcore/.12.3.0
module load  Python/3.11.3 
module load CUDA/12
module load cuDNN/8.9.2.26-CUDA-12

source /p/project1/profound/al-zeqri1/dl_binder_design/envs/af2_env/bin/activate

NVIDIA_LIB=/p/project1/profound/al-zeqri1/dl_binder_design/envs/af2_env/lib/python3.11/site-packages/nvidia
export LD_LIBRARY_PATH=$NVIDIA_LIB/cusolver/lib:$NVIDIA_LIB/cublas/lib:$NVIDIA_LIB/cusparse/lib:$NVIDIA_LIB/nvjitlink/lib:$LD_LIBRARY_PATH 


#  python /p/project1/profound/al-zeqri1/dl_binder_design/af2_initial_guess/predict.py\
#     -pdbdir /p/project1/profound/al-zeqri1/dl_binder_design/outputs/mpnn_out_red  \
#     -outpdbdir /p/project1/profound/al-zeqri1/dl_binder_design/outputs/af2_out_red  \
#     -binder_chain E  \
#     -target_chains A,B,C,D\
#     -debug 

 python /p/project1/profound/al-zeqri1/dl_binder_design/af2_initial_guess/predict.py\
    -pdbdir /p/project1/profound/al-zeqri1/dl_binder_design/outputs/mpnn_out_red  \
    -outpdbdir /p/project1/profound/al-zeqri1/dl_binder_design/outputs/af2_out_red  \
    -binder_chain E  \
    -target_chains A\
    -debug 

