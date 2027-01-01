# GSP1248 — Notes d'architecture

- Alignement régional strict (`<REGION>`, ex. `europe-west4`) entre `onnx_conn`, `onnx_demo` et la réservation de slots.
- Permissions : `Storage Object Admin` sur le bucket pour lire `images/`, `classifier.csv` et `resnet18.onnx`.
- Inférence : réservation de slots (ex. 100 slots) assignée au type de job `QUERY` sur le projet avant d'exécuter `ML.PREDICT`, avec correspondance d'index `class_label = ID - 1`.
