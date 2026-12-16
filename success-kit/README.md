
# Success Kit

## Service

## Technical Support

## Training


整合 Big Query
gcloud auth login
gcloud auth application-default login

選 ags-estate 專案
gcloud projects list
gcloud config set project gen-lang-client-0207186537
gcloud auth application-default set-quota-project gen-lang-client-0207186537


bq show eonone_service_guide.event_ids
bq show --schema --format=prettyjson eonone_service_guide.event_ids


將 raw txt 轉成 ndjson
python3 event_id_raw_to_json.py
output: event_id_raw.ndjson


將 ndjson 匯入
bq load --source_format=NEWLINE_DELIMITED_JSON --replace \
  eonone_service_guide.stg_events ./event_id_raw.ndjson \
  event_id:STRING,severity:STRING,category_module:STRING,message:STRING,first_line_message:STRING,cause:STRING,action:STRING


驗證
bq query --use_legacy_sql=false '
SELECT COUNT(*) AS total, COUNT(DISTINCT event_id) AS uniq
FROM eonone_service_guide.stg_events'


EonOne Event ID Dashboard v261210

https://datastudio.google.com/reporting/a19d8ef3-edc7-4b04-8299-bbad7748fb11/page/PiIFG


