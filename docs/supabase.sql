-- ============================================================
--  Gerenciamento de Dispositivos - estrutura do banco (Supabase)
--  Cole tudo no SQL Editor do Supabase e clique em RUN.
--  Troque 'weg.net' abaixo se o dominio dos e-mails for outro.
-- ============================================================

-- 1) Quem pode usar: so contas do dominio da empresa -----------
create or replace function public.email_liberado()
returns boolean
language sql
stable
as $$
  select coalesce(auth.jwt() ->> 'email', '') ilike '%@weg.net'
$$;

-- 2) Tabela unica que guarda todos os cadastros ----------------
create table if not exists public.docs (
  col        text not null,                       -- machines, catalog, ajuda, config, lubrificacao
  id         text not null,
  data       jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now(),
  updated_by text,
  primary key (col, id)
);

create index if not exists docs_col_idx on public.docs (col);

create or replace function public.docs_marca_autor()
returns trigger language plpgsql as $$
begin
  new.updated_at := now();
  new.updated_by := coalesce(auth.jwt() ->> 'email', new.updated_by);
  return new;
end $$;

drop trigger if exists docs_autor on public.docs;
create trigger docs_autor before insert or update on public.docs
for each row execute function public.docs_marca_autor();

alter table public.docs enable row level security;

drop policy if exists docs_ler       on public.docs;
drop policy if exists docs_inserir   on public.docs;
drop policy if exists docs_atualizar on public.docs;
drop policy if exists docs_apagar    on public.docs;

create policy docs_ler       on public.docs for select using (public.email_liberado());
create policy docs_inserir   on public.docs for insert with check (public.email_liberado());
create policy docs_atualizar on public.docs for update using (public.email_liberado()) with check (public.email_liberado());
create policy docs_apagar    on public.docs for delete using (public.email_liberado());

-- 3) Atualizacao em tempo real entre quem esta com a pagina aberta
do $$
begin
  begin
    alter publication supabase_realtime add table public.docs;
  exception when duplicate_object then null;
  end;
end $$;

-- 4) Deposito dos arquivos (PDFs e fotos) ----------------------
insert into storage.buckets (id, name, public)
values ('arquivos', 'arquivos', false)
on conflict (id) do nothing;

drop policy if exists arq_ler     on storage.objects;
drop policy if exists arq_enviar  on storage.objects;
drop policy if exists arq_apagar  on storage.objects;

create policy arq_ler    on storage.objects for select
  using (bucket_id = 'arquivos' and public.email_liberado());
create policy arq_enviar on storage.objects for insert
  with check (bucket_id = 'arquivos' and public.email_liberado());
create policy arq_apagar on storage.objects for delete
  using (bucket_id = 'arquivos' and public.email_liberado());

-- Pronto. Agora rode o dados.sql para trazer os cadastros atuais.
