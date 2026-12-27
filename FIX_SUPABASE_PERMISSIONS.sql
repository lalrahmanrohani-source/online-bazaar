-- د انلاین بازار لپاره د جدول اجازه‌لیکونه
-- دا کوډ په Supabase > SQL Editor کې یو ځل اجرا کړئ.
grant usage on schema public to anon, authenticated;
grant select on table public.listings to anon, authenticated;
grant insert, update, delete on table public.listings to authenticated;
grant select, insert on table public.contact_events to anon, authenticated;
grant usage, select on all sequences in schema public to anon, authenticated;
