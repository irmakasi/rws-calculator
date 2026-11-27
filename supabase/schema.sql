-- RWS calculator: anonymous data submissions
-- Visitors (anon role, publishable key) may only INSERT. Nobody can read rows through the API.
-- The project owner reads and exports the data from the Supabase dashboard (Table Editor → Export CSV).

create table if not exists public.rws_submissions (
  id uuid primary key default gen_random_uuid(),
  created_at timestamptz not null default now(),
  record_version text not null check (char_length(record_version) <= 20),
  language text check (char_length(language) <= 5),
  category text not null check (category in (
    'mayonnaise','beverage','wine','edible_oil','dry_food','shampoo','liquid_detergent',
    'powder_detergent','surface_cleaner','fine_fragrance','fragrance_raw_material','hookah_molasses','other')),
  quality_index_limit text check (char_length(quality_index_limit) <= 200),
  test_temps_c text check (char_length(test_temps_c) <= 100),
  input_mode text not null check (input_mode in ('test','pred')),
  t_input_days numeric not null check (t_input_days > 0 and t_input_days < 36500),
  t_test_c numeric not null check (t_test_c between -50 and 150),
  t_label_c numeric not null check (t_label_c between -50 and 100),
  temp_sensitivity text check (char_length(temp_sensitivity) <= 30),
  ea_kj_mol numeric not null check (ea_kj_mol > 0 and ea_kj_mol < 500),
  ea_se_kj_mol numeric check (ea_se_kj_mol >= 0 and ea_se_kj_mol < 500),
  storage_kind text not null check (storage_kind in ('const','profile','log')),
  storage_params text check (char_length(storage_params) <= 300),
  t_mkt_c numeric check (t_mkt_c between -60 and 120),
  humidity_b numeric check (humidity_b >= 0 and humidity_b < 1),
  rh_test numeric check (rh_test between 0 and 100),
  rh_real numeric check (rh_real between 0 and 100),
  t_aslt_days numeric not null check (t_aslt_days > 0 and t_aslt_days < 365000),
  gamma_t numeric check (gamma_t > 0 and gamma_t < 100),
  gamma_h numeric check (gamma_h > 0 and gamma_h < 100),
  t_obs_days numeric not null check (t_obs_days > 0 and t_obs_days < 36500),
  rwsf_observed numeric check (rwsf_observed > 0 and rwsf_observed < 1000),
  storage_conditions text check (char_length(storage_conditions) <= 200),
  packaging text check (char_length(packaging) <= 100),
  notes text check (char_length(notes) <= 700),
  consent_no_personal_data boolean not null check (consent_no_personal_data),
  consent_explicit boolean not null check (consent_explicit)
);

alter table public.rws_submissions enable row level security;

-- grants first: take every default privilege back, then give anon INSERT only
revoke all on table public.rws_submissions from anon, authenticated;
grant insert on table public.rws_submissions to anon;

-- policy: anyone may add a row; there is no SELECT, UPDATE or DELETE policy, so nobody can read or change rows via the API
drop policy if exists "anonymous submissions" on public.rws_submissions;
create policy "anonymous submissions" on public.rws_submissions
  for insert to anon with check (true);
