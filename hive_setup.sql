CREATE EXTERNAL TABLE IF NOT EXISTS access_logs (
    ip STRING,
    dash1 STRING,
    dash2 STRING,
    datetime STRING,
    request STRING,
    useragent STRING,
    extra STRING
)
ROW FORMAT SERDE 'org.apache.hadoop.hive.serde2.RegexSerDe'
WITH SERDEPROPERTIES (
  "input.regex" = "^(\\S+) (\\S+) (\\S+) \\[(.*?)\\] \\\"(.*?)\\\" \\\"(.*?)\\\" \\\"(.*?)\\\"$"
)
LOCATION '/logs/raw/';
