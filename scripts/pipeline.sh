#!/bin/bash

fastqc data/sample.fastq -o qc/

fastp -i data/sample.fastq -o clean/sample_clean.fastq

bwa mem reference/ecoli.fa clean/sample_clean.fastq > results/aligned.sam

samtools view -bS results/aligned.sam > results/aligned.bam
