#!/bin/bash


hadoop jar $HADOOP_STREAMING_JAR \ 
-D stream.num.map.output.key.fields=2 \ 
-D mapreduce.job.output.key.comparator.class=org.apache.hadoop.mapreduce.lib.partition.KeyFieldBasedComparator \ 
-D mapreduce.partition.keypartitioner.options=-k1,1 \ 
-D mapreduce.partition.keycomparator.options="-k1,1 -k2,2" \ 
-partitioner org.apache.hadoop.mapred.lib.KeyFieldBasedPartitioner \ 
-input /de-study/3-stage2 \ 
-output /de-study/3_code_and_name \ 
-mapper "python3 mapper.py" \ 
-reducer "python3 reducer.py"


hadoop jar $HADOOP_STREAMING_JAR -D stream.num.map.output.key.fields=2 -D mapreduce.job.output.key.comparator.class=org.apache.hadoop.mapreduce.lib.partition.KeyFieldBasedComparator -D mapreduce.partition.keypartitioner.options=-k1,1 -D mapreduce.partition.keycomparator.options="-k1,1 -k2,2" -partitioner org.apache.hadoop.mapred.lib.KeyFieldBasedPartitioner -input /de-study/3-stage2 -output /de-study/3_code_and_name -mapper "python3 mapper.py" -reducer "python3 reducer.py"