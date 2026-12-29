-- Run only after schema review and staging tests. The job is disabled by application configuration.
begin;
create extension if not exists pg_cron;
create extension if not exists pg_net;
-- Schedule owned by the database operator. Cron jobs themselves are not exposed to app users.
select cron.schedule('mevzuat360-oto05-tick','* * * * *','select public.oto_tick()');
commit;
-- DO NOT set enabled/deployment_ready true until tests and source limits are verified.
