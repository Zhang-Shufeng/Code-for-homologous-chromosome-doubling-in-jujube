python /data/02_work/fitHic/fithic-master/fithic/utils/HiCPro2FitHiC.py -i 10000.matrix -b 10000_abs.bed -o ./
mv fithic.fragmentMappability.gz fithic.fragmentMappability.gz
mv fithic.interactionCounts.gz fithic.interactionCounts.gz
nohup fithic -i fithic.interactionCounts.gz -f fithic.fragmentMappability.gz -r 10000 -o ./ &
