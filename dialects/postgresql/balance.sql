CREATE FUNCTION lab_balance(b integer, p integer) RETURNS integer LANGUAGE SQL AS $$ SELECT b-p $$;
SELECT lab_balance(4000,3300);
