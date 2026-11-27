-- ════════════════════════════════════════════════════════════
-- Votación anónima de importancia (columna "Sugerencias recibidas")
--
--   · Cada persona vota Baja/Media/Alta (1/2/3) en cada sugerencia VISIBLE.
--   · Un voto por identidad anónima; se puede cambiar, no duplicar.
--   · Resultados ocultos hasta que el admin cierra la votación.
--
-- Cómo usarlo:
--   1) Supabase → Authentication → Providers → activa "Anonymous".
--   2) Supabase → SQL Editor → New query → pega TODO esto → Run.
--   3) En el tablero, publica (👁) las sugerencias que quieras votar y
--      pulsa "Abrir votación".
-- ════════════════════════════════════════════════════════════

-- ── 1. Votos: una fila por (sugerencia, votante) ──────────────
create table if not exists public.board_votes (
  card_id    uuid not null references public.board_cards(id) on delete cascade,
  voter_id   uuid not null default auth.uid(),
  weight     int  not null check (weight between 1 and 3),
  updated_at timestamptz default now(),
  primary key (card_id, voter_id)
);
alter table public.board_votes enable row level security;

-- ── 2. Ajustes: interruptor de la campaña (fila única id=1) ────
create table if not exists public.board_settings (
  id          int primary key default 1,
  voting_open boolean not null default false,
  check (id = 1)
);
insert into public.board_settings (id, voting_open) values (1, false)
  on conflict (id) do nothing;
alter table public.board_settings enable row level security;

-- ── 3. RLS de votos ───────────────────────────────────────────
-- Lectura: tus propios votos siempre; el admin (no anónimo) siempre;
--          todo el mundo una vez cerrada la votación.
drop policy if exists "votes read" on public.board_votes;
create policy "votes read" on public.board_votes for select using (
  voter_id = auth.uid()
  or coalesce((auth.jwt()->>'is_anonymous')::boolean, false) = false
  or (select not voting_open from public.board_settings where id = 1)
);

-- Escritura: solo tu propio voto, solo con la votación abierta,
--            y solo sobre una sugerencia VISIBLE (is_public = true).
drop policy if exists "votes insert" on public.board_votes;
create policy "votes insert" on public.board_votes for insert with check (
  voter_id = auth.uid()
  and (select voting_open from public.board_settings where id = 1)
  and exists (select 1 from public.board_cards c
              where c.id = card_id and c.is_public = true and c.stage = 'suggestions')
);

drop policy if exists "votes update" on public.board_votes;
create policy "votes update" on public.board_votes for update
  using (voter_id = auth.uid())
  with check (
    voter_id = auth.uid()
    and (select voting_open from public.board_settings where id = 1)
    and exists (select 1 from public.board_cards c
                where c.id = card_id and c.is_public = true and c.stage = 'suggestions')
  );

drop policy if exists "votes delete" on public.board_votes;
create policy "votes delete" on public.board_votes for delete using (voter_id = auth.uid());

-- ── 4. RLS de ajustes ─────────────────────────────────────────
drop policy if exists "settings read" on public.board_settings;
create policy "settings read" on public.board_settings for select using (true);

drop policy if exists "settings write" on public.board_settings;
create policy "settings write" on public.board_settings for update to authenticated
  using  (coalesce((auth.jwt()->>'is_anonymous')::boolean, false) = false)
  with check (coalesce((auth.jwt()->>'is_anonymous')::boolean, false) = false);

-- ── 5. IMPRESCINDIBLE: blindar board_cards ────────────────────
-- Al activar el login anónimo, los votantes pasan a ser "authenticated".
-- Sin esto podrían editar/borrar tarjetas. Solo el editor real (no anónimo)
-- puede escribir; los votantes anónimos solo LEEN las tarjetas visibles.
drop policy if exists "auth write" on public.board_cards;
drop policy if exists "editor write" on public.board_cards;
create policy "editor write" on public.board_cards for all to authenticated
  using  (coalesce((auth.jwt()->>'is_anonymous')::boolean, false) = false)
  with check (coalesce((auth.jwt()->>'is_anonymous')::boolean, false) = false);

drop policy if exists "voter read visible" on public.board_cards;
create policy "voter read visible" on public.board_cards for select to authenticated
  using (coalesce((auth.jwt()->>'is_anonymous')::boolean, false) = true and is_public = true);

-- (Se mantiene la política "public read visible" (to anon) para las visitas
--  sin sesión. Si no la tuvieras, créala:
--    create policy "public read visible" on public.board_cards
--      for select to anon using (is_public = true);
-- )

-- Comprobación rápida (opcional):
-- select voting_open from public.board_settings where id = 1;   -- debería ser false al empezar
