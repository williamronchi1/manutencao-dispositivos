-- ============================================================
--  Reapontar os arquivos antigos para o Supabase
--  1) Storage > bucket 'arquivos' > criar a pasta 'migrados'
--  2) Enviar para dentro dela os 16 arquivos que vieram no zip
--  3) Colar este SQL no SQL Editor e clicar em RUN
-- ============================================================

-- deixa o bucket com leitura publica (as fotos dos componentes precisam disso)
update storage.buckets set public = true where id = 'arquivos';

update public.docs set data = replace(data::text, '/_blob/0ac2f5b89181394230fe5b2cff8c0e31', 'https://xjmsaujchrbvoejjpfpu.supabase.co/storage/v1/object/public/arquivos/migrados/0ac2f5b89181394230fe5b2cff8c0e31.pdf')::jsonb where data::text like '%/_blob/0ac2f5b89181394230fe5b2cff8c0e31%';
update public.docs set data = replace(data::text, '/_blob/17ef68f8ec05e3bb34f7a8453a4ae1ae', 'https://xjmsaujchrbvoejjpfpu.supabase.co/storage/v1/object/public/arquivos/migrados/17ef68f8ec05e3bb34f7a8453a4ae1ae.jpg')::jsonb where data::text like '%/_blob/17ef68f8ec05e3bb34f7a8453a4ae1ae%';
update public.docs set data = replace(data::text, '/_blob/2914759ef8106db38b6607048112bfb7', 'https://xjmsaujchrbvoejjpfpu.supabase.co/storage/v1/object/public/arquivos/migrados/2914759ef8106db38b6607048112bfb7.jpg')::jsonb where data::text like '%/_blob/2914759ef8106db38b6607048112bfb7%';
update public.docs set data = replace(data::text, '/_blob/40104ec4224a23845ae1fa2e13c672c4', 'https://xjmsaujchrbvoejjpfpu.supabase.co/storage/v1/object/public/arquivos/migrados/40104ec4224a23845ae1fa2e13c672c4.pdf')::jsonb where data::text like '%/_blob/40104ec4224a23845ae1fa2e13c672c4%';
update public.docs set data = replace(data::text, '/_blob/51131eb48c6e22baaab172b4a67bbba8', 'https://xjmsaujchrbvoejjpfpu.supabase.co/storage/v1/object/public/arquivos/migrados/51131eb48c6e22baaab172b4a67bbba8.pdf')::jsonb where data::text like '%/_blob/51131eb48c6e22baaab172b4a67bbba8%';
update public.docs set data = replace(data::text, '/_blob/7a92068162d6cbc319b34863a9256b26', 'https://xjmsaujchrbvoejjpfpu.supabase.co/storage/v1/object/public/arquivos/migrados/7a92068162d6cbc319b34863a9256b26.pdf')::jsonb where data::text like '%/_blob/7a92068162d6cbc319b34863a9256b26%';
update public.docs set data = replace(data::text, '/_blob/7b1a7acdea96d9f1941347216e5adfec', 'https://xjmsaujchrbvoejjpfpu.supabase.co/storage/v1/object/public/arquivos/migrados/7b1a7acdea96d9f1941347216e5adfec.pdf')::jsonb where data::text like '%/_blob/7b1a7acdea96d9f1941347216e5adfec%';
update public.docs set data = replace(data::text, '/_blob/7d3db1f697362f2242def23a8ac2af83', 'https://xjmsaujchrbvoejjpfpu.supabase.co/storage/v1/object/public/arquivos/migrados/7d3db1f697362f2242def23a8ac2af83.pdf')::jsonb where data::text like '%/_blob/7d3db1f697362f2242def23a8ac2af83%';
update public.docs set data = replace(data::text, '/_blob/97c33838300928c362dd15b5d65ff583', 'https://xjmsaujchrbvoejjpfpu.supabase.co/storage/v1/object/public/arquivos/migrados/97c33838300928c362dd15b5d65ff583.jpg')::jsonb where data::text like '%/_blob/97c33838300928c362dd15b5d65ff583%';
update public.docs set data = replace(data::text, '/_blob/be9f3d705600a14f51cd6fb140ba6fdc', 'https://xjmsaujchrbvoejjpfpu.supabase.co/storage/v1/object/public/arquivos/migrados/be9f3d705600a14f51cd6fb140ba6fdc.pdf')::jsonb where data::text like '%/_blob/be9f3d705600a14f51cd6fb140ba6fdc%';
update public.docs set data = replace(data::text, '/_blob/c23c9b794be2b0ea815b841070bbefc1', 'https://xjmsaujchrbvoejjpfpu.supabase.co/storage/v1/object/public/arquivos/migrados/c23c9b794be2b0ea815b841070bbefc1.pdf')::jsonb where data::text like '%/_blob/c23c9b794be2b0ea815b841070bbefc1%';
update public.docs set data = replace(data::text, '/_blob/c794397fd715772801a529b9d3171183', 'https://xjmsaujchrbvoejjpfpu.supabase.co/storage/v1/object/public/arquivos/migrados/c794397fd715772801a529b9d3171183.jpg')::jsonb where data::text like '%/_blob/c794397fd715772801a529b9d3171183%';
update public.docs set data = replace(data::text, '/_blob/e014f14e729a4a7494649eb78e5a57e9', 'https://xjmsaujchrbvoejjpfpu.supabase.co/storage/v1/object/public/arquivos/migrados/e014f14e729a4a7494649eb78e5a57e9.pdf')::jsonb where data::text like '%/_blob/e014f14e729a4a7494649eb78e5a57e9%';
update public.docs set data = replace(data::text, '/_blob/f441ddd438227e0e8c43b7db4a65db44', 'https://xjmsaujchrbvoejjpfpu.supabase.co/storage/v1/object/public/arquivos/migrados/f441ddd438227e0e8c43b7db4a65db44.jpg')::jsonb where data::text like '%/_blob/f441ddd438227e0e8c43b7db4a65db44%';
update public.docs set data = replace(data::text, '/_blob/f84cbba72a300d0bd357b823360d8ed7', 'https://xjmsaujchrbvoejjpfpu.supabase.co/storage/v1/object/public/arquivos/migrados/f84cbba72a300d0bd357b823360d8ed7.pdf')::jsonb where data::text like '%/_blob/f84cbba72a300d0bd357b823360d8ed7%';
update public.docs set data = replace(data::text, '/_blob/fb39a49a84f9a0973ffa920a46443354', 'https://xjmsaujchrbvoejjpfpu.supabase.co/storage/v1/object/public/arquivos/migrados/fb39a49a84f9a0973ffa920a46443354.jpg')::jsonb where data::text like '%/_blob/fb39a49a84f9a0973ffa920a46443354%';

-- conferencia: deve devolver 0 linhas
select col, id from public.docs where data::text like '%/_blob/%';
