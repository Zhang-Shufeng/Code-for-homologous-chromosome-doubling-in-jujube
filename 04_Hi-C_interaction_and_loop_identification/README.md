#Hi-C interaction and loop identification

##Step1. Hi-C interaction
```
bash fit-HiC.sh
```

##Step2. hiccups
```
java -Xmx25000m -Xms8000m -jar /data/02_work/juicertools/juicer_tools_1.22.01.jar hiccups --cpu -r 10000 -f 0.1 -p 2  -i 5 -d 20000 --ignore-sparsity --threads 20 Hifi.final.bwt2pairs.validPairs.hic hiccup_loop
```

##Step3. hicexploter
```
hicDetectLoops -m matrix_10k_Normalize.cool -o loops.bedgraph --maxLoopDistance 2000000 --windowSize 10 --peakWidth 6 --pValuePreselection 0.05 --pValue 0.05
```

##Step4. mustache
```
python3 ./mustache/mustache/diff_mustache.py -f data1.hic  -pt 0.05 -pt2 0.1 -o output -r 10000 -st 0.8
```


