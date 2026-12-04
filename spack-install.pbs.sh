#!/bin/bash -l

#PBS -l walltime=04:00:00
#PBS -o ./log.install
#PBS -e ./log.install.err
#PBS -j oe
#PBS -k eod
#--- get 1 cpu per thread
##PBS -l select=1:ncpus=128:mem=256GB
#PBS -l select=1:ncpus=64:mem=128GB
#PBS -l job_priority=economy
#--- 
#PBS -N spack-install
#PBS -A nmmm0015
##PBS -q main
#PBS -q develop
#

umask 0022
#alias git-lfs='/glade/u/apps/derecho/25.10/opt/view/bin/git-lfs'

echo "pwd:`pwd`"
date
echo "module list:"
module list

# assume cwd is in <repo-base>/envs/<env>
source ../../setup.sh
module --force purge
printenv

echo "path:$PATH"
export PATH=$PATH:/glade/u/apps/casper/24.12/spack/opt/spack/git-lfs/3.5.1/gcc/12.4.0/aivb/bin
echo "path:$PATH"
echo "module list:"
module list
echo "which git: $(which git)"
echo "git version: $(git --version)"
echo "which git-lfs: $(which git-lfs)"
echo "git-lfs version: $(git-lfs --version)"
spack env activate .

echo "spack install"
#spack install
#spack install --concurrent-packages=2 --jobs=128
spack install --concurrent-packages=2 --jobs=64
echo "spack install complete"

