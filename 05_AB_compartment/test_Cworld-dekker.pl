use Getopt::Long;
my %opt;
GetOptions("i=s"=>\$opt{i},"j=s"=>\$opt{j},"o=s"=>\$opt{o}, "n=i"=>\$opt{n});
$usage="
Usage: $program 
	-i	input matrix file
	-j	input bed file
	-o	output matrix file
	-n	bin number (default: 1)
";

my $usage= "perl $0 -i <matrix> -j <bed> -o <Output> -n <bin number>";
$opt{n}||=1;

die $usage if(!defined $opt{i} || !defined $opt{j}|| !defined $opt{o} || !defined $opt{n});

open (F,$opt{i});
while (<F>) {
	chomp;
	@tmp=split;
	$tmp[0]++;
	$tmp[1]++;
	$hash{$tmp[0]}{$tmp[1]}=$tmp[2];
	$hash{$tmp[1]}{$tmp[0]}=$tmp[2];
}
close F;

open (T,$opt{j});
while (<T>) {
	chomp;
	@tmp=split;
	$t="HIC__${tmp[3]}|aaa|$tmp[0]:$tmp[1]-$tmp[2]";
	$num{$tmp[3]}=$t;
	$total_t="$total_t\t$t";
}
close T;

open (O,">$opt{o}");
print O "$total_t\n";
for ($i=1;$i<=$opt{n};$i++) {
	print O "$num{$i}\t";
	for ($j=1;$j<=$opt{n};$j++){
		if (!defined $hash{$i}{$j}) {
			$hash{$i}{$j}=0;
		}
		if ($j!=$opt{n}) {
			print O "$hash{$i}{$j}\t";
		}
		else {
			print O "$hash{$i}{$j}\n";
		}
	}
}
close F;
close O;

