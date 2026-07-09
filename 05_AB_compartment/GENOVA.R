library(GENOVA)
Hap1_DZ_50kb <- load_contacts(
signal_path = './DZ_50000_iced.matrix',
indices_path = './DZ_50000_abs.bed',
sample_name = "hap1_DZ",
colour = "black"
)

Hap1_RG_50kb <- load_contacts(
signal_path = './RG_50000_iced.matrix',
indices_path = './RG_50000_abs.bed',
sample_name = "hap1_RG",
colour = "red"
)

H3K27acPeaks = read.delim('./DZ_H3K4me3_1_peaks.narrowPeak',
header = FALSE)

CS_out = compartment_score(list(Hap1_DZ_50kb, Hap1_RG_50kb),
bed = H3K27acPeaks)

saddle_out = saddle(list(Hap1_DZ_50kb, Hap1_RG_50kb),
CS_discovery = CS_out,
bins = 50)
visualise(saddle_out)
