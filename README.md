# RWS shelf-life calculator

Turns an accelerated (Arrhenius) shelf-life result into a real-world estimate, and collects anonymous paired data (accelerated prediction vs observed real-time shelf life) to calibrate the Real-World Stressor Factor (RWSF) by product category.

**Live page:** https://irmakasi.github.io/rws-calculator/

## RWS relation

t_real = t_ASLT × Γ_T × Γ_H × RWSF

- t_ASLT: shelf life predicted by the accelerated test (Arrhenius)
- Γ_T: thermal-history factor from the mean kinetic temperature of the real storage profile
- Γ_H: humidity factor (ASAP humidity-corrected Arrhenius), optional
- RWSF: Real-World Stressor Factor, calibrated from shared data

Languages: Türkçe, English, Deutsch, Français, Español.

## Data

Submissions go to a Supabase database hosted in the EU (Frankfurt). Visitors can only add records; nobody can read them through the API (see `supabase/schema.sql`). The key in `index.html` is a publishable key and is meant to be public.

Developed by Irmak with Claude Opus 5.5 (Anthropic). Prototype, November 2026.
