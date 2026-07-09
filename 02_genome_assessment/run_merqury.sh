#!/bin/bash
set -euo pipefail

source ~/miniconda3/etc/profile.d/conda.sh
# source /data/software/miniconda3/etc/profile.d/conda.sh

/data/02_work/Merquery/merqury-1.3/best_k.sh 378613564

K=19

MERYL=/data/02_work/Merquery/meryl-1.4.1/bin/meryl

$MERYL k=$K count output meryl1 illumina.clean.1.fq.gz
$MERYL k=$K count output meryl2 illumina.clean.,2.fq.gz
$MERYL union-sum output read.meryl meryl1 meryl2

conda activate merqury

merqury.sh read.meryl genome.fa genome