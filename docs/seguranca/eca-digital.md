# ECA Digital — Diretrizes e Plano Futuro

**Versão:** 0.1.0  
**Data:** 2026-11-29  
**Status:** Rascunho para discussão  
**Responsável:** Equipe +Arte

## 1. Objetivo

Registrar como o +Arte pretende avaliar e planejar salvaguardas para crianças e adolescentes, usando os documentos de requisitos existentes como insumo. Este documento descreve trabalho futuro; não declara conformidade jurídica nem funcionalidades já implementadas.

## 2. Escopo

### Inclui

- Estado atual observável no repositório.
- Temas de segurança e requisitos candidatos levantados nos documentos do projeto.
- Etapas futuras, dependências e decisões que precisam de validação.

### Não inclui

- Parecer jurídico ou interpretação definitiva da Lei nº 15.211/2025, da LGPD ou de normas complementares.
- Compromisso de prazo, escopo aprovado ou implementação no MVP atual.
- Especificação técnica definitiva de verificação etária, supervisão parental ou denúncias.

## 3. Referências e ressalvas

Este planejamento foi elaborado a partir dos seguintes documentos locais:

- `Projeto +Arte Curitiba/Engenharia de Software/+Arte_ Curitiba  Em conformidade com o ECA Digital .docx`
- `Projeto +Arte Curitiba/Startup Model - Advanced/ECA - Diretrizes e Requisitos da Plataforma +Arte Curitiba.docx`

Esses arquivos estão no acervo local de referência e não fazem parte deste repositório. Os requisitos e cenários neles descritos são tratados aqui como propostas do projeto. Referências a idades, prazos de resposta, identificação de denunciantes, comunicação a autoridades e controles parentais devem ser conferidas com fontes oficiais e assessoria jurídica antes de serem consideradas obrigações legais ou transformadas em comportamento do produto.

## 4. Estado atual do produto

Com base no código e na documentação versionados:

- O backend oferece consultas públicas `GET` para artistas, bandas, espaços culturais e eventos.
- O backend não possui autenticação de usuários nem rotas de escrita.
- Não há no produto implementado verificação de idade, contas de menores, vínculo com responsável, painel parental, classificação etária, canal específico de denúncia ou modo família.
- O domínio já possui estados de moderação `PENDENTE`, `APROVADO` e `REJEITADO`; as consultas públicas filtram conteúdo ativo e aprovado. Isso não equivale a um fluxo completo de denúncia ou proteção de menores.
- Os documentos de referência incluem interações, comentários e avaliações, mas essas funcionalidades não estão disponíveis na API atual.

Portanto, o estado atual não deve ser apresentado como conformidade implementada com o ECA Digital.

## 5. Diretrizes para o planejamento

1. **Segurança e privacidade desde a concepção:** avaliar riscos a menores antes de adicionar perfis, interação pública ou coleta de dados pessoais.
2. **Minimização de dados:** preferir guardar apenas o resultado estritamente necessário de uma verificação, sem armazenar documentos ou dados excessivos, sujeito à análise jurídica e técnica.
3. **Proteção por padrão:** definir configurações iniciais conservadoras para exposição pública e interação caso o produto passe a atender contas de menores.
4. **Moderação com capacidade operacional:** não prometer prazos ou encaminhamentos automáticos sem equipe, procedimento, cobertura e responsabilidades definidos.
5. **Transparência e prestação de contas:** especificar quais decisões precisam de trilha de auditoria, por quanto tempo e com quais controles de acesso.
6. **Sem perfilamento comercial de menores:** tratar a restrição de uso de dados de menores para publicidade comportamental como princípio de produto a validar e formalizar antes de qualquer monetização.
7. **Sem alegação de conformidade por checklist:** a implementação de recursos isolados não substitui avaliação jurídica, testes e operação contínua.

## 6. Plano futuro proposto

As etapas abaixo são uma sequência de planejamento, não uma promessa de entrega ou cronograma.

### Etapa 0 — Validação de escopo e obrigações

- Identificar público, funcionalidades e fluxos que possam envolver crianças e adolescentes.
- Revisar a legislação vigente e confirmar quais requisitos se aplicam ao produto e em quais condições.
- Resolver as questões abertas da seção 7 com assessoria jurídica, produto e responsáveis por moderação.
- Registrar decisões, riscos, responsáveis operacionais e critérios de aceite antes de aprovar implementação.

**Saída esperada:** matriz rastreável entre obrigação validada, risco, requisito de produto e evidência de teste.

### Etapa 1 — Fundamentos de segurança e privacidade

- Definir dados pessoais coletados, finalidade, base legal a validar, retenção, exclusão e controle de acesso.
- Elaborar modelo de ameaças e avaliação de impacto proporcional aos fluxos aprovados.
- Definir política de conteúdo, classificação e revisão humana, incluindo canal de contato e escalonamento.
- Planejar controles técnicos de autenticação, autorização, auditoria e proteção de dados antes de habilitar escrita pública.

**Dependência:** decisões aprovadas na Etapa 0.

### Etapa 2 — Experiência e salvaguardas adequadas à idade

- Avaliar se a classificação etária é necessária para cada tipo de conteúdo cultural e definir critérios consistentes.
- Projetar uma experiência familiar/adequada à idade, incluindo apresentação clara de avisos e configurações de privacidade.
- Avaliar métodos de aferição etária que minimizem dados e riscos; não escolher fornecedor nem coletar documentos antes da análise de necessidade, proporcionalidade e segurança.

**Dependência:** política de idade, conteúdo e dados aprovada.

### Etapa 3 — Contas, responsáveis e interações

- Considerar vínculo com responsável e controles parentais somente após definir autenticação, autorização, consentimentos, recuperação de conta e suporte.
- Definir quais interações podem ser habilitadas, bloqueadas ou submetidas a revisão, com fluxos compreensíveis para jovens e responsáveis.
- Especificar limites de acesso aos dados de atividade; não presumir que um histórico detalhado de navegação deva ser coletado ou exposto.

**Dependência:** Etapa 2 e revisão de privacidade e segurança.

### Etapa 4 — Denúncia, resposta e transparência

- Definir categorias de denúncia, triagem, prioridade, prazos operacionais, evidências, preservação e escalonamento.
- Estabelecer critérios revisados por profissionais para eventual comunicação a autoridades competentes.
- Criar trilha de auditoria com acesso restrito, retenção definida e processo de revisão.
- Publicar informações de transparência apenas quando houver processo, dados confiáveis e validação jurídica.

**Dependência:** equipe responsável, procedimento aprovado e capacidade operacional demonstrada.

## 7. Decisões em aberto

Os documentos de referência sugerem os itens abaixo, que não devem ser tratados como decisões aprovadas:

- Faixas etárias e método de confirmação de idade, inclusive a referência a menores de 16 anos.
- Se e como uma conta de menor deve ser vinculada a um responsável.
- Quais categorias de classificação etária se aplicam a eventos, espaços, artistas ou outros conteúdos.
- Se denúncias exigem identificação, quais opções de confidencialidade existem e como evitar exposição do denunciante.
- Prazo de atendimento de denúncias e condições para contato com autoridades; o prazo de 24 horas e o encaminhamento automático citados nos documentos precisam de validação.
- Quais dados de uso, se algum, podem ser vistos por responsáveis e por quanto tempo.
- Quais interações exigem revisão ou consentimento e como tratar solicitações não respondidas.
- Responsáveis, horários de cobertura e contingência para moderação e incidentes.

Cada decisão deve ser registrada em Issue ou ADR antes de orientar código, schema, fornecedor ou interface.

## 8. Critérios de entrada para implementação

Uma iniciativa técnica relacionada a este tema só deve ser priorizada após:

- revisão jurídica documentada dos requisitos aplicáveis;
- escopo, atores, dados e fluxos aprovados por produto;
- responsável operacional e processo de suporte/moderação definidos;
- análise de privacidade e ameaças revisada;
- critérios verificáveis de aceitação, testes e plano de resposta a incidentes;
- aprovação do trabalho pelo fluxo de Issues e Pull Requests do projeto.

## 9. Referências

- Documentos de requisitos do projeto listados na seção 3.
- Código versionado do backend: controllers, serviços e entidades em `back/src/main/java/br/com/maisarte/backend/`.
- Migrations versionadas em `back/supabase/migrations/`, consideradas referência do schema planejado; sua presença não comprova que tenham sido aplicadas a qualquer ambiente.

## 10. Histórico de versões

| Versão | Data       | Autor        | Mudanças                                                                   |
| ------ | ---------- | ------------ | -------------------------------------------------------------------------- |
| 0.1.0  | 2026-11-29 | Equipe +Arte | Registro inicial do estado atual e de um plano futuro sujeito a validação. |
