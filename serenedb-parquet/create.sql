CREATE VIEW hits AS
SELECT *
    REPLACE (make_date(EventDate) AS EventDate)
FROM read_parquet(:'pq', binary_as_string=True);

CREATE MACRO toDateTime(t) AS make_timestamp_ms(t * 1000);
