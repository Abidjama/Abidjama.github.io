-- Run this entire file in Supabase > SQL Editor.
create extension if not exists pgcrypto;
create table if not exists public.projects(id uuid primary key default gen_random_uuid(),title text not null,description text not null default '',tags text[] not null default '{}',project_url text,is_published boolean not null default false,created_at timestamptz not null default now());
create table if not exists public.posts(id uuid primary key default gen_random_uuid(),title text not null,body text not null default '',is_published boolean not null default false,created_at timestamptz not null default now());
create table if not exists public.comments(id uuid primary key default gen_random_uuid(),name text not null,message text not null,status text not null default 'pending' check(status in('pending','approved','rejected')),created_at timestamptz not null default now());
alter table public.projects enable row level security; alter table public.posts enable row level security; alter table public.comments enable row level security;
create policy "Public read published projects" on public.projects for select to anon,authenticated using(is_published=true);
create policy "Public read published posts" on public.posts for select to anon,authenticated using(is_published=true);
create policy "Visitors submit pending comments" on public.comments for insert to anon,authenticated with check(status='pending' and length(trim(name)) between 1 and 80 and length(trim(message)) between 1 and 1500);
create policy "Admin manages projects" on public.projects for all to authenticated using((auth.jwt()->>'email')='devloperabid@gmail.com') with check((auth.jwt()->>'email')='devloperabid@gmail.com');
create policy "Admin manages posts" on public.posts for all to authenticated using((auth.jwt()->>'email')='devloperabid@gmail.com') with check((auth.jwt()->>'email')='devloperabid@gmail.com');
create policy "Admin manages comments" on public.comments for all to authenticated using((auth.jwt()->>'email')='devloperabid@gmail.com') with check((auth.jwt()->>'email')='devloperabid@gmail.com');
-- Never put a Supabase service_role/secret key in website code.

