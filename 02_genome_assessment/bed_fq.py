#!/usr/bin/env python3
import sys
import os
from pyfaidx import Fasta

if len(sys.argv) != 4:
    sys.stderr.write(
        "Usage: python extract_LTR_pairs_to_fa.py genome.fa LTR_pairs.bed out_dir\n"
    )
    sys.exit(1)

genome_fa = sys.argv[1]
bed_file  = sys.argv[2]
out_dir   = sys.argv[3]

os.makedirs(out_dir, exist_ok=True)

# 读取基因组
genome = Fasta(genome_fa, as_raw=True)

pair_id = 0

with open(bed_file) as bed:
    for line in bed:
        if line.strip() == "" or line.startswith("#"):
            continue

        fields = line.strip().split()
        if len(fields) < 8:
            sys.stderr.write("ERROR: BED format error:\n" + line)
            sys.exit(1)

        chr_l, l_start, l_end, l_id, chr_r, r_start, r_end, r_id = fields[:8]

        l_start = int(l_start)
        l_end   = int(l_end)
        r_start = int(r_start)
        r_end   = int(r_end)

        pair_id += 1
        out_fa = os.path.join(out_dir, f"LTR_pair_{pair_id}.fa")

        # BED: 0-based, half-open
        l_seq = genome[chr_l][l_start:l_end]
        r_seq = genome[chr_r][r_start:r_end]

        with open(out_fa, "w") as out:
            out.write(f">{l_id} {chr_l}:{l_start}-{l_end}\n")
            out.write(str(l_seq) + "\n\n")
            out.write(f">{r_id} {chr_r}:{r_start}-{r_end}\n")
            out.write(str(r_seq) + "\n")
