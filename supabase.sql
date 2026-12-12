-- Run this entire script in Supabase -> SQL Editor -> New query -> Run.
create extension if not exists pgcrypto;

create table if not exists public.products (
  id text primary key,
  name text not null,
  category text not null,
  description text default '',
  price numeric(10,2) not null default 0 check (price >= 0),
  unit text not null default 'কেজি',
  image_url text,
  active boolean not null default true,
  sort_order integer not null default 0,
  updated_at timestamptz not null default now()
);

create table if not exists public.orders (
  id uuid primary key default gen_random_uuid(),
  customer_name text,
  phone text,
  method text,
  details jsonb not null default '{}'::jsonb,
  total numeric(10,2) not null default 0,
  status text not null default 'Pending',
  created_at timestamptz not null default now()
);

alter table public.products enable row level security;
alter table public.orders enable row level security;

-- Customers can read active products and submit orders.
drop policy if exists "Anyone can read active products" on public.products;
create policy "Anyone can read active products" on public.products for select using (active = true);

drop policy if exists "Anyone can submit orders" on public.orders;
create policy "Anyone can submit orders" on public.orders for insert with check (true);

-- Only authenticated admin users can manage products and view/update orders.
drop policy if exists "Authenticated users manage products" on public.products;
create policy "Authenticated users manage products" on public.products for all to authenticated using (true) with check (true);

drop policy if exists "Authenticated users view orders" on public.orders;
create policy "Authenticated users view orders" on public.orders for select to authenticated using (true);

drop policy if exists "Authenticated users update orders" on public.orders;
create policy "Authenticated users update orders" on public.orders for update to authenticated using (true) with check (true);

insert into public.products (id,name,category,description,price,unit,image_url,active,sort_order) values
('chicken','তাজা মুরগি','chicken','কয়লার, কক ও বড়ান—পছন্দমতো কাটিং।',220,'কেজি','https://images.unsplash.com/photo-1604503468506-a8da13d82791?auto=format&fit=crop&w=900&q=80',true,1),
('mutton','খাসির মাংস','mutton','Curry Cut, Boneless ও Leg।',800,'কেজি','https://images.unsplash.com/photo-1607623814075-e51df1bdc82f?auto=format&fit=crop&w=900&q=80',true,2),
('poultry_egg','পোল্ট্রি ডিম','eggs','প্রতি পিস।',7,'পিস','https://images.unsplash.com/photo-1506976785307-8732e854ad03?auto=format&fit=crop&w=900&q=80',true,3),
('desi_egg','দেশি ডিম','eggs','প্রতি পিস।',10,'পিস','https://images.unsplash.com/photo-1518569656558-1f25e69d93d7?auto=format&fit=crop&w=900&q=80',true,4),
('duck_egg','হাঁসের ডিম','eggs','প্রতি পিস।',10,'পিস','https://images.unsplash.com/photo-1498654077810-12c21d4d6db8?auto=format&fit=crop&w=900&q=80',true,5),
('neck_liver_gizzard','গলা, কলিজা ও খাদ্য থলি','parts','মুরগির গলা, কলিজা ও খাদ্য থলি।',120,'কেজি','https://images.unsplash.com/photo-1604503468506-a8da13d82791?auto=format&fit=crop&w=900&q=80',true,6),
('skin_feet_head','ছাল, পা ও মাথা','parts','মুরগির ছাল, পা ও মাথা।',100,'কেজি','https://images.unsplash.com/photo-1604503468506-a8da13d82791?auto=format&fit=crop&w=900&q=80',true,7)
on conflict (id) do update set name=excluded.name, category=excluded.category, description=excluded.description,
price=excluded.price, unit=excluded.unit, image_url=excluded.image_url, sort_order=excluded.sort_order;
