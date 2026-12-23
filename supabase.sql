-- ============================================================================
-- Lista de Compras (Uso Pessoal) — Script de Configuração do Supabase
-- Cole este conteúdo no "SQL Editor" do seu painel Supabase e clique em "Run"
-- ============================================================================

-- 1. Tabela de itens da lista de compras vinculada ao seu usuário autenticado
create table if not exists public.shopping_items (
    user_id uuid not null references auth.users(id) on delete cascade,
    item_key text not null,
    name text not null,
    section text not null,
    checked boolean not null default false,
    is_extra boolean not null default false,
    quantity numeric not null default 1,
    price numeric not null default 0,
    position integer not null default 0,
    updated_at timestamptz not null default now(),
    primary key (user_id, item_key)
);

-- Garante que tabelas já existentes recebam as colunas de quantidade e valor
alter table public.shopping_items add column if not exists quantity numeric not null default 1;
alter table public.shopping_items add column if not exists price numeric not null default 0;

create index if not exists shopping_items_user_position_idx
    on public.shopping_items (user_id, position);

-- 2. Ativar Row Level Security (RLS) — garante que SÓ VOCÊ veja e edite sua lista
alter table public.shopping_items enable row level security;
grant select, insert, update, delete on table public.shopping_items to authenticated;

drop policy if exists "Usuario ve apenas seus proprios itens" on public.shopping_items;
create policy "Usuario ve apenas seus proprios itens"
    on public.shopping_items
    for select
    to authenticated
    using (auth.uid() = user_id);

drop policy if exists "Usuario insere apenas seus proprios itens" on public.shopping_items;
create policy "Usuario insere apenas seus proprios itens"
    on public.shopping_items
    for insert
    to authenticated
    with check (auth.uid() = user_id);

drop policy if exists "Usuario atualiza apenas seus proprios itens" on public.shopping_items;
create policy "Usuario atualiza apenas seus proprios itens"
    on public.shopping_items
    for update
    to authenticated
    using (auth.uid() = user_id)
    with check (auth.uid() = user_id);

drop policy if exists "Usuario remove apenas seus proprios itens" on public.shopping_items;
create policy "Usuario remove apenas seus proprios itens"
    on public.shopping_items
    for delete
    to authenticated
    using (auth.uid() = user_id);

-- 3. Habilitar atualização em tempo real (Realtime) entre celular e computador
do $$
begin
    alter publication supabase_realtime add table public.shopping_items;
exception
    when duplicate_object then null;
end $$;

-- 4. Tabela de aprendizado pessoal de categorias (salva a categoria preferida por item)
create table if not exists public.user_category_preferences (
    user_id uuid not null references auth.users(id) on delete cascade,
    normalized_name text not null,
    section text not null,
    updated_at timestamptz not null default now(),
    primary key (user_id, normalized_name)
);

alter table public.user_category_preferences enable row level security;
grant select, insert, update, delete on table public.user_category_preferences to authenticated;

drop policy if exists "Usuario ve suas proprias preferencias" on public.user_category_preferences;
create policy "Usuario ve suas proprias preferencias"
    on public.user_category_preferences
    for select
    to authenticated
    using (auth.uid() = user_id);

drop policy if exists "Usuario insere suas proprias preferencias" on public.user_category_preferences;
create policy "Usuario insere suas proprias preferencias"
    on public.user_category_preferences
    for insert
    to authenticated
    with check (auth.uid() = user_id);

drop policy if exists "Usuario atualiza suas proprias preferencias" on public.user_category_preferences;
create policy "Usuario atualiza suas proprias preferencias"
    on public.user_category_preferences
    for update
    to authenticated
    using (auth.uid() = user_id)
    with check (auth.uid() = user_id);

drop policy if exists "Usuario remove suas proprias preferencias" on public.user_category_preferences;
create policy "Usuario remove suas proprias preferencias"
    on public.user_category_preferences
    for delete
    to authenticated
    using (auth.uid() = user_id);

