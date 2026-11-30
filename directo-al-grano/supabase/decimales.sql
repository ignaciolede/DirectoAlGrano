-- Notas con hasta dos decimales (8,75) en Directo al grano y Ratewarma (mismo proyecto de Supabase).
-- Supabase → SQL Editor → New query → pegar todo → Run. Se puede correr de nuevo sin problema.
-- Las notas que ya tenías quedan igual (9 pasa a 9,00). Sigue valiendo de 1 a 10.
do $$ begin
  if to_regclass('public.visits') is not null then
    alter table public.visits alter column score type numeric(4,2);
  end if;
  if to_regclass('public.rw_visits') is not null then
    alter table public.rw_visits alter column score type numeric(4,2);
  end if;
end $$;

notify pgrst, 'reload schema';
