#CutTag Analysis Process

## reads mapping
```
bowtie2 index DZ_hap1.Hifi.final.fa 
bowtie2 -p 10 -x DZ_hap1.Hifi.final -1 H3K4me3_1_ZK_R1.fq -2 H3K4me3_1_ZK_R2.fq -S H3K4me3_1.sam 2>1.log
samtools view -@ 10 -bS DZ_H3K4me3_1.sam > DZ_H3K4me3_1.bam
samtools sort -@ 10 DZ_H3K4me3_1.bam -o DZ_H3K4me3_1_sort.bam
samtools index -@ 10 DZ_H3K4me3_1_sort.bam
```

## deepTools
```
bash deepTools.sh
```

## peak calling

```
macs3 callpeak -g 383416478 -t DZ_H3K4me3_1_sort_fill.bam --name DZ_H3K4me3_1 -f BAMPE --keep-dup all -q 0.075 --cutoff-analysis
```

## Repeat peak normalization

```
idr --samples DZ_H3K4me3_1_peaks.narrowPeak DZ_H3K4me3_2_peaks.narrowPeak --idr-threshold 0.05 --output-file DZ_H3K4me3_peaks_idr.txt --plot --input-file-type narrowPeak --rank p.value
```

## peak Annotation
```
python gff3togtf.py DZ_hap1.final.gff3 > DZ_hap1.final.gtf
uropa --bed DZ_H3K4me3_peaks_idr.txt --gtf DZ_hap1.final.gtf --feature-anchor start --feature gene  --distance 3000 --relative-location Upstream OverlapStart --show-attributes gene_id -o DZ_H3K4me3_uropa
```



