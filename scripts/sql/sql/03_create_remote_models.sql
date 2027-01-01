-- Remplacer <GEMINI_TEXT_MODEL_ID>, <GEMINI_VISION_MODEL_ID> et <EMBEDDING_MODEL_ID>
-- par les endpoints actifs configurés dans votre environnement.
CREATE OR REPLACE MODEL `gemini_demo.gemini_lite`
REMOTE WITH CONNECTION `us.gemini_conn`
OPTIONS (endpoint = '<GEMINI_TEXT_MODEL_ID>');

CREATE OR REPLACE MODEL `gemini_demo.gemini_lite_vision`
REMOTE WITH CONNECTION `us.gemini_conn`
OPTIONS (endpoint = '<GEMINI_VISION_MODEL_ID>');

CREATE OR REPLACE MODEL `gemini_demo.text_embedding`
REMOTE WITH CONNECTION `us.gemini_conn`
OPTIONS (endpoint = '<EMBEDDING_MODEL_ID>');
