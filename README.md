# Gerenciamento de Dispositivos — WEG

Aplicação interna para acompanhar a manutenção dos dispositivos (Tombador, Torre e Esquadro)
das máquinas, com cronograma de lubrificação, catálogos e biblioteca de procedimentos.

- **Site:** publicado por GitHub Pages a partir deste repositório
- **Dados, arquivos e login:** Supabase (projeto `manutencao-dispositivos`)

## Estrutura

```
index.html   o app inteiro (HTML + CSS + JavaScript num arquivo só)
docs/        SQL do banco e guia de administração
```

Publicação: **Settings → Pages**, origem *Deploy from a branch*, branch `main`, pasta `/ (root)`.

## Como alterar o app

1. Abra `index.html` aqui no GitHub e clique no lápis — ou use
   **Add file → Upload files** e solte o arquivo novo por cima.
2. **Commit changes**.
3. O GitHub Pages republica sozinho em um ou dois minutos
   (acompanhe em **Actions** ou em **Settings → Pages**).
4. No navegador, **Ctrl + F5** para carregar a versão nova.

Para voltar atrás: aba **Commits** → abrir o commit anterior → **Revert**.

## Acessos

- Consulta: livre, sem senha.
- Cadastrar, editar, excluir, Configurações, Banco de dados e Ajuda: só com login.
- Usuários são criados no Supabase em **Authentication → Users** (e-mails `@weg.net`).

Passo a passo completo em `docs/Guia-administracao-dispositivos.pdf`.

## Scripts do banco (`docs/`)

| Arquivo | Quando usar |
|---|---|
| `supabase.sql` | monta a estrutura (tabela, permissões, bucket de arquivos) |
| `dados.sql` | importa os cadastros vindos da versão antiga |
| `leitura-publica.sql` | libera a consulta sem senha |
| `migrar-arquivos.sql` | reaponta os PDFs e fotos antigos para o Supabase |
