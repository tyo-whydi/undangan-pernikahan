-- Jalankan seluruh SQL ini di Supabase > SQL Editor.
create extension if not exists pgcrypto;

create table if not exists public.site_settings (
  key text primary key,
  value text not null default ''
);
alter table public.site_settings enable row level security;
drop policy if exists "Public can read site settings" on public.site_settings;
create policy "Public can read site settings" on public.site_settings for select to anon, authenticated using (true);
drop policy if exists "Authenticated admins manage settings" on public.site_settings;
create policy "Authenticated admins manage settings" on public.site_settings for all to authenticated using (true) with check (true);

create table if not exists public.guests (
  id uuid primary key default gen_random_uuid(),
  name text not null unique,
  invitation_status text not null default 'Belum dikirim',
  created_at timestamptz not null default now()
);
alter table public.guests enable row level security;
drop policy if exists "Admins manage guests" on public.guests;
create policy "Admins manage guests" on public.guests for all to authenticated using (true) with check (true);

create table if not exists public.rsvps (
  id uuid primary key default gen_random_uuid(),
  guest_name text not null,
  attendance text not null check (attendance in ('Hadir','Tidak dapat hadir')),
  note text not null default '',
  guest_token text,
  created_at timestamptz not null default now()
);
alter table public.rsvps enable row level security;
drop policy if exists "Guests can submit RSVP" on public.rsvps;
create policy "Guests can submit RSVP" on public.rsvps for insert to anon, authenticated with check (char_length(guest_name) between 1 and 120 and char_length(note) <= 1500);
drop policy if exists "Admins read RSVP" on public.rsvps;
create policy "Admins read RSVP" on public.rsvps for select to authenticated using (true);

create table if not exists public.guestbook (
  id uuid primary key default gen_random_uuid(),
  guest_name text not null,
  message text not null,
  approved boolean not null default false,
  created_at timestamptz not null default now()
);
alter table public.guestbook enable row level security;
drop policy if exists "Guests submit guestbook notes" on public.guestbook;
create policy "Guests submit guestbook notes" on public.guestbook for insert to anon, authenticated with check (char_length(guest_name) between 1 and 120 and char_length(message) between 1 and 1500);
drop policy if exists "Public read approved guestbook" on public.guestbook;
create policy "Public read approved guestbook" on public.guestbook for select to anon, authenticated using (approved = true);
drop policy if exists "Admins manage guestbook" on public.guestbook;
create policy "Admins manage guestbook" on public.guestbook for all to authenticated using (true) with check (true);

insert into storage.buckets (id,name,public,file_size_limit,allowed_mime_types)
values ('wedding-media','wedding-media',true,15728640,array['image/jpeg','image/png','image/webp','image/avif','audio/mpeg','audio/mp3','audio/wav','audio/mp4'])
on conflict (id) do update set public=true,file_size_limit=15728640;

drop policy if exists "Public read wedding media" on storage.objects;
create policy "Public read wedding media" on storage.objects for select to anon, authenticated using (bucket_id='wedding-media');
drop policy if exists "Authenticated admins upload wedding media" on storage.objects;
create policy "Authenticated admins upload wedding media" on storage.objects for insert to authenticated with check (bucket_id='wedding-media');
drop policy if exists "Authenticated admins update wedding media" on storage.objects;
create policy "Authenticated admins update wedding media" on storage.objects for update to authenticated using (bucket_id='wedding-media') with check (bucket_id='wedding-media');
drop policy if exists "Authenticated admins delete wedding media" on storage.objects;
create policy "Authenticated admins delete wedding media" on storage.objects for delete to authenticated using (bucket_id='wedding-media');

insert into public.site_settings(key,value) values
('groom_name','Tiyo Wahyudi'),('bride_name','Miftahul Jannah'),
('hero_title','TIYO & MIFTAHUL'),('couple_heading','Meet us at the altar'),
('event_date','2026-12-20'),('akad_time','08.00 WIB'),('reception_time','11.00 WIB')
on conflict (key) do nothing;

-- Buat akun admin melalui Supabase Dashboard > Authentication > Users > Add user.
