begin;

alter table public.perfil_artista
  alter column nome_artistico type text using nome_artistico::text,
  alter column foto_principal type text using foto_principal::text,
  alter column reputacao_score drop default,
  alter column reputacao_score type numeric(3, 2)
    using round(reputacao_score::numeric, 2),
  alter column reputacao_score set default 0,
  add column if not exists created_at timestamptz not null default now(),
  add column if not exists updated_at timestamptz not null default now();

alter table public.banda
  alter column nome_banda type text using nome_banda::text,
  alter column foto_principal type text using foto_principal::text,
  alter column reputacao_score drop default,
  alter column reputacao_score type numeric(3, 2)
    using round(reputacao_score::numeric, 2),
  alter column reputacao_score set default 0,
  add column if not exists created_at timestamptz not null default now(),
  add column if not exists updated_at timestamptz not null default now();

alter table public.espaco_cultural
  alter column nome_espaco type text using nome_espaco::text,
  alter column site type text using site::text,
  alter column foto_principal type text using foto_principal::text,
  alter column reputacao_score drop default,
  alter column reputacao_score type numeric(3, 2)
    using round(reputacao_score::numeric, 2),
  alter column reputacao_score set default 0,
  add column if not exists created_at timestamptz not null default now(),
  add column if not exists updated_at timestamptz not null default now();

alter table public.evento
  alter column nome_evento type text using nome_evento::text,
  alter column url_cartaz type text using url_cartaz::text,
  alter column link_ingresso type text using link_ingresso::text,
  alter column foto_principal type text using foto_principal::text,
  alter column reputacao_score drop default,
  alter column reputacao_score type numeric(3, 2)
    using round(reputacao_score::numeric, 2),
  alter column reputacao_score set default 0,
  add column if not exists created_at timestamptz not null default now(),
  add column if not exists updated_at timestamptz not null default now();

drop policy if exists "conteudo ativo pode ser lido publicamente"
  on public.perfil_artista;
drop policy if exists "perfil_artista_select_publico"
  on public.perfil_artista;
drop policy if exists "bandas ativas podem ser lidas publicamente"
  on public.banda;
drop policy if exists "espaco_cultural_select_publico"
  on public.espaco_cultural;
drop policy if exists "espacos ativos podem ser lidos publicamente"
  on public.espaco_cultural;
drop policy if exists "eventos ativos podem ser lidos publicamente"
  on public.evento;
drop policy if exists "vinculos de conteudo ativo podem ser lidos publicamente"
  on public.evento_espaco_cultural;

alter table public.perfil_artista
  alter column status_moderacao type text using status_moderacao::text;
alter table public.banda
  alter column status_moderacao type text using status_moderacao::text;
alter table public.espaco_cultural
  alter column status_moderacao type text using status_moderacao::text;
alter table public.evento
  alter column status_moderacao type text using status_moderacao::text;

create policy "conteudo ativo pode ser lido publicamente"
  on public.perfil_artista for select
  using (ativo = true and status_moderacao = 'APROVADO');

create policy "bandas ativas podem ser lidas publicamente"
  on public.banda for select
  using (ativo = true and status_moderacao = 'APROVADO');

create policy "espacos ativos podem ser lidos publicamente"
  on public.espaco_cultural for select
  using (ativo = true and status_moderacao = 'APROVADO');

create policy "eventos ativos podem ser lidos publicamente"
  on public.evento for select
  using (ativo = true and status_moderacao = 'APROVADO');

create policy "vinculos de conteudo ativo podem ser lidos publicamente"
  on public.evento_espaco_cultural for select
  using (
    exists (
      select 1
      from public.evento evento
      where evento.id_evento = evento_espaco_cultural.id_evento
        and evento.ativo = true
        and evento.status_moderacao = 'APROVADO'
    )
    and exists (
      select 1
      from public.espaco_cultural espaco
      where espaco.id_espaco_cultural = evento_espaco_cultural.id_espaco_cultural
        and espaco.ativo = true
        and espaco.status_moderacao = 'APROVADO'
    )
  );

create or replace function public.atualizar_updated_at()
returns trigger
language plpgsql
as $$
begin
  new.updated_at = now();
  return new;
end;
$$;

drop trigger if exists trg_perfil_artista_updated_at on public.perfil_artista;
create trigger trg_perfil_artista_updated_at
  before update on public.perfil_artista
  for each row execute function public.atualizar_updated_at();

drop trigger if exists trg_banda_updated_at on public.banda;
create trigger trg_banda_updated_at
  before update on public.banda
  for each row execute function public.atualizar_updated_at();

drop trigger if exists trg_espaco_cultural_updated_at on public.espaco_cultural;
create trigger trg_espaco_cultural_updated_at
  before update on public.espaco_cultural
  for each row execute function public.atualizar_updated_at();

drop trigger if exists trg_evento_updated_at on public.evento;
create trigger trg_evento_updated_at
  before update on public.evento
  for each row execute function public.atualizar_updated_at();

create index if not exists idx_evento_espaco_cultural_espaco
  on public.evento_espaco_cultural (id_espaco_cultural);

commit;
