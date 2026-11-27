-- Einmal in einem neuen Supabase-Projekt ausführen.
create table public.family_members (user_id uuid primary key references auth.users(id) on delete cascade);
create table public.family_book (id integer primary key check(id=1), version bigint not null default 0, recipes jsonb not null default '[]');
insert into public.family_book(id) values(1);
create table public.family_profiles (user_id uuid primary key references auth.users(id) on delete cascade, profile jsonb not null default '{}');
alter table public.family_members enable row level security;
alter table public.family_book enable row level security;
alter table public.family_profiles enable row level security;
revoke all on public.family_members,public.family_book,public.family_profiles from anon,authenticated;
create function public.cookbook_read() returns jsonb language plpgsql security definer set search_path='' as $$
declare result jsonb; begin
 if not exists(select 1 from public.family_members where user_id=auth.uid()) then raise exception 'Kein Familienzugang'; end if;
 select jsonb_build_object('version',b.version,'recipes',b.recipes,'profile',coalesce(p.profile,'{}'::jsonb)) into result from public.family_book b left join public.family_profiles p on p.user_id=auth.uid() where b.id=1;
 return result;
end $$;
create function public.cookbook_write(expected bigint,recipes_next jsonb,profile_next jsonb) returns jsonb language plpgsql security definer set search_path='' as $$
begin
 if not exists(select 1 from public.family_members where user_id=auth.uid()) then raise exception 'Kein Familienzugang'; end if;
 if jsonb_typeof(recipes_next) is distinct from 'array' or jsonb_typeof(profile_next) is distinct from 'object' then raise exception 'Ungültige Daten'; end if;
 update public.family_book set recipes=recipes_next,version=version+1 where id=1 and version=expected;
 if not found then raise exception 'Kochbuch wurde inzwischen geändert'; end if;
 insert into public.family_profiles(user_id,profile) values(auth.uid(),profile_next) on conflict(user_id) do update set profile=excluded.profile;
 return public.cookbook_read();
end $$;
revoke all on function public.cookbook_read() from public,anon;
revoke all on function public.cookbook_write(bigint,jsonb,jsonb) from public,anon;
grant execute on function public.cookbook_read() to authenticated;
grant execute on function public.cookbook_write(bigint,jsonb,jsonb) to authenticated;
