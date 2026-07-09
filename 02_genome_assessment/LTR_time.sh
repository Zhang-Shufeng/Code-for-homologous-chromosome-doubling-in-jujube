gt suffixerator  -db ref.fa -indexname ref -tis -suf -lcp -des -ssp -sds -dna
gt ltrharvest -index ref -minlenltr 100 -maxlenltr 7000 -mindistltr 1000 -maxdistltr 15000 -mintsd 4 -maxtsd 20 -motif TGCA -motifmis 1 -similar 85 -vic 60 -seed 20 -seqids yes > ref.harvest.scn
LTR_FINDER_parallel -seq ref.fa -t 24 -harvest_out -size 5000000 -time 1500 -w 2 -C -D 15000 -d 1000 -L 7000 -l 100 -p 20 -M 0.85
cat *scn > raw.scn
LTR_retriever -genome ref.fa -inharvest raw.scn -threads 60

grep "lLTR" ref.fa.pass.list.gff3 |cut -f 1,4,5,9|sed "s/;/\t/g"|cut -f 1,2,3,4|sed "s/ID=//g" > lLTR.bed
grep "rLTR" ref.fa.pass.list.gff3 |cut -f 1,4,5,9|sed "s/;/\t/g"|cut -f 1,2,3,4|sed "s/ID=//g" > rLTR.bed
paste lLTR.bed rLTR.bed > LTR.bed
python ../bed_fq.py ref.fa LTR.bed LTR_raw_fa
cd LTR_raw_fa
ls *.fa | while read a;do mafft --auto $a > $a.1;done
ls *.fa | while read a;do distmat $a.1 -nucmethod 0 -outfile $a.k ;done
grep "lLTR" *.k |cut -f 3|sed "s/ //g"|awk '$1 > 0.001' > all.k.list
awk '{printf "%s\t%.6e\n", $1, ($1*0.01)/(2*7.77e-9)}' all.k.list > ../all.resoult.bed