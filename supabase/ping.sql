-- Mali upit za keep-alive: pravi upit prema bazi koji Supabase broji kao aktivnost.
-- Ne vraća nikakve podatke, samo broj 1. Pokrenuti jednom u Supabase → SQL Editor.
create or replace function public.ping()
returns int
language sql
stable
as $$ select 1 $$;

grant execute on function public.ping() to anon;
