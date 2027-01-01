CREATE OR REPLACE TABLE `gemini_demo.movie_posters_results` AS (
  SELECT
    uri,
    ml_generate_text_llm_result
  FROM ML.GENERATE_TEXT(
    MODEL `gemini_demo.gemini_lite_vision`,
    TABLE `gemini_demo.movie_posters`,
    STRUCT(
      0.2 AS temperature,
      'For the movie represented by this poster, what is the movie title and year of release? Answer in JSON format with two keys: title, year. title should be string, year should be integer.' AS PROMPT,
      TRUE AS FLATTEN_JSON_OUTPUT
    )
  )
);

CREATE OR REPLACE TABLE `gemini_demo.movie_posters_results_formatted` AS (
  SELECT
    uri,
    JSON_QUERY(TRIM(results.ml_generate_text_llm_result, '```json '), '$.title') AS title,
    JSON_QUERY(TRIM(results.ml_generate_text_llm_result, '```json '), '$.year') AS year
  FROM `gemini_demo.movie_posters_results` AS results
);

SELECT
  uri,
  title,
  year,
  prompt,
  ml_generate_text_llm_result
FROM ML.GENERATE_TEXT(
  MODEL `gemini_demo.gemini_lite`,
  (
    SELECT
      CONCAT('Provide a short summary of movie titled ', title, ' from the year ', year, '.') AS prompt,
      uri,
      title,
      year
    FROM `gemini_demo.movie_posters_results_formatted`
    LIMIT 10
  ),
  STRUCT(0.2 AS temperature, TRUE AS FLATTEN_JSON_OUTPUT)
);
