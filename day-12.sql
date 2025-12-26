-- SQL Advent Calendar - Day 12
-- Title: North Pole Network Most Active Users
-- Difficulty: hard
--
-- Question:
-- The North Pole Network wants to see who's the most active in the holiday chat each day. Write a query to count how many messages each user sent, then find the most active user(s) each day. If multiple users tie for first place, return all of them.
--
-- The North Pole Network wants to see who's the most active in the holiday chat each day. Write a query to count how many messages each user sent, then find the most active user(s) each day. If multiple users tie for first place, return all of them.
--

-- Table Schema:
-- Table: npn_users
--   user_id: INT
--   user_name: VARCHAR
--
-- Table: npn_messages
--   message_id: INT
--   sender_id: INT
--   sent_at: TIMESTAMP
--

-- My Solution:

WITH count_msg AS (
  SELECT count(*) as msg_cnt, 
    sender_id, 
    DATE(sent_at) as date_
  FROM npn_messages
  GROUP BY date_, sender_id
),
ranked AS (
  SELECT RANK() OVER(PARTITION BY date_ ORDER BY msg_cnt DESC) as rank_msg, user_name, date_, msg_cnt
  FROM count_msg c
  LEFT JOIN npn_users n
  ON c.sender_id = n.user_id
)

SELECT user_name, msg_cnt, date_
FROM ranked
WHERE rank_msg = 1
