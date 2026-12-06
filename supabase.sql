-- Supabase > SQL Editor > New query > yapıştır > Run
create table if not exists docs (
  col  text not null,
  id   text not null,
  data jsonb not null default '{}'::jsonb,
  primary key (col, id)
);
alter table docs enable row level security;
create policy "dark_tobb_all" on docs for all using (true) with check (true);
alter publication supabase_realtime add table docs;
