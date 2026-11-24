begin;

create extension if not exists pgtap with schema extensions;
select extensions.plan(20);

insert into public.perfil_artista (nome_artistico, verificado, ativo, status_moderacao) values
  ('rls-test-aprovado', false, true, 'APROVADO'),
  ('rls-test-pendente', true, true, 'PENDENTE'),
  ('rls-test-rejeitado', true, true, 'REJEITADO'),
  ('rls-test-inativo', true, false, 'APROVADO');

insert into public.banda (nome_banda, descricao, data_formacao, verificado, ativo, status_moderacao) values
  ('rls-test-aprovado', 'Teste RLS', date '2000-01-01', false, true, 'APROVADO'),
  ('rls-test-pendente', 'Teste RLS', date '2000-01-01', true, true, 'PENDENTE'),
  ('rls-test-rejeitado', 'Teste RLS', date '2000-01-01', true, true, 'REJEITADO'),
  ('rls-test-inativo', 'Teste RLS', date '2000-01-01', true, false, 'APROVADO');

insert into public.espaco_cultural (nome_espaco, descricao, verificado, ativo, status_moderacao) values
  ('rls-test-aprovado', 'Teste RLS', false, true, 'APROVADO'),
  ('rls-test-pendente', 'Teste RLS', true, true, 'PENDENTE'),
  ('rls-test-rejeitado', 'Teste RLS', true, true, 'REJEITADO'),
  ('rls-test-inativo', 'Teste RLS', true, false, 'APROVADO');

insert into public.evento (nome_evento, descricao, data_evento, hora_inicio, endereco, verificado, ativo, status_moderacao) values
  ('rls-test-aprovado', 'Teste RLS', date '2099-01-01', time '20:00', 'Teste RLS', false, true, 'APROVADO'),
  ('rls-test-pendente', 'Teste RLS', date '2099-01-01', time '20:00', 'Teste RLS', true, true, 'PENDENTE'),
  ('rls-test-rejeitado', 'Teste RLS', date '2099-01-01', time '20:00', 'Teste RLS', true, true, 'REJEITADO'),
  ('rls-test-inativo', 'Teste RLS', date '2099-01-01', time '20:00', 'Teste RLS', true, false, 'APROVADO');

insert into public.evento_espaco_cultural (id_evento, id_espaco_cultural)
select evento.id_evento, espaco.id_espaco_cultural
from public.evento evento
cross join public.espaco_cultural espaco
where evento.nome_evento = 'rls-test-aprovado'
  and espaco.nome_espaco = 'rls-test-aprovado'
union all
select evento.id_evento, espaco.id_espaco_cultural
from public.evento evento
cross join public.espaco_cultural espaco
where evento.nome_evento = 'rls-test-pendente'
  and espaco.nome_espaco = 'rls-test-aprovado'
union all
select evento.id_evento, espaco.id_espaco_cultural
from public.evento evento
cross join public.espaco_cultural espaco
where evento.nome_evento = 'rls-test-rejeitado'
  and espaco.nome_espaco = 'rls-test-aprovado'
union all
select evento.id_evento, espaco.id_espaco_cultural
from public.evento evento
cross join public.espaco_cultural espaco
where evento.nome_evento = 'rls-test-inativo'
  and espaco.nome_espaco = 'rls-test-aprovado'
union all
select evento.id_evento, espaco.id_espaco_cultural
from public.evento evento
cross join public.espaco_cultural espaco
where evento.nome_evento = 'rls-test-aprovado'
  and espaco.nome_espaco = 'rls-test-pendente'
union all
select evento.id_evento, espaco.id_espaco_cultural
from public.evento evento
cross join public.espaco_cultural espaco
where evento.nome_evento = 'rls-test-aprovado'
  and espaco.nome_espaco = 'rls-test-rejeitado'
union all
select evento.id_evento, espaco.id_espaco_cultural
from public.evento evento
cross join public.espaco_cultural espaco
where evento.nome_evento = 'rls-test-aprovado'
  and espaco.nome_espaco = 'rls-test-inativo';

set local role anon;

select extensions.is(
  (select count(*) from public.perfil_artista where nome_artistico like 'rls-test-%'),
  1::bigint,
  'anon ve somente artistas ativos e aprovados'
);
select extensions.is(
  (select count(*) from public.perfil_artista
   where nome_artistico like 'rls-test-%'
     and (ativo is distinct from true or status_moderacao is distinct from 'APROVADO')),
  0::bigint,
  'anon nao ve artistas pendentes, rejeitados ou inativos, mesmo verificados'
);
select extensions.is(
  (select count(*) from public.banda where nome_banda like 'rls-test-%'),
  1::bigint,
  'anon ve somente bandas ativas e aprovadas'
);
select extensions.is(
  (select count(*) from public.banda
   where nome_banda like 'rls-test-%'
     and (ativo is distinct from true or status_moderacao is distinct from 'APROVADO')),
  0::bigint,
  'anon nao ve bandas pendentes, rejeitadas ou inativas, mesmo verificadas'
);
select extensions.is(
  (select count(*) from public.espaco_cultural where nome_espaco like 'rls-test-%'),
  1::bigint,
  'anon ve somente espacos ativos e aprovados'
);
select extensions.is(
  (select count(*) from public.espaco_cultural
   where nome_espaco like 'rls-test-%'
     and (ativo is distinct from true or status_moderacao is distinct from 'APROVADO')),
  0::bigint,
  'anon nao ve espacos pendentes, rejeitados ou inativos, mesmo verificados'
);
select extensions.is(
  (select count(*) from public.evento where nome_evento like 'rls-test-%'),
  1::bigint,
  'anon ve somente eventos ativos e aprovados'
);
select extensions.is(
  (select count(*) from public.evento
   where nome_evento like 'rls-test-%'
     and (ativo is distinct from true or status_moderacao is distinct from 'APROVADO')),
  0::bigint,
  'anon nao ve eventos pendentes, rejeitados ou inativos, mesmo verificados'
);
select extensions.is(
  (select count(*) from public.evento_espaco_cultural vinculo
   join public.evento evento using (id_evento)
   join public.espaco_cultural espaco using (id_espaco_cultural)
   where evento.nome_evento like 'rls-test-%' or espaco.nome_espaco like 'rls-test-%'),
  1::bigint,
  'anon ve somente vinculos entre evento e espaco ativos e aprovados'
);
select extensions.is(
  (select count(*) from public.evento_espaco_cultural vinculo
   join public.evento evento using (id_evento)
   join public.espaco_cultural espaco using (id_espaco_cultural)
   where (evento.nome_evento like 'rls-test-%' or espaco.nome_espaco like 'rls-test-%')
     and (evento.ativo is distinct from true
       or evento.status_moderacao is distinct from 'APROVADO'
       or espaco.ativo is distinct from true
       or espaco.status_moderacao is distinct from 'APROVADO')),
  0::bigint,
  'anon nao ve vinculos com evento ou espaco pendente, rejeitado ou inativo'
);

reset role;
set local role authenticated;

select extensions.is(
  (select count(*) from public.perfil_artista where nome_artistico like 'rls-test-%'),
  1::bigint,
  'authenticated ve somente artistas ativos e aprovados'
);
select extensions.is(
  (select count(*) from public.perfil_artista
   where nome_artistico like 'rls-test-%'
     and (ativo is distinct from true or status_moderacao is distinct from 'APROVADO')),
  0::bigint,
  'authenticated nao ve artistas pendentes, rejeitados ou inativos, mesmo verificados'
);
select extensions.is(
  (select count(*) from public.banda where nome_banda like 'rls-test-%'),
  1::bigint,
  'authenticated ve somente bandas ativas e aprovadas'
);
select extensions.is(
  (select count(*) from public.banda
   where nome_banda like 'rls-test-%'
     and (ativo is distinct from true or status_moderacao is distinct from 'APROVADO')),
  0::bigint,
  'authenticated nao ve bandas pendentes, rejeitadas ou inativas, mesmo verificadas'
);
select extensions.is(
  (select count(*) from public.espaco_cultural where nome_espaco like 'rls-test-%'),
  1::bigint,
  'authenticated ve somente espacos ativos e aprovados'
);
select extensions.is(
  (select count(*) from public.espaco_cultural
   where nome_espaco like 'rls-test-%'
     and (ativo is distinct from true or status_moderacao is distinct from 'APROVADO')),
  0::bigint,
  'authenticated nao ve espacos pendentes, rejeitados ou inativos, mesmo verificados'
);
select extensions.is(
  (select count(*) from public.evento where nome_evento like 'rls-test-%'),
  1::bigint,
  'authenticated ve somente eventos ativos e aprovados'
);
select extensions.is(
  (select count(*) from public.evento
   where nome_evento like 'rls-test-%'
     and (ativo is distinct from true or status_moderacao is distinct from 'APROVADO')),
  0::bigint,
  'authenticated nao ve eventos pendentes, rejeitados ou inativos, mesmo verificados'
);
select extensions.is(
  (select count(*) from public.evento_espaco_cultural vinculo
   join public.evento evento using (id_evento)
   join public.espaco_cultural espaco using (id_espaco_cultural)
   where evento.nome_evento like 'rls-test-%' or espaco.nome_espaco like 'rls-test-%'),
  1::bigint,
  'authenticated ve somente vinculos entre evento e espaco ativos e aprovados'
);
select extensions.is(
  (select count(*) from public.evento_espaco_cultural vinculo
   join public.evento evento using (id_evento)
   join public.espaco_cultural espaco using (id_espaco_cultural)
   where (evento.nome_evento like 'rls-test-%' or espaco.nome_espaco like 'rls-test-%')
     and (evento.ativo is distinct from true
       or evento.status_moderacao is distinct from 'APROVADO'
       or espaco.ativo is distinct from true
       or espaco.status_moderacao is distinct from 'APROVADO')),
  0::bigint,
  'authenticated nao ve vinculos com evento ou espaco pendente, rejeitado ou inativo'
);

reset role;
select * from extensions.finish();
rollback;
