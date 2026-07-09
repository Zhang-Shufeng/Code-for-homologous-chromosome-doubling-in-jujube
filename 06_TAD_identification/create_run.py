import sys
iii1 = sys.argv[1]
ooo1 = sys.argv[2]

f = open(iii1).read().split('\n')
fw = open(ooo1,'w')
ad = []
for i in f:
    if len(i) != 0 :
        s = i.split(',')
        if len(s[0]) != 0:
            ad.append(s[0])
dd = {}
for item_str in ad:
    if item_str not in dd:
        dd[ item_str ] = 1
    else:
        dd[ item_str ] += 1

a = 1
for key in dd:
    fw.write("python select_contiguous_column_row.py "+iii1+" 111 "+str(key)+"_10k.matrix "+str(a)+" "+str(dd[key]+a-1)+" "+str(a+2)+" "+str(a+2+dd[key])+"\n")
    # print(key,"\t",a,"\t",dd[key],"\t",a+2,"\t",a+2+dd[key])
    a=a+dd[key]
fw.write('rm -rf 111')
