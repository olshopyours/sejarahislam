-- Jalankan sekali di Supabase SQL Editor untuk menambahkan kolom tema
ALTER TABLE public.site_settings
  ADD COLUMN IF NOT EXISTS primary_color TEXT DEFAULT '#E67E22',
  ADD COLUMN IF NOT EXISTS secondary_color TEXT DEFAULT '#1E3A5F',
  ADD COLUMN IF NOT EXISTS background_color TEXT DEFAULT '#FAF8F5';

-- Hak akses mengikuti pengaturan site_settings yang sudah digunakan website
GRANT SELECT, INSERT, UPDATE ON TABLE public.site_settings TO anon, authenticated;
