ln -s ../01_finally_assembly/02_finally_fa/hap1.Hifi.final.fas hap1.Hifi.final.fa
bismark_genome_preparation --parallel 20 ./   #建立索引
nohup bismark -p 10  --genome ./ --basename hap1 -1 00_data/_1.WGBS.clean.R1.fq.gz -2 00_data/_1.WGBS.clean.R2.fq.gz & #比对
nohup samtools sort -@ 30 1_pe.bam -o _1_pe.sort.bam &
samtools index -@ 30 _1_pe.sort.bam &
BatMeth2 index -g hap1.Hifi.final.fa
BatMeth2 calmeth -Q 20 --remove_dup --coverage 4 -nC 1 --genome _hap1.Hifi.final.fa --binput _1_pe.sort.bam --methratio _1_Meth
more _hap1.final.gff3 |grep "gene"|awk -F'\t' '{print $1"\t"$4"\t"$5"\t"$9"\t"$7}'|sed "s/ID=//g" > _hap1_gene.bed5
