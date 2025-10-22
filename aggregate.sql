CREATE TABLE hacker_news (
    id INT,
    title TEXT,
    author TEXT,
    score INT,
    url TEXT,
    submission_date DATE
);

INSERT INTO hacker_news (id, title, author, score, url, submission_date) VALUES
(1, 'Why learning SQL is a powerful career move', 'sql_master', 250, 'http://example.com/sql', '2025-10-20'),
(2, 'The future of AI and machine learning', 'tech_guru', 420, 'http://example.com/ai', '2025-10-19'),
(3, 'Building a web app with Python and Flask', 'dev_journey', 150, 'http://example.com/python', '2025-10-21'),
(4, 'A deep dive into data visualization', 'data_nerd', 80, 'http://example.com/dataviz', '2025-10-21'),
(5, 'How to optimize your database queries', 'db_admin', 310, 'http://example.com/optimize', '2025-10-20'),
(6, 'Understanding blockchain technology', 'crypto_enthusiast', 120, 'http://example.com/blockchain', '2025-10-18'),
(7, 'The rise of low-code development platforms', 'low_code_pro', 65, 'http://example.com/lowcode', '2025-10-20'),
(8, 'Tips for a successful remote work setup', 'remote_life', 190, 'http://example.com/remote', '2025-10-19'),
(9, 'Exploring the world of ethical hacking', 'whitehat', 280, 'http://example.com/security', '2025-10-21'),
(10, 'Introduction to cloud computing services', 'cloud_expert', 200, 'http://example.com/cloud', '2025-10-18'),
(11, 'Advanced SQL joins and their applications', 'sql_master', 75, 'http://example.com/joins', '2025-10-21');

SELECT
    title,
    author,
    score
FROM
    hacker_news
ORDER BY
    score DESC
LIMIT 5;

SELECT
    author,
    COUNT(id) AS story_count
FROM
    hacker_news
GROUP BY
    author
ORDER BY
    story_count DESC;

SELECT
    title,
    score
FROM
    hacker_news
WHERE
    score > 200
ORDER BY
    score DESC;

SELECT
    submission_date,
    COUNT(id) AS stories_per_day
FROM
    hacker_news
GROUP BY
    submission_date
ORDER BY
    submission_date;
