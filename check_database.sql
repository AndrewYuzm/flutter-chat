-- Check if everything is set up correctly

-- Check tables
select table_name, table_schema
from information_schema.tables
where table_schema = 'public'
and table_name in ('profiles', 'messages')
order by table_name;

-- Check triggers
select trigger_name, event_manipulation, event_object_table
from information_schema.triggers
where trigger_name = 'on_auth_user_created';

-- Check policies
select tablename, policyname, permissive, cmd, roles
from pg_policies
where tablename in ('profiles', 'messages')
order by tablename, policyname;

-- Check realtime publication
select tablename
from pg_publication_tables
where pubname = 'supabase_realtime'
and tablename = 'messages';

-- Check RLS status
select tablename, rowsecurity
from pg_tables
where schemaname = 'public'
and tablename in ('profiles', 'messages');