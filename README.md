# Macacart (PWA + Supabase)

Aplicativo pessoal de lista de compras com identidade **Neobrutalista** (Modo Claro e Modo Escuro automático pelo tema do celular), estruturado por rota de seções, instalável no celular (**PWA**) e sincronizado na nuvem via **Supabase** com **Row Level Security (RLS)** e suporte **offline-first** (funciona mesmo sem sinal dentro do supermercado).

## Estrutura

- `index.html` — Interface do aplicativo, sincronização offline-first + Realtime com Supabase e suporte PWA.
- `config.js` — `Project URL` e `Anon / Publishable Key` do Supabase.
- `manifest.webmanifest` & `sw.js` — Manifesto PWA e Service Worker para instalação na tela inicial e funcionamento offline.
- `icons/` — Ícones de instalação Android, Chrome e iOS (`apple-touch-icon.png`).
- `supabase.sql` — Script SQL para criar a tabela `shopping_items` com segurança RLS no Supabase.

## Configuração do Supabase

1. Crie um projeto gratuito em [supabase.com](https://supabase.com).
2. No menu lateral, abra **SQL Editor**, cole o conteúdo de `supabase.sql` e clique em **Run**.
3. *(Opcional, recomendado para uso exclusivamente pessoal)*:
   - Em **Authentication → Providers → Email**, desative **Confirm email** antes de criar sua conta para entrar direto.
   - Depois de criar sua conta pelo próprio app, você pode ir em **Authentication → Sign In / Up** e desativar **Allow new users to sign up** para travar novos cadastros.
4. Em **Project Settings → Data API / API Keys**, copie a **Project URL** e a **anon / publishable key** e preencha em `config.js`.
