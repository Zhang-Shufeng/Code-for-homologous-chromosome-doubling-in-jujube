alignmentSieve --numberOfProcessors 1 --bam DZ_H3K4me3_1_sort.bam --outFile DZ_H3K4me3_1_sort_fill.bam --filterMetrics DZ_H3K4me3_1_alignmenlignmentSieve.log --ignoreDuplicates  --minMappingQuality 20 --samFlagExclude 260

estimateReadFiltering --numberOfProcessors 1 --bam DZ_H3K4me3_2_sort.bam --sampleLabels DZ_H3K4me3_2 --outFile DZ_H3K4me3_2.tsv --ignoreDuplicates --minMappingQuality 20 --samFlagExclude 260 

samtools index -@ 10 DZ_H3K4me3_1_sort_fill.bam 

bamCoverage -p 1 --bam DZ_H3K4me3_1_sort_fill.bam -o DZ_H3K4me3_1_sort_fill.bw --binSize 50 --normalizeUsing RPKM --effectiveGenomeSize 383416478
