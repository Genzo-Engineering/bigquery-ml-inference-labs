SELECT
  query.uri AS poster_uri,
  query.title AS poster_title,
  query.year AS poster_year,
  base.title AS imdb_title,
  base.year AS imdb_year,
  base.movie_id AS imdb_movie_id,
  distance
FROM VECTOR_SEARCH(
  TABLE `gemini_demo.imdb_movies_embeddings`,
  'ml_generate_embedding_result',
  TABLE `gemini_demo.movie_posters_results_embeddings`,
  'ml_generate_embedding_result',
  top_k => 1,
  distance_type => 'COSINE'
);

SELECT
  data.query.uri AS poster_uri,
  data.query.title AS poster_title,
  data.query.year AS poster_year,
  data.base.title AS imdb_title,
  data.base.year AS imdb_year,
  data.base.movie_id AS imdb_movie_id,
  data.distance,
  imdb.average_rating,
  imdb.num_votes
FROM VECTOR_SEARCH(
  TABLE `gemini_demo.imdb_movies_embeddings`,
  'ml_generate_embedding_result',
  TABLE `gemini_demo.movie_posters_results_embeddings`,
  'ml_generate_embedding_result',
  top_k => 1,
  distance_type => 'COSINE'
) AS data
LEFT JOIN `bigquery-public-data.imdb.title_ratings` AS imdb
  ON data.base.movie_id = imdb.tconst
ORDER BY imdb.average_rating DESC;
