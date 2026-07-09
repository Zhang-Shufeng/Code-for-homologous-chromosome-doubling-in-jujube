wc -l 50000_abs.bed
perl test_Cworld-dekker.pl -i 50000_iced.matrix -j 50000_abs.bed -o 50k_Cworld-dekker.matrix -n 15240
perl -I /data/02_work/Cworld-dekker/cworld-dekker-master/lib/ /data/02_work/hanlu/01_software/01_install/cworld-dekker-mast
er/scripts/perl/matrix2loess.pl -i 50k_Cworld-dekker.matrix
ln -s /data/02_work/01_pangenome26/02_gene_annotation/03_RG/01-gff3/final.gff3 ./ln -s /data/02_work/yangm/0
3_project/01_pangenome26/02_gene_annotation/03_RG/01-gff3/final.gff3 ./
cut -f 1,3,4,5,9 final.gff3 |grep "gene"|sed "s/ID=//g"| cut -f 1,3,4,5|grep "Chr" > gene.bed
cut -f 1,3,4,5,9.final.gff3 |grep "gene"|sed "s/ID=//g"| cut -f 1,3,4,5|grep "Chr" >_gene.bed
cat_gene.bed gene.bed > gene.bed
python2 /data/02_work/Cworld-dekker/cworld-dekker-master/scripts/python/matrix2EigenVectors.py -i 50k_Cworld-dekker.zScore.matrix.gz -r gene.bed
cut -f 1,2,3,6 50k_Cworld-dekker.zScore.compartments > AB.bed
