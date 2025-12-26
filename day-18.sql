-- SQL Advent Calendar - Day 18
-- Title: 12 Days of Data - Progress Tracking
-- Difficulty: hard
--
-- Question:
-- Over the 12 days of her data challenge, Data Dawn tracked her daily quiz scores across different subjects. Can you find each subject's first and last recorded score to see how much she improved?
--
-- Over the 12 days of her data challenge, Data Dawn tracked her daily quiz scores across different subjects. Can you find each subject's first and last recorded score to see how much she improved?
--

-- Table Schema:
-- Table: daily_quiz_scores
--   subject: VARCHAR
--   quiz_date: DATE
--   score: INTEGER
--

-- My Solution:

WITH extreme as (
  SELECT *,
    MIN(quiz_date) OVER (PARTITION BY subject) as min_date,
    MAX(quiz_date) OVER (PARTITION BY subject) as max_date
  FROM daily_quiz_scores
)
SELECT *
FROM extreme
WHERE quiz_date = min_date 
  OR quiz_date = max_date
