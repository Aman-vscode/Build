-- Run this once in Supabase > SQL Editor
create table if not exists projects (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  category text,
  location text,
  year text,
  description text,
  thumbnail_url text not null,
  images text[] default '{}',
  created_at timestamptz default now()
);
alter table projects enable row level security;
create policy "public read" on projects for select using (true);
create policy "admin write" on projects for all to authenticated using (true) with check (true);

insert into storage.buckets (id, name, public) values ('project-images','project-images', true)
on conflict (id) do nothing;
create policy "public read images" on storage.objects for select using (bucket_id = 'project-images');
create policy "admin upload images" on storage.objects for insert to authenticated with check (bucket_id = 'project-images');
create policy "admin delete images" on storage.objects for delete to authenticated using (bucket_id = 'project-images');
