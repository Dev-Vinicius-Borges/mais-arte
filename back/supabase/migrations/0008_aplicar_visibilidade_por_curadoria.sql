begin;

-- Reaplica o criterio em bancos que ja executaram a migration 0007.
drop policy if exists "conteudo ativo pode ser lido publicamente" on public.perfil_artista;
create policy "conteudo ativo pode ser lido publicamente"
  on public.perfil_artista for select
  using (ativo = true and status_moderacao = 'APROVADO');

drop policy if exists "bandas ativas podem ser lidas publicamente" on public.banda;
create policy "bandas ativas podem ser lidas publicamente"
  on public.banda for select
  using (ativo = true and status_moderacao = 'APROVADO');

drop policy if exists "espacos ativos podem ser lidos publicamente" on public.espaco_cultural;
create policy "espacos ativos podem ser lidos publicamente"
  on public.espaco_cultural for select
  using (ativo = true and status_moderacao = 'APROVADO');

drop policy if exists "eventos ativos podem ser lidos publicamente" on public.evento;
create policy "eventos ativos podem ser lidos publicamente"
  on public.evento for select
  using (ativo = true and status_moderacao = 'APROVADO');

drop policy if exists "vinculos de conteudo ativo podem ser lidos publicamente"
  on public.evento_espaco_cultural;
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

comment on column public.perfil_artista.verificado is
  'Indicador legado de verificacao, independente da curadoria e sem efeito na visibilidade publica';
comment on column public.banda.verificado is
  'Indicador legado de verificacao, independente da curadoria e sem efeito na visibilidade publica';
comment on column public.espaco_cultural.verificado is
  'Indicador legado de verificacao, independente da curadoria e sem efeito na visibilidade publica';
comment on column public.evento.verificado is
  'Indicador legado de verificacao, independente da curadoria e sem efeito na visibilidade publica';

commit;
