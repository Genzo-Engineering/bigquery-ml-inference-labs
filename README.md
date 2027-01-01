# BigQuery ML Inference Labs (GSP1247 & GSP1248)

Dépôt portfolio documentant deux pipelines d'inférence **BigQuery ML** exécutés directement en **GoogleSQL**, sans pipeline Python externe. L'objectif est de démontrer la maîtrise des **modèles distants (Gemini)** et des **modèles importés (ONNX)** dans un contexte Data Engineering / AI Engineering.

---

## 📌 Vue d'ensemble des labs

| Lab | Modèle utilisé | Type | Cas d'usage | Fonctions / briques clés |
|---|---|---|---|---|
| **GSP1247** | Gemini (texte & vision) + Text Embedding | Remote Model (Vertex AI / Agent Platform) | Analyse d'affiches de films, résumés automatisés et matching IMDb | Object Table, `ML.GENERATE_TEXT`, `JSON_QUERY`, `ML.GENERATE_EMBEDDING`, `VECTOR_SEARCH` |
| **GSP1248** | `resnet18.onnx` (PyTorch exporté) | Imported Model (Cloud Storage) | Classification d'images d'animaux sauvages | Object Table, `LOAD DATA`, `MODEL_TYPE='ONNX'`, Slot Reservation, `ML.PREDICT` |

---

## 🗂️ Structure du dépôt

```text
bigquery-ml-inference-labs/
├── README.md
├── .gitignore
├── gsp1247-bigquery-gemini-posters/
│   ├── docs/
│   │   └── architecture.md
│   ├── scripts/
│   │   └── 01_enable_apis_and_iam.sh
│   └── sql/
│       ├── 02_create_object_table.sql
│       ├── 03_create_remote_models.sql
│       ├── 04_extract_and_summarize.sql
│       ├── 05_generate_embeddings.sql
│       └── 06_vector_search_imdb.sql
└── gsp1248-bigquery-onnx-wildlife/
    ├── docs/
    │   └── architecture.md
    ├── scripts/
    │   └── 01_setup_connection_and_iam.sh
    └── sql/
        ├── 02_create_tables.sql
        ├── 03_import_onnx_model.sql
        └── 04_classify_wildlife.sql
