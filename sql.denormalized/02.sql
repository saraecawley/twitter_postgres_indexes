SELECT tag, count(*) AS count
FROM (
    SELECT DISTINCT data->>'id' AS id_tweets, '#' || (h->>'text') AS tag
    FROM tweets_jsonb,
         jsonb_array_elements(COALESCE(data->'extended_tweet'->'entities'->'hashtags', data->'entities'->'hashtags')) h
    WHERE data->'entities'->'hashtags' @> '[{"text": "coronavirus"}]'
       OR data->'extended_tweet'->'entities'->'hashtags' @> '[{"text": "coronavirus"}]'
) t
GROUP BY tag
ORDER BY count DESC, tag
LIMIT 1000;
