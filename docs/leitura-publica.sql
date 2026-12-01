-- ============================================================
--  Deixar a CONSULTA aberta (sem senha) e manter a EDICAO com login
--  Cole no SQL Editor do Supabase e clique em RUN.
--  Para voltar atras, rode o trecho comentado no fim do arquivo.
-- ============================================================

-- 1) Qualquer visitante pode LER os cadastros ------------------
drop policy if exists docs_ler on public.docs;
create policy docs_ler on public.docs
  for select
  using (true);

-- (as politicas de inserir, atualizar e apagar continuam exigindo
--  um e-mail liberado, entao ninguem de fora altera nada)

-- 2) Qualquer visitante pode ABRIR os arquivos anexados --------
drop policy if exists arq_ler on storage.objects;
create policy arq_ler on storage.objects
  for select
  using (bucket_id = 'arquivos');

-- Enviar e apagar arquivo continua so para quem esta logado.

-- ============================================================
--  PARA VOLTAR A FECHAR TUDO (exigir login ate para consultar):
--
--  drop policy if exists docs_ler on public.docs;
--  create policy docs_ler on public.docs for select
--    using (public.email_liberado());
--
--  drop policy if exists arq_ler on storage.objects;
--  create policy arq_ler on storage.objects for select
--    using (bucket_id = 'arquivos' and public.email_liberado());
-- ============================================================
