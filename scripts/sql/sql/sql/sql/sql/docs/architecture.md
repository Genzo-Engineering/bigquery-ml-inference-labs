# GSP1247 — Notes d'architecture

- Connexion externe : `us.gemini_conn` (multi-région `US`), rôle IAM accordé au compte de service associé.
- Dataset : `gemini_demo` en `US` avec table externe `movie_posters` (`object_metadata = 'SIMPLE'`).
- Pipeline : extraction JSON (`ML.GENERATE_TEXT`) -> nettoyage (`JSON_QUERY`) -> embeddings (`ML.GENERATE_EMBEDDING`) -> `VECTOR_SEARCH` (`COSINE`) -> jointure `imdb.title_ratings`.
