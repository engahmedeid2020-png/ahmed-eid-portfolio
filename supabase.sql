create table public.portfolio_messages (
  id bigint generated always as identity primary key,
  created_at timestamptz not null default now(),
  name text not null check (char_length(name) between 2 and 80),
  email text not null check (char_length(email) between 5 and 120),
  phone text check (char_length(phone) <= 30),
  message text not null check (char_length(message) between 2 and 2000)
);
alter table public.portfolio_messages enable row level security;
create policy "anyone can send a message" on public.portfolio_messages for insert to anon with check (true);
grant insert on public.portfolio_messages to anon;
