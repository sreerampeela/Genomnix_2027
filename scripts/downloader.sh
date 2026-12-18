#### This is the first script to run #####
### System config: 2 threads; 8GB RAM (need 16 min cores and 256GB for full run)

## Stage 1: Install dependencies ##
mkdir softwares
cd softwares
conda create -n wgs_variant_calling python==3.12
conda activate wgs_variant_calling
# fasp v = 0.23.4; prefetch v = 2.10.0; fastqc v = 0.13.0
conda install -c bioconda -c conda-forge sra-tools fastp fastqc -y

## Set configs (user repository for all output files)
vdb-config -i

## SRA ids
### SRR7890825 - BRCA (tumor)
### SRR7890826 - B-lymphoblast (normal)
## Both are HiSeq XTen and spot size of 150 PE reads
cd ../data
fastq-dump --split-files --gzip -X 10000 SRR7890826
fastq-dump --split-files --gzip -X 10000 SRR7890825

# Pre-processing QC check
fastqc *.gz # all samples at once; specify file names for separate runs
# Inspect FASTQC reports




