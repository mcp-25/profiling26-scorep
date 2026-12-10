#!/bin/bash
#SBATCH --time=00:10:00           # Walltime in hh:mm:ss
#SBATCH --nodes=1               # Number of nodes
#SBATCH --job-name=scorep
#SBATCH --partition=boost_usr_prod
#SBATCH -q boost_qos_dbg
#SBATCH --exclusive

module purge
module load profile/archive
module load scorep/8.3--intel-oneapi-mpi--2021.10.0--intel--2021.10.0
module load scalasca/2.6.1--intel-oneapi-mpi--2021.10.0--intel--2021.10.0

pool=( 1 2 4 8 16 )

make &&
for ranks in "${pool[@]}"
do
	scalasca -analyze -t -e "scorep-${SLURM_JOB_ID:-manual}-${ranks}" srun --cpu-bind=cores --cpus-per-task=2 -n "$ranks" ./exe 4 20000
done

