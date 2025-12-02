#!/bin/bash

# start-dfs.sh
# start-yarn.sh

# hdfs dfs -mkdir -p /logs/raw
# hdfs dfs -put -f logs/access_10000.log /logs/raw/

hdfs dfs -rm -r -f /logs/output/ipcount

hadoop jar /opt/homebrew/Cellar/hadoop/*/libexec/share/hadoop/tools/lib/hadoop-streaming-*.jar \
    -input /logs/raw/access_10000.log \
    -output /logs/output/ipcount \
    -mapper mapper.py \
    -reducer reducer.py \
    -file mapper.py \
    -file reducer.py

echo "------ RESULTS ------"
hdfs dfs -cat /logs/output/ipcount/part-00000
