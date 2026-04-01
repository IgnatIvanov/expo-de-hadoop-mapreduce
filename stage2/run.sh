#!/bin/bash
hadoop jar $HADOOP_STREAMING_JAR \ 
-input /de-study/3-stage2 \ 
-output /de-study/3_code_and_name \ 
-mapper "python3 mapper.py" \ 
-reducer "python3 reducer.py"



hadoop jar $HADOOP_STREAMING_JAR -input /de-study/3-stage2 -output /de-study/3_code_and_name -mapper "python3 mapper.py" -reducer "python3 reducer.py"