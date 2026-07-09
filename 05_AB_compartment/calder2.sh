ln -s /data/02_work/zhsf/wenjian/12_D_R_hap_new/05_hic/01_HapA/01_hicpro/DZ_analysis/hic_results/matrix/DZ/raw/50000/DZ_50000_abs.bed ./
sed  '/7666/,/7677/d' DZ_50000_abs.bed > DZ_50000_abs.bed.1
#sed -i "s/DZ_hap1_//g" DZ_50000_abs.bed.1
grep -v -e '7666' -e '7667' -e '7668' -e '7669' -e '7670' -e '7671' -e '7672' -e '7673' -e '7674' -e '7675' -e '7676' -e '7677'  DZ_50000.matrix > DZ_50000.matrix.2
conda activate hicexplorer
hicConvertFormat --matrices DZ_50000.matrix.2 --bedFileHicpro DZ_50000_abs.bed.1 --inputFormat hicpro --outputFormat cool -o DZ_matrix.cool --resolutions 50000
hicNormalize -m DZ_matrix.cool --normalize smallest -o DZ_matrix_Normalize.cool
hicCorrectMatrix correct --matrix DZ_matrix_Normalize.cool --correctionMethod KR --outFileName DZ_matrix_Normalize_Correct.coolconda activate hicexplorer22
ln -s /data/02_work/zhsf/wenjian/12_D_R_hap_new/07_cut_tag/02_mapping/01_Hap1/02_aligment/01_H3K4me3/DZ_H3K4me3_1_sort_fill.bam ./
ln -s /data/02_work/zhsf/wenjian/12_D_R_hap_new/07_cut_tag/02_mapping/01_Hap1/02_aligment/01_H3K4me3/DZ_H3K4me3_1_sort_fill.bam.bai ./
sambamba depth window -t 10 -w 500 DZ_H3K4me3_1_sort_fill.bam > DZ_hap1_depth.bed
grep -v "#" DZ_hap1_depth.bed |awk '{print $1,$2,$3-1,$5}' OFS="\t"  > DZ_hap1_depth.bed.1
grep -v "Ctg" DZ_hap1_depth.bed.1 > DZ_hap1_depth.bed.2
sed -i "s/DZ_hap1_//g" DZ_hap1_depth.bed.2
mkdir 01_work
Rscript calder -i DZ_matrix_Normalize_Correct.cool -t cool -b 50000 -g others --chr_prefix Chr -f DZ_hap1_depth.bed.2 -p 40 -o ./01_work