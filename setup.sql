create table games (
  id bigint generated always as identity primary key,
  user_id uuid not null default auth.uid() references auth.users on delete cascade,
  title text not null,
  url text not null check (url ~* '^https?://'),
  category text not null,
  fav boolean not null default false
);
alter table games enable row level security;
grant select, insert, update, delete on games to authenticated;
create policy "own games only" on games for all to authenticated
  using (auth.uid() = user_id) with check (auth.uid() = user_id);
