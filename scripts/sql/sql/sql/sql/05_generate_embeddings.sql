CREATE OR REPLACE TABLE `gemini_demo.movie_posters_results_embeddings` AS (
  SELECT *
  FROM ML.GENERATE_EMBEDDING(
    MODEL `gemini_demo.text_embedding`,
    (
      SELECT
        CONCAT('The movie titled ', title, ' from the year ', year, '.') AS content,
        title,
        year,
        uri
      FROM `gemini_demo.movie_posters_results_formatted`
    ),
    STRUCT(TRUE AS flatten_json_output)
  )
  WHERE ml_generate_embedding_status = ''
);

CREATE OR REPLACE VIEW `gemini_demo.imdb_movies` AS (
  WITH reviews AS (
    SELECT
      reviews.movie_id AS movie_id,
      title.primary_title AS title,
      title.start_year AS year,
      reviews.review AS review
    FROM `bigquery-public-data.imdb.reviews` AS reviews
    LEFT JOIN `bigquery-public-data.imdb.title_basics` AS title
      ON reviews.movie_id = title.tconst
  )
  SELECT DISTINCT
    movie_id,
    title,
    year
  FROM reviews
  WHERE year < 1935
);

CREATE OR REPLACE TABLE `gemini_demo.imdb_movies_embeddings` AS (
  SELECT *
  FROM ML.GENERATE_EMBEDDING(
    MODEL `gemini_demo.text_embedding`,
    (
      SELECT
        CONCAT('The movie titled ', title, ' from the year ', year, '.') AS content,
        title,
        year,
        movie_id
      FROM `gemini_demo.imdb_movies`
    ),
    STRUCT(TRUE AS flatten_json_output)
  )
  WHERE ml_generate_embedding_status = ''
);

-- Vérification des dimensions vectorielles avant VECTOR_SEARCH
SELECT ARRAY_LENGTH(ml_generate_embedding_result) AS poster_embedding_dim
FROM `gemini_demo.movie_posters_results_embeddings`
LIMIT 1;

SELECT ARRAY_LENGTH(ml_generate_embedding_result) AS imdb_embedding_dim
FROM `gemini_demo.imdb_movies_embeddings`
LIMIT 1;
