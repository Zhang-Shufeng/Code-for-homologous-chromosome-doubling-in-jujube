#genome assessment

##Step1. BUSCO
```
bash run_busco.sh
```

## Step2. merqury
```
bash run_merqury.sh
```

## Step3. LAI
```
gt suffixerator -db genome.fa -indexname genome-fa -tis -suf -lcp -des -ssp -sds -dna
gt ltrharvest -index genome-fa -minlenltr 100 -maxlenltr 7000 -mindistltr 1000 -maxdistltr 15000 -mintsd 4 -maxtsd 20 -motif TGCA -motifmis 1 -similar 85 -vic 60 -seed 20 -seqids yes > genome.fa.harvest.scn
LTR_FINDER_parallel -seq genome.fa -t 24 -harvest_out -size 5000000 -time 1500 -w 2 -C -D 15000 -d 1000 -L 7000 -l 100 -p20 -M 0.85
cat genome.fa.harvest.scn genome.fa.finder.combine.scn >genome.fa.rawLTR.scn
LTR_retriever -genome genome.fa -inharvest genome.fa.rawLTR.scn -threads 24  &>ltr-retriever.log
```

## Step4. LTR Insert time
```
bash LTR_time.sh

```