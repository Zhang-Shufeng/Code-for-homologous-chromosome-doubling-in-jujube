#Hi-C data Preprocessing

##Step1. Hi-C pro
```
HiC-Pro -c config-hicpro.txt -i hic-data -o hic-resoult
```

## Step2. Hi-C Standardization
```
hicConvertFormat --matrices 2x_50000.matrix --bedFileHicpro 2x_50000_abs.bed --inputFormat hicpro --outputFormat cool -o 2x_matrix.cool --resolutions 50000 #Format conversion of 2x genome
hicConvertFormat --matrices 4x_50000.matrix --bedFileHicpro 4x_50000_abs.bed --inputFormat hicpro --outputFormat cool -o 4x_matric.cool --resolutions 50000 #Format conversion of 4x genome

hicNormalize -m 2x_matrix.cool --normalize smallest -o 2x_matrix_Normalize.cool #Normalize to the minimum readout
hicNormalize -m 4x_matrix.cool --normalize smallest -o 4x_matrix_Normalize.cool

hicCorrectMatrix correct --matrix 2x_matrix_Normalize.cool --correctionMethod KR --outFileName 2x_matrix_Normalize_KR_Correct.cool #KR Standardization
hicCorrectMatrix correct --matrix 2x_matrix_Normalize.cool --correctionMethod ICE --outFileName 2x_matrix_Normalize_ICE_Correct.cool #ICE Standardization

```
