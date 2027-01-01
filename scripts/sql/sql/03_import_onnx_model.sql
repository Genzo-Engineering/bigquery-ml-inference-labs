CREATE OR REPLACE MODEL `onnx_demo.model`
OPTIONS (
  MODEL_TYPE = 'ONNX',
  MODEL_PATH = 'gs://<BUCKET_NAME>/gsp1248/resnet18.onnx'
);
