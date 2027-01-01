SELECT *
FROM `<PROJECT_ID>.onnx_demo.classifier`
WHERE EXISTS (
  SELECT 1
  FROM ML.PREDICT(
    MODEL `onnx_demo.model`,
    (
      SELECT
        ML.RESIZE_IMAGE(ML.DECODE_IMAGE(data), 224, 224, FALSE) AS input
      FROM `onnx_demo.wildlife`
    )
  )
  WHERE class_label = ID - 1
);
