
WITH account_context AS (
    SELECT
        a.id AS account_id,
        s.date AS account_date,
        sp.country,
        a.send_interval,
        a.is_verified,
        a.is_unsubscribed
    FROM `DA.account` AS a
    JOIN `DA.account_session` AS acs
        ON a.id = acs.account_id
    JOIN `DA.session` AS s
        ON acs.ga_session_id = s.ga_session_id
    JOIN `DA.session_params` AS sp
        ON s.ga_session_id = sp.ga_session_id
),

sent_messages AS (
    SELECT DISTINCT
        id_message,
        id_account,
        sent_date
    FROM `DA.email_sent`
),

opened_messages AS (
    SELECT DISTINCT id_message
    FROM `DA.email_open`
    WHERE id_message IS NOT NULL
),

visited_messages AS (
    SELECT DISTINCT id_message
    FROM `DA.email_visit`
    WHERE id_message IS NOT NULL
),

accounts AS (
    SELECT
        account_date AS date,
        country,
        send_interval,
        is_verified,
        is_unsubscribed,
        COUNT(DISTINCT account_id) AS account_cnt,
        0 AS sent_msg,
        0 AS open_msg,
        0 AS visit_msg
    FROM account_context
    GROUP BY 1, 2, 3, 4, 5
),

emails AS (
    SELECT
        DATE_ADD(
            a.account_date,
            INTERVAL es.sent_date DAY
        ) AS date,
        a.country,
        a.send_interval,
        a.is_verified,
        a.is_unsubscribed,
        0 AS account_cnt,
        COUNT(DISTINCT es.id_message) AS sent_msg,
        COUNT(DISTINCT eo.id_message) AS open_msg,
        COUNT(DISTINCT ev.id_message) AS visit_msg
    FROM sent_messages AS es
    JOIN account_context AS a
        ON es.id_account = a.account_id
    LEFT JOIN opened_messages AS eo
        ON es.id_message = eo.id_message
    LEFT JOIN visited_messages AS ev
        ON es.id_message = ev.id_message
    GROUP BY 1, 2, 3, 4, 5
),

combined_data AS (
    SELECT * FROM accounts

    UNION ALL

    SELECT * FROM emails
),

final_data AS (
    SELECT
        date,
        country,
        send_interval,
        is_verified,
        is_unsubscribed,
        SUM(account_cnt) AS account_cnt,
        SUM(sent_msg) AS sent_msg,
        SUM(open_msg) AS open_msg,
        SUM(visit_msg) AS visit_msg,
        SUM(SUM(account_cnt)) OVER (
            PARTITION BY country
        ) AS total_country_account_cnt,
        SUM(SUM(sent_msg)) OVER (
            PARTITION BY country
        ) AS total_country_sent_cnt
    FROM combined_data
    GROUP BY 1, 2, 3, 4, 5
),

ranked_data AS (
    SELECT
        *,
        DENSE_RANK() OVER (
            ORDER BY total_country_account_cnt DESC
        ) AS country_account_rank,
        DENSE_RANK() OVER (
            ORDER BY total_country_sent_cnt DESC
        ) AS country_sent
    FROM final_data
)

SELECT *
FROM ranked_data
WHERE country_account_rank <= 10
    OR country_sent <= 10;
