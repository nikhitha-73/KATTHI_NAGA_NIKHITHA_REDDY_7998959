mysql> show databases;
+--------------------+
| Database           |
+--------------------+
| eventmanagement    |
| information_schema |
| mysql              |
| performance_schema |
| sys                |
| user_cache_db      |
| userdb             |
+--------------------+
7 rows in set (0.09 sec)

mysql> use eventmanagement
Database changed
mysql> show tables;
+---------------------------+
| Tables_in_eventmanagement |
+---------------------------+
| events                    |
| feedback                  |
| registrations             |
| resources                 |
| sessions                  |
| users                     |
+---------------------------+
6 rows in set (0.01 sec)

mysql> select * from users;
+---------+-----------+------------------+-------------+-------------------+
| user_id | full_name | email            | city        | registration_date |
+---------+-----------+------------------+-------------+-------------------+
|       1 | Raghavi   | abc@email.com    | New York    | 2024-12-01        |
|       2 | Bob       | bob@email.com    | Los Angeles | 2024-12-05        |
|       3 | Charu     | charu@email.com  | Chicago     | 2024-12-10        |
|       4 | King      | king@email.com   | New York    | 2025-01-15        |
|       5 | Ethan     | ethan@email.com  | Los Angeles | 2025-02-01        |
|       6 | Test User | test@example.com | Hyderabad   | 2026-05-30        |
+---------+-----------+------------------+-------------+-------------------+
6 rows in set (0.01 sec)

mysql> select * from events;
+----------+-------------------------------+---------------------------------------------+-------------+---------------------+---------------------+-----------+--------------+
| event_id | title                         | description                                 | city        | start_date          | end_date            | status    | organizer_id |
+----------+-------------------------------+---------------------------------------------+-------------+---------------------+---------------------+-----------+--------------+
|        1 | Tech Innovators Meetup        | A meetup for tech enthusiasts.              | New York    | 2025-06-10 10:00:00 | 2025-06-10 16:00:00 | upcoming  |            1 |
|        2 | AI & ML Conference            | Conference on AI and ML advancements.       | Chicago     | 2025-05-15 09:00:00 | 2025-05-15 17:00:00 | completed |            3 |
|        3 | Frontend Development Bootcamp | Hands-on training on frontend technologies. | Los Angeles | 2025-07-01 10:00:00 | 2025-07-03 16:00:00 | upcoming  |            2 |
|        4 | Test Event                    | NULL                                        | Hyderabad   | 2026-05-30 11:56:41 | 2026-05-30 11:56:41 | upcoming  |            1 |
+----------+-------------------------------+---------------------------------------------+-------------+---------------------+---------------------+-----------+--------------+
4 rows in set (0.09 sec)

mysql> select * from feedback;
+-------------+---------+----------+--------+----------------------+---------------+
| feedback_id | user_id | event_id | rating | comments             | feedback_date |
+-------------+---------+----------+--------+----------------------+---------------+
|          21 |       1 |        1 |      5 | Excellent            | 2026-05-01    |
|          22 |       2 |        1 |      4 | Very good            | 2026-05-01    |
|          23 |       3 |        1 |      5 | Amazing              | 2026-05-02    |
|          24 |       4 |        1 |      4 | Nice                 | 2026-05-02    |
|          25 |       5 |        1 |      5 | Great                | 2026-05-03    |
|          26 |       1 |        1 |      4 | Good                 | 2026-05-04    |
|          27 |       2 |        1 |      5 | Superb               | 2026-05-04    |
|          28 |       3 |        1 |      4 | Nice event           | 2026-05-05    |
|          29 |       4 |        1 |      5 | Loved it             | 2026-05-05    |
|          30 |       5 |        1 |      4 | Very nice            | 2026-05-06    |
|          31 |       1 |        2 |      3 | Average              | 2026-05-01    |
|          32 |       2 |        2 |      4 | Good                 | 2026-05-01    |
|          33 |       3 |        2 |      3 | Okay                 | 2026-05-02    |
|          34 |       4 |        2 |      4 | Nice                 | 2026-05-02    |
|          35 |       5 |        2 |      3 | Fine                 | 2026-05-03    |
|          36 |       1 |        2 |      4 | Better than expected | 2026-05-04    |
|          37 |       2 |        2 |      3 | Average              | 2026-05-04    |
|          38 |       3 |        2 |      4 | Good event           | 2026-05-05    |
|          39 |       4 |        2 |      3 | Okay experience      | 2026-05-05    |
|          40 |       5 |        2 |      4 | Nice arrangement     | 2026-05-06    |
|          51 |       1 |        1 |      2 | Not good             | 2026-05-10    |
|          52 |       2 |        2 |      1 | Very bad experience  | 2026-05-10    |
+-------------+---------+----------+--------+----------------------+---------------+
22 rows in set (0.01 sec)

mysql> select * from registrations;
+-----------------+---------+----------+-------------------+
| registration_id | user_id | event_id | registration_date |
+-----------------+---------+----------+-------------------+
|               1 |       1 |        1 | 2025-05-01        |
|               2 |       2 |        1 | 2025-05-02        |
|               3 |       3 |        2 | 2025-04-30        |
|               4 |       4 |        2 | 2025-04-28        |
|               5 |       5 |        3 | 2025-06-15        |
|               7 |       1 |        3 | 2026-05-30        |
|               8 |       1 |        4 | 2026-05-30        |
+-----------------+---------+----------+-------------------+
7 rows in set (0.02 sec)

mysql> select * from resources;
+-------------+----------+---------------+-----------------------------------------------------+---------------------+
| resource_id | event_id | resource_type | resource_url                                        | uploaded_at         |
+-------------+----------+---------------+-----------------------------------------------------+---------------------+
|           1 |        1 | pdf           | https://portal.com/resources/tech_meetup_agenda.pdf | 2025-05-01 10:00:00 |
|           2 |        2 | image         | https://portal.com/resources/ai_poster.jpg          | 2025-04-20 09:00:00 |
|           3 |        3 | link          | https://portal.com/resources/html5_docs             | 2025-06-25 15:00:00 |
+-------------+----------+---------------+-----------------------------------------------------+---------------------+
3 rows in set (0.01 sec)

mysql> select * from sessions;
+------------+----------+-------------------+---------------+---------------------+---------------------+
| session_id | event_id | title             | speaker_name  | start_time          | end_time            |
+------------+----------+-------------------+---------------+---------------------+---------------------+
|          1 |        1 | Opening Keynote   | Dr. Tech      | 2025-06-10 10:00:00 | 2025-06-10 11:00:00 |
|          2 |        1 | Future of Web Dev | Alice Johnson | 2025-06-10 11:15:00 | 2025-06-10 12:30:00 |
|          3 |        2 | AI in Healthcare  | Charlie Lee   | 2025-05-15 09:30:00 | 2025-05-15 11:00:00 |
|          4 |        3 | Intro to HTML5    | Bob Smith     | 2025-07-01 10:00:00 | 2025-07-01 12:00:00 |
+------------+----------+-------------------+---------------+---------------------+---------------------+
4 rows in set (0.00 sec)

mysql> SELECT *
    -> FROM Users u
    -> JOIN Registrations r
    -> ON u.user_id = r.user_id
    -> JOIN Events e
    -> ON r.event_id = e.event_id
    -> WHERE e.status = 'upcoming'
    -> AND u.city = e.city
    -> ORDER BY e.start_date;
+---------+-----------+-----------------+-------------+-------------------+-----------------+---------+----------+-------------------+----------+-------------------------------+---------------------------------------------+-------------+---------------------+---------------------+----------+--------------+
| user_id | full_name | email           | city        | registration_date | registration_id | user_id | event_id | registration_date | event_id | title                         | description                                 | city        | start_date          | end_date            | status   | organizer_id |
+---------+-----------+-----------------+-------------+-------------------+-----------------+---------+----------+-------------------+----------+-------------------------------+---------------------------------------------+-------------+---------------------+---------------------+----------+--------------+
|       1 | Raghavi   | abc@email.com   | New York    | 2024-12-01        |               1 |       1 |        1 | 2025-05-01        |        1 | Tech Innovators Meetup        | A meetup for tech enthusiasts.              | New York    | 2025-06-10 10:00:00 | 2025-06-10 16:00:00 | upcoming |            1 |
|       5 | Ethan     | ethan@email.com | Los Angeles | 2025-02-01        |               5 |       5 |        3 | 2025-06-15        |        3 | Frontend Development Bootcamp | Hands-on training on frontend technologies. | Los Angeles | 2025-07-01 10:00:00 | 2025-07-03 16:00:00 | upcoming |            2 |
+---------+-----------+-----------------+-------------+-------------------+-----------------+---------+----------+-------------------+----------+-------------------------------+---------------------------------------------+-------------+---------------------+---------------------+----------+--------------+
2 rows in set (0.01 sec)

mysql> SELECT
    ->     u.full_name,
    ->     e.title,
    ->     e.city,
    ->     e.start_date
    -> FROM Users u
    -> JOIN Registrations r
    ->     ON u.user_id = r.user_id
    -> JOIN Events e
    ->     ON r.event_id = e.event_id
    -> WHERE e.status = 'upcoming'
    ->   AND u.city = e.city
    -> ORDER BY e.start_date;
+-----------+-------------------------------+-------------+---------------------+
| full_name | title                         | city        | start_date          |
+-----------+-------------------------------+-------------+---------------------+
| Raghavi   | Tech Innovators Meetup        | New York    | 2025-06-10 10:00:00 |
| Ethan     | Frontend Development Bootcamp | Los Angeles | 2025-07-01 10:00:00 |
+-----------+-------------------------------+-------------+---------------------+
2 rows in set (0.00 sec)

mysql> SELECT
    ->     e.event_id,
    ->     e.title,
    ->     AVG(f.rating) AS avg_rating,
    ->     COUNT(*) AS feedback_count
    -> FROM Events e
    -> JOIN Feedback f
    -> ON e.event_id = f.event_id
    -> GROUP BY e.event_id, e.title
    -> HAVING COUNT(*) >= 10
    -> ORDER BY avg_rating DESC;
+----------+------------------------+------------+----------------+
| event_id | title                  | avg_rating | feedback_count |
+----------+------------------------+------------+----------------+
|        1 | Tech Innovators Meetup |     4.2727 |             11 |
|        2 | AI & ML Conference     |     3.2727 |             11 |
+----------+------------------------+------------+----------------+
2 rows in set (0.00 sec)

mysql> SELECT u.user_id, u.full_name
    -> FROM Users u
    -> WHERE NOT EXISTS (
    -> SELECT 1
    -> FROM Registrations r
    -> WHERE r.user_id = u.user_id
    -> AND r.registration_date >= CURDATE() - INTERVAL 90 DAY
    -> );
+---------+-----------+
| user_id | full_name |
+---------+-----------+
|       2 | Bob       |
|       3 | Charu     |
|       4 | King      |
|       5 | Ethan     |
|       6 | Test User |
+---------+-----------+
5 rows in set (0.00 sec)

mysql> SELECT
    -> event_id,
    -> COUNT(*) AS session_count
    -> FROM Sessions
    -> WHERE TIME(start_time) BETWEEN '10:00:00' AND '12:00:00'
    -> GROUP BY event_id;
+----------+---------------+
| event_id | session_count |
+----------+---------------+
|        1 |             2 |
|        3 |             1 |
+----------+---------------+
2 rows in set (0.00 sec)

mysql> SELECT
    -> u.city,
    -> COUNT(DISTINCT u.user_id) AS active_users
    -> FROM Users u
    -> JOIN Registrations r
    -> ON u.user_id = r.user_id
    -> GROUP BY u.city
    -> ORDER BY active_users DESC
    -> LIMIT 5;
+-------------+--------------+
| city        | active_users |
+-------------+--------------+
| Los Angeles |            2 |
| New York    |            2 |
| Chicago     |            1 |
+-------------+--------------+
3 rows in set (0.00 sec)

mysql> SELECT
    -> e.event_id,
    -> e.title,
    -> COUNT(r.resource_id) AS total_resources
    -> FROM Events e
    -> LEFT JOIN Resources r
    -> ON e.event_id = r.event_id
    -> GROUP BY e.event_id, e.title;
+----------+-------------------------------+-----------------+
| event_id | title                         | total_resources |
+----------+-------------------------------+-----------------+
|        1 | Tech Innovators Meetup        |               1 |
|        2 | AI & ML Conference            |               1 |
|        3 | Frontend Development Bootcamp |               1 |
|        4 | Test Event                    |               0 |
+----------+-------------------------------+-----------------+
4 rows in set (0.00 sec)

mysql> SELECT
    ->     u.user_id,
    ->     u.full_name,
    ->     e.title AS event_name,
    ->     f.rating,
    ->     f.comments
    -> FROM Feedback f
    -> JOIN Users u
    ->     ON f.user_id = u.user_id
    -> JOIN Events e
    ->     ON f.event_id = e.event_id
    -> WHERE f.rating < 3;
+---------+-----------+------------------------+--------+---------------------+
| user_id | full_name | event_name             | rating | comments            |
+---------+-----------+------------------------+--------+---------------------+
|       1 | Raghavi   | Tech Innovators Meetup |      2 | Not good            |
|       2 | Bob       | AI & ML Conference     |      1 | Very bad experience |
+---------+-----------+------------------------+--------+---------------------+
2 rows in set (0.00 sec)

mysql> SELECT
    ->     e.event_id,
    ->     e.title,
    ->     COUNT(s.session_id) AS session_count
    -> FROM Events e
    -> LEFT JOIN Sessions s
    ->     ON e.event_id = s.event_id
    -> WHERE e.status = 'upcoming'
    -> GROUP BY e.event_id, e.title;
+----------+-------------------------------+---------------+
| event_id | title                         | session_count |
+----------+-------------------------------+---------------+
|        1 | Tech Innovators Meetup        |             2 |
|        3 | Frontend Development Bootcamp |             1 |
|        4 | Test Event                    |             0 |
+----------+-------------------------------+---------------+
3 rows in set (0.00 sec)

mysql> SELECT
    ->     u.user_id AS organizer_id,
    ->     u.full_name,
    ->     COUNT(e.event_id) AS total_events
    -> FROM users u
    -> JOIN events e
    ->     ON u.user_id = e.organizer_id
    -> GROUP BY u.user_id, u.full_name;
+--------------+-----------+--------------+
| organizer_id | full_name | total_events |
+--------------+-----------+--------------+
|            1 | Raghavi   |            2 |
|            2 | Bob       |            1 |
|            3 | Charu     |            1 |
+--------------+-----------+--------------+
3 rows in set (0.00 sec)

mysql> SELECT DISTINCT e.event_id, e.title
    -> FROM events e
    -> WHERE EXISTS (
    ->     SELECT 1
    ->     FROM registrations r
    ->     WHERE r.event_id = e.event_id
    -> )
    -> AND NOT EXISTS (
    ->     SELECT 1
    ->     FROM feedback f
    ->     WHERE f.event_id = e.event_id
    -> );
+----------+-------------------------------+
| event_id | title                         |
+----------+-------------------------------+
|        3 | Frontend Development Bootcamp |
|        4 | Test Event                    |
+----------+-------------------------------+
2 rows in set (0.00 sec)

mysql> SELECT
    -> DATE(r.registration_date) AS reg_date,
    -> COUNT(DISTINCT r.user_id) AS new_users
    -> FROM registrations r
    -> WHERE r.registration_date >= CURDATE() - INTERVAL 7 DAY
    -> GROUP BY DATE(r.registration_date)
    -> ORDER BY reg_date;
+------------+-----------+
| reg_date   | new_users |
+------------+-----------+
| 2026-05-30 |         1 |
+------------+-----------+
1 row in set (0.00 sec)

mysql> SELECT
    -> e.event_id,
    -> e.title,
    -> COUNT(s.session_id) AS session_count
    -> FROM events e
    -> JOIN sessions s
    -> ON e.event_id = s.event_id
    -> GROUP BY e.event_id, e.title
    -> HAVING COUNT(s.session_id) = (
    ->     SELECT MAX(session_count)
    ->     FROM (
    ->         SELECT COUNT(*) AS session_count
    ->         FROM sessions
    ->         GROUP BY event_id
    ->     ) AS sub
    -> );
+----------+------------------------+---------------+
| event_id | title                  | session_count |
+----------+------------------------+---------------+
|        1 | Tech Innovators Meetup |             2 |
+----------+------------------------+---------------+
1 row in set (0.01 sec)

mysql> SELECT
    ->     e.city,
    ->     AVG(f.rating) AS avg_rating
    -> FROM events e
    -> JOIN feedback f
    ->     ON e.event_id = f.event_id
    -> GROUP BY e.city;
+----------+------------+
| city     | avg_rating |
+----------+------------+
| New York |     4.2727 |
| Chicago  |     3.2727 |
+----------+------------+
2 rows in set (0.00 sec)

mysql> SELECT
    ->     e.event_id,
    ->     e.title,
    ->     COUNT(r.user_id) AS total_registrations
    -> FROM events e
    -> JOIN registrations r
    ->     ON e.event_id = r.event_id
    -> GROUP BY e.event_id, e.title
    -> ORDER BY total_registrations DESC
    -> LIMIT 3;
+----------+-------------------------------+---------------------+
| event_id | title                         | total_registrations |
+----------+-------------------------------+---------------------+
|        1 | Tech Innovators Meetup        |                   2 |
|        2 | AI & ML Conference            |                   2 |
|        3 | Frontend Development Bootcamp |                   2 |
+----------+-------------------------------+---------------------+
3 rows in set (0.00 sec)

mysql> SELECT u.user_id, u.full_name
    -> FROM users u
    -> WHERE u.registration_date >= CURDATE() - INTERVAL 30 DAY
    -> AND NOT EXISTS (
    -> SELECT 1
    -> FROM registrations r
    -> WHERE r.user_id = u.user_id
    -> );
+---------+-----------+
| user_id | full_name |
+---------+-----------+
|       6 | Test User |
+---------+-----------+
1 row in set (0.00 sec)

mysql> SELECT
    -> event_id,
    -> COUNT(session_id) AS total_sessions
    -> FROM sessions
    -> GROUP BY event_id
    -> HAVING COUNT(session_id) > 1;
+----------+----------------+
| event_id | total_sessions |
+----------+----------------+
|        1 |              2 |
+----------+----------------+
1 row in set (0.00 sec)

mysql> SELECT
    -> e.event_id,
    -> e.title,
    -> COUNT(s.session_id) AS total_sessions
    -> FROM events e
    -> JOIN sessions s
    -> ON e.event_id = s.event_id
    -> GROUP BY e.event_id, e.title
    -> HAVING COUNT(s.session_id) > 1;
+----------+------------------------+----------------+
| event_id | title                  | total_sessions |
+----------+------------------------+----------------+
|        1 | Tech Innovators Meetup |              2 |
+----------+------------------------+----------------+
1 row in set (0.00 sec)

mysql> SELECT e.event_id, e.title
    -> FROM events e
    -> LEFT JOIN resources r
    -> ON e.event_id = r.event_id
    -> WHERE r.event_id IS NULL;
+----------+------------+
| event_id | title      |
+----------+------------+
|        4 | Test Event |
+----------+------------+
1 row in set (0.00 sec)

mysql> SELECT
    ->     e.event_id,
    ->     e.title,
    ->     COUNT(DISTINCT r.user_id) AS total_registrations,
    ->     AVG(f.rating) AS avg_rating
    -> FROM events e
    -> LEFT JOIN registrations r
    ->     ON e.event_id = r.event_id
    -> LEFT JOIN feedback f
    ->     ON e.event_id = f.event_id
    -> WHERE e.status = 'completed'
    -> GROUP BY e.event_id, e.title;
+----------+--------------------+---------------------+------------+
| event_id | title              | total_registrations | avg_rating |
+----------+--------------------+---------------------+------------+
|        2 | AI & ML Conference |                   2 |     3.2727 |
+----------+--------------------+---------------------+------------+
1 row in set (0.01 sec)

mysql> SELECT
    ->     u.user_id,
    ->     u.full_name,
    ->     COUNT(DISTINCT r.event_id) AS events_attended,
    ->     COUNT(f.feedback_id) AS feedback_given
    -> FROM users u
    -> LEFT JOIN registrations r
    -> ON u.user_id = r.user_id
    -> LEFT JOIN feedback f
    -> ON u.user_id = f.user_id
    -> GROUP BY u.user_id, u.full_name;
+---------+-----------+-----------------+----------------+
| user_id | full_name | events_attended | feedback_given |
+---------+-----------+-----------------+----------------+
|       1 | Raghavi   |               3 |             15 |
|       2 | Bob       |               1 |              5 |
|       3 | Charu     |               1 |              4 |
|       4 | King      |               1 |              4 |
|       5 | Ethan     |               1 |              4 |
|       6 | Test User |               0 |              0 |
+---------+-----------+-----------------+----------------+
6 rows in set (0.00 sec)

mysql> SELECT
    -> u.user_id,
    -> u.full_name,
    -> COUNT(f.feedback_id) AS total_feedback
    -> FROM users u
    -> JOIN feedback f
    -> ON u.user_id = f.user_id
    -> GROUP BY u.user_id, u.full_name
    -> ORDER BY total_feedback DESC
    -> LIMIT 5;
+---------+-----------+----------------+
| user_id | full_name | total_feedback |
+---------+-----------+----------------+
|       1 | Raghavi   |              5 |
|       2 | Bob       |              5 |
|       3 | Charu     |              4 |
|       4 | King      |              4 |
|       5 | Ethan     |              4 |
+---------+-----------+----------------+
5 rows in set (0.00 sec)

mysql> SELECT
    ->     user_id,
    ->     event_id,
    ->     COUNT(*) AS total_registrations
    -> FROM registrations
    -> GROUP BY user_id, event_id
    -> HAVING COUNT(*) > 1;
Empty set (0.00 sec)

mysql> SELECT
    -> DATE_FORMAT(registration_date, '%Y-%m') AS month,
    -> COUNT(*) AS total_registrations
    -> FROM registrations
    -> WHERE registration_date >= CURDATE() - INTERVAL 12 MONTH
    -> GROUP BY DATE_FORMAT(registration_date, '%Y-%m')
    -> ORDER BY month;
+---------+---------------------+
| month   | total_registrations |
+---------+---------------------+
| 2025-06 |                   1 |
| 2026-05 |                   2 |
+---------+---------------------+
2 rows in set (0.00 sec)

mysql> SELECT
    -> event_id,
    -> AVG(TIMESTAMPDIFF(MINUTE, start_time, end_time)) AS avg_duration_minutes
    -> FROM sessions
    -> GROUP BY event_id;
+----------+----------------------+
| event_id | avg_duration_minutes |
+----------+----------------------+
|        1 |              67.5000 |
|        2 |              90.0000 |
|        3 |             120.0000 |
+----------+----------------------+
3 rows in set (0.00 sec)

mysql> SELECT e.event_id, e.title
    -> FROM events e
    -> LEFT JOIN sessions s
    -> ON e.event_id = s.event_id
    -> WHERE s.session_id IS NULL;
+----------+------------+
| event_id | title      |
+----------+------------+
|        4 | Test Event |
+----------+------------+
1 row in set (0.00 sec)






























