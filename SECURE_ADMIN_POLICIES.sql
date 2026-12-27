-- انلاین بازار: خوندي RLS پالیسۍ
-- د PASTE_ADMIN_USER_UID_HERE پر ځای د خپل اډمین Auth User UUID ولیکئ.
-- UUID په Supabase > Authentication > Users کې موندل کېږي.
-- یادونه: دا کوډ د listings او contact_events پخوانۍ پالیسۍ لرې کوي،
-- څو پخوانۍ پراخې اجازې د نوو محدودیتونو مخه ونه نیسي.

alter table public.listings enable row level security;
alter table public.contact_events enable row level security;

do $$
declare p record;
begin
  for p in select policyname from pg_policies where schemaname='public' and tablename='listings'
  loop execute format('drop policy if exists %I on public.listings', p.policyname); end loop;
  for p in select policyname from pg_policies where schemaname='public' and tablename='contact_events'
  loop execute format('drop policy if exists %I on public.contact_events', p.policyname); end loop;
end $$;

grant select on public.listings to anon, authenticated;
grant insert, update, delete on public.listings to authenticated;
grant select, insert on public.contact_events to anon, authenticated;

create policy "public reads published listings"
on public.listings for select to anon
using (is_published = true);

create policy "signed in reads published or admin all"
on public.listings for select to authenticated
using (is_published = true OR auth.uid() = 'PASTE_ADMIN_USER_UID_HERE'::uuid);

create policy "only admin inserts listings"
on public.listings for insert to authenticated
with check (auth.uid() = 'PASTE_ADMIN_USER_UID_HERE'::uuid);

create policy "only admin updates listings"
on public.listings for update to authenticated
using (auth.uid() = 'PASTE_ADMIN_USER_UID_HERE'::uuid)
with check (auth.uid() = 'PASTE_ADMIN_USER_UID_HERE'::uuid);

create policy "only admin deletes listings"
on public.listings for delete to authenticated
using (auth.uid() = 'PASTE_ADMIN_USER_UID_HERE'::uuid);

create policy "visitors can record contact clicks"
on public.contact_events for insert to anon, authenticated
with check (true);

create policy "only admin reads contact clicks"
on public.contact_events for select to authenticated
using (auth.uid() = 'PASTE_ADMIN_USER_UID_HERE'::uuid);

-- د اعلانونو عکسونه: د لیدلو اجازه عامه ده، اپلوډ او حذف یوازې اډمین کوي.
drop policy if exists "public can view listing photos" on storage.objects;
drop policy if exists "admin uploads listing photos" on storage.objects;
drop policy if exists "admin deletes listing photos" on storage.objects;

create policy "public can view listing photos"
on storage.objects for select to anon, authenticated
using (bucket_id = 'listing-photos');

create policy "admin uploads listing photos"
on storage.objects for insert to authenticated
with check (bucket_id = 'listing-photos' AND auth.uid() = 'PASTE_ADMIN_USER_UID_HERE'::uuid);

create policy "admin deletes listing photos"
on storage.objects for delete to authenticated
using (bucket_id = 'listing-photos' AND auth.uid() = 'PASTE_ADMIN_USER_UID_HERE'::uuid);
