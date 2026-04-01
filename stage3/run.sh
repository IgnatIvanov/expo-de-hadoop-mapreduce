#!/bin/bash

hdfs dfs -get /de-study/3_code_and_name/part-00000
mv part-00000 code-and-name.txt

hadoop jar $HADOOP_STREAMING_JAR \ 
-input /de-study/3_code_and_count \ 
-output /de-study/3_joined \ 
-mapper "python3 mapper.py" \ 
-reducer "python3 reducer.py" \ 
-files code-and-name.txt#code-and-name.txt
-D mapreduce.job.output.key.comparator.class=org.apache.hadoop.mapred.lib.KeyFieldBasedComparator \ 
-D mapreduce.partition.keycomparator.options="-n"



hadoop jar $HADOOP_STREAMING_JAR -D mapreduce.job.output.key.comparator.class=org.apache.hadoop.mapred.lib.KeyFieldBasedComparator -D mapreduce.partition.keycomparator.options="-n" -files code-and-name.txt#code-and-name.txt -input /de-study/3_code_and_count -output /de-study/3_joined -mapper "python3 mapper.py" -reducer "python3 reducer.py"
