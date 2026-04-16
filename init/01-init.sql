-- Enable pgcrypto for random bytes
CREATE EXTENSION IF NOT EXISTS "pgcrypto";

-- UUID v7-like function (time-ordered)
CREATE OR REPLACE FUNCTION uuid_v7()
RETURNS uuid AS $$
SELECT (
    lpad(to_hex((extract(epoch FROM clock_timestamp()) * 1000)::bigint), 12, '0') ||
    encode(gen_random_bytes(10), 'hex')
)::uuid;
$$ LANGUAGE sql;

-- Example table using UUID v7
CREATE TABLE IF NOT EXISTS users (
    id UUID PRIMARY KEY DEFAULT uuid_v7(),
    name TEXT
);