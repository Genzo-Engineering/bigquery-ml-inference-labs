-- Remplacer <REGION> et <BUCKET_NAME> par la région et le bucket du lab.
CREATE OR REPLACE EXTERNAL TABLE `onnx_demo.wildlife`
WITH CONNECTION `<REGION>.onnx_conn`
OPTIONS (
  object_metadata = 'SIMPLE',
  uris = ['gs://<BUCKET_NAME>/gsp1248/images/*']
);

LOAD DATA OVERWRITE `onnx_demo.classifier` (
  ID INT64,
  Classification STRING
)
FROM FILES (
  format = 'CSV',
  uris = ['gs://<BUCKET_NAME>/gsp1248/classifier.csv']
);
