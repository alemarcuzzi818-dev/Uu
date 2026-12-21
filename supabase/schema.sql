create table if not exists public.posts (id uuid primary key default gen_random_uuid(),user_id uuid not null references auth.users(id) on delete cascade,author_email text,caption text default '',media_url text not null,media_type text not null check(media_type in ('video','image')),created_at timestamptz not null default now());
alter table public.posts enable row level security;
create policy "Posts public read" on public.posts for select using(true);
create policy "Users insert own posts" on public.posts for insert to authenticated with check(auth.uid()=user_id);
create policy "Users delete own posts" on public.posts for delete to authenticated using(auth.uid()=user_id);
insert into storage.buckets(id,name,public,file_size_limit,allowed_mime_types) values('fido-media','fido-media',true,104857600,array['image/jpeg','image/png','image/webp','video/mp4','video/webm','video/quicktime']) on conflict(id) do nothing;
create policy "Public media read" on storage.objects for select using(bucket_id='fido-media');
create policy "Authenticated upload own folder" on storage.objects for insert to authenticated with check(bucket_id='fido-media' and (storage.foldername(name))[1]=auth.uid()::text);
create policy "Users delete own media" on storage.objects for delete to authenticated using(bucket_id='fido-media' and (storage.foldername(name))[1]=auth.uid()::text);