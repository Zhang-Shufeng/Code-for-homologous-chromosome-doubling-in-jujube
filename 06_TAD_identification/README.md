#Identification of TAD

##Step1. Data preprocessing
```
perl test_TopDom.pl -i DZ.matrix -j DZ.abs.bed -o dz_10k_TopDom_23.1.4.matrix -n 38349 #行数
python replace.py dz_10k_TopDom_23.1.4.matrix dz_10k_TopDom_23.1.4.matrix.csv
python create_run.py dz_10k_TopDom_23.1.4.matrix.csv create_run.sh
bash create_run.sh
```

##Step2. TopDom
```
Rscript TopDom_v0.0.2.R
```

