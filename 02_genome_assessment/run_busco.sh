#!/bin/sh
#current=`pwd`
#pwd_gseq=/data/02_work/

input_list=$1

cat $input_list | while read name
do 
 # ln -s $pwd_gseq/$name.Hifi.final.fas .
  busco -i $name.Hifi.final.fas -l /data/02_work/02_software/01_package/busco-5.2.2/database/lineages/embryophyta_odb10 -o $name.busco -m genome -c 30


done

date
