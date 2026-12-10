SELECT tag, count(*) AS count
FROM (
    SELECT data->>'id' AS id_tweets, '#' || (h->>'text') AS tag
    FROM tweets_jsonb,
         jsonb_array_elements(COALESCE(data->'extended_tweet'->'entities'->'hashtags', data->'entities'->'hashtags')) h
    WHERE to_tsvector('english', COALESCE(data->'extended_tweet'->>'full_text', data->>'text')) @@ to_tsquery('english', 'coronavirus')
      AND data->>'lang' = 'en'
    UNION
    SELECT data->>'id', '$' || (s->>'text')
    FROM tweets_jsonb,
         jsonb_array_elements(COALESCE(data->'extended_tweet'->'entities'->'symbols', data->'entities'->'symbols')) s
    WHERE to_tsvector('english', COALESCE(data->'extended_tweet'->>'full_text', data->>'text')) @@ to_tsquery('english', 'coronavirus')
      AND data->>'lang' = 'en'
) t
GROUP BY tag
ORDER BY count DESC, tag
LIMIT 1000;
