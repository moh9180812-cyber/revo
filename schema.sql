create table if not exists orders (
  id uuid primary key,
  created_at timestamptz not null default now(),
  customer_name text not null,
  phone text not null,
  city text not null,
  address text not null,
  notes text default '',
  items jsonb not null,
  total numeric not null,
  status text not null default 'new'
);

alter table orders enable row level security;

create policy "customers can insert" on orders for insert to anon
  with check (status = 'new');

create policy "owner can read" on orders for select to authenticated using (true);
create policy "owner can update" on orders for update to authenticated using (true);

grant insert on orders to anon;
grant select, update on orders to authenticated;
