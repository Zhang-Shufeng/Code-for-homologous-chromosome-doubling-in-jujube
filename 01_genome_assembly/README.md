# T2T genome assemble and annotation 

## Step1. genome assemble 
```
hifiasm -o output -t 40 --ul-cut 15000 -D10 --hom-cov 71 --ul ONT_pass_reads.fasta.gz Hifi.ccs.fastq.gz --h1 Hic_clean.R1.fastq.gz --h2 Hic_clean.R1.fastq.gz >hap.log
```

## Step3. Eliminating redundant or overlapping contigs from the assembled genome
```
bash purge.sh 
```

## Step4. Anchoring to chromosomes
```
bash yahs.sh
###Chromosome anchoring for Hi-C
ragtag.py correct ref.T2T.fa Hifi.p.purged_cp_mt.fas -t 40
ragtag.py scaffold ref.T2T.fa ragtag_output/ragtag.correct.fasta -t 40
ragtag.py patch cns.fasta ragtag_output/ragtag.scaffold.fasta -t 40
### Chromosome anchoring for RagTag
```

## Step5. Fill the gap
```
python quartet.py  GapFiller  -d  hap.fa  -g HiFi.ccs.fasta -t 30 --minimapoption \'-x map-hifi\'

```

## Step6. Telomere and centromere identification
```
perl search_motif.pl -i input.fa -m motif.txt -o telomere.bed
bamcoverage.sh Chip_R1 Chip_R2 Input_R1 Input_R2 genome.fa 

```

## Step7. Genome annotation
```
bash genome_annotation.sh

```