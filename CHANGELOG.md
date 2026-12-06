# Changelog

## [Unreleased]

### Features
- **spec:** formalizar `.gost/profile.toml` como SSOT na GOST `3.1.0`, publicar `site/3.1.0/` e arquivar `3.0.0` (closes #48)

### Documentation
- **docs:** migrar specs efemeras de `docs/specs/` para a forja e purgar diretorio conforme `GOSPLAN-005` (closes #49)
- **spec:** adicionar campo valid_since ao contrato upgrade.md (closes #42)
- **spec:** principio do encadeamento linear de migracao e contrato upgrade.md (closes #41)
- **spec:** formalizar papeis abstratos de cd e fronteira (closes #40)
- **spec:** atualizar papéis abstratos e expurgar nomes de ferramentas (closes #39)

### Fixes
- **ci:** delegar deploy do site ao Kombinat via Generic Packages (`cccp package upload site`) (closes #47)
- **rules:** purgar fallback para GOSTVER na regra GOST-001 impondo fail-fast (closes #43)
- **rules:** atualizar GOST-001 para validar .rules/profile.toml (closes #38)

### Features
- **spec:** normatizar fail-fast, unicidade de interface e tickets atomicos (closes #44)
- **spec:** sanear catálogo de regras fundamentais GOST 3.0 com 5 axiomas (closes #37)
- **spec:** formalizar escopo post-build e 4 arquétipos de aplicação (closes #36)
- **spec:** formalizar taxonomia de escopos de regras (commit-msg, project, pre-push) (closes #35)

### Documentation
- **rules:** documentar casos praticos de erro e solucao para o catalogo base (closes #34)
- **rules:** formalizar padrao rules.toml tridigital e runtime lua com interface gost (closes #33)
- **spec:** normatizar camada fundamental gost v3.0.0 com hierarquia e frontmatter (closes #32)
- **spec:** normatizar arquitetura produtor-curador e principio de retencao de artefatos (closes #31)

## [2.0.0] - 2026-10-26

### Features
- **spec:** elevar norma base para v2.0.0 com desacoplamento de infraestrutura pessoal (closes #29)
- **spec:** formalizar o Maestro de Governança como Ponto Único de Entrada e vocabulário de agentes de IA (ref #29)
- **spec:** instituir Laudo Textual de Resolução na Fase 9, inferência de fase e fast-tracks para docs e chore (ref #29)
- **spec:** delegar conferência de cobertura de testes exclusivamente para esteira remota e limitar mutação ao diff (ref #29)
- **spec:** estabelecer manifesto SSOT .gost/metadata.json, banners minimalistas Open Graph e regra GOST-26 (ref #29)
- **spec:** estabelecer pureza de domínio com regra GOST-27 (zero I/O no core) e in-memory fakes obrigatórios (ref #29)
- **spec:** atualizar matriz determinística rules.json v2.0.0 e protocolo formal de waivers auditados (ref #29)
- **spec:** adicionar especificações canônicas para Go 1.22+ e Python 3.12+ e atualizar especificações de linguagem (ref #29)

## [1.6.0] - 2026-10-22

### Features
- **spec:** padronizar metadados e taxonomia de projetos (closes #24)
- **spec:** implementar profile border e regra GOST-25 (closes #26, #27)
- **rust:** padronizar profile.release e crt-static musl (closes #28)

### Testing
- **spec:** testes de conformidade para emenda v1.6.0 (ref #27)

### Maintenance
- **version:** sincronizar VERSION para 1.6.0-dev.7+20261022.19ddec1
- **release:** consolidar release e cache da norma (closes #27)
- **release:** bump de versao para GOST v1.6.0 (closes #25)

## [1.6.0] - 2026-10-22

### Features
- **spec:** implementar emenda GOST v1.6.0 com profile de fronteira gost-profile-border e regra GOST-25 (closes #26, closes #27)
- **spec:** padronizar taxonomia e metadados de projetos com regra GOST-26 (closes #24)
- **rust:** padronizar perfil profile.release e linking estatico crt-static musl (closes #28)

### Documentation
- **copy:** reescrever descricoes do catalog.json eliminando jargoes tecnicos e preservando anti-design (closes #25)
- **profiles:** adicionar documentacao canônica de profiles/border.md

### Testing
- **conformance:** expandir suite deterministica cobrindo regras GOST-25, GOST-26, Rust e sanitizacao

---

## [1.5.0] - 2026-10-19

### Features
- implement esteira build and banca distribution rules (ref #25)
- **site:** publish raw SPEC.md to site root for cccp assemble
- **spec:** formalizar heranca de perfis com extends (closes #22)
- **spec:** governanca local de branches e commits fase 7 (closes #21)
- **spec:** padronizar closes, trava merge e containers (closes #20)

### Refactoring
- align english spec with pipeline build norm (ref #25)

### Documentation
- finalize docs and changelog (closes #25)
- specify esteira compilation and banca distribution (ref #25)
- **norma:** specify site_type and cascading rules merge (closes #23)

### Testing
- eliminate surviving mutants in spec validation (ref #25)
- add failing check for esteira build and banca rules (ref #25)

### Maintenance
- **gostver:** bump GOST_VERSION to 1.5.0 (ref #25)
- **version:** sincronizar VERSION para 1.5.0-dev.13+20261019.1d8cf3f
- **scripts:** enforce Kollontai profile in conform and init

## [1.5.0] - 2026-10-19

### Features
- implement esteira build and banca distribution rules (ref #25)
- **site:** publish raw SPEC.md to site root for cccp assemble
- **spec:** formalizar heranca de perfis com extends (closes #22)
- **spec:** governanca local de branches e commits fase 7 (closes #21)
- **spec:** padronizar closes, trava merge e containers (closes #20)

### Refactoring
- align english spec with pipeline build norm (ref #25)

### Documentation
- finalize docs and changelog (closes #25)
- specify esteira compilation and banca distribution (ref #25)
- **norma:** specify site_type and cascading rules merge (closes #23)

### Testing
- eliminate surviving mutants in spec validation (ref #25)
- add failing check for esteira build and banca rules (ref #25)

### Maintenance
- **gostver:** bump GOST_VERSION to 1.5.0 (ref #25)
- **version:** sincronizar VERSION para 1.5.0-dev.13+20261019.1d8cf3f
- **scripts:** enforce Kollontai profile in conform and init

## [Unreleased]

### Features
- **rules:** sanear taxonomia de escopos de regras (commit-msg, project, pre-push) (closes #35)

### Features
  - (spec) formalizar compilação soberana exclusiva na esteira e proibir builds de release locais (closes #25)
  - (spec) desacoplar act do pre-push ordinário e posicioná-lo exclusivamente como gate de pré-tag (closes #25)
  - (spec) instituir a Banca como distribuidora oficial soberana com teto de 5 stables e 10 nightlies (closes #25)
  - (spec) formalizar herança em cascata de perfis com diretiva extends e precedência (closes #22)
  - (spec) governança local-first de branches e proibição de push sem exceção multidev (closes #21)
  - (spec) matriz canônica de commits por fase no ciclo GOST DD-TDD (closes #21)
  - (spec) regras estritas e ordem de commits atômicos duplos na fase 7 de mutação (closes #21)
  - (spec) padronizar tag canônica (closes #id), trava de merge e soberania do cccp (closes #20)
  - (spec) determinar containerização mandatória OCI e deploy exclusivo via CI/CD (closes #20)

## [v1.4.0] - 2026-10-07

### Features
  - (spec) aceitar verbos resolves e fixes na regra GOST-04-TICKETS-COMMITS (closes #16)
  - (spec) atualizar especificações de linguagens php, shell e javascript para estado da arte
  - (docs) atualizar link canônico para o perfil kollontai em kollontai.2lp.in

## [v1.3.0] - 2026-10-06

### Features
  - (spec) canonizar o rodapé canônico em duas linhas (afirmação identitária transfeminista e metadados de soberania/licença)
  - (spec) formalizar política canônica de armazenamento de artefatos em Object Storage (Cloudflare R2) e proibição de bloat na forja Git
  - (spec) estabelecer higiene de branches de deploy (Codeberg/GitHub Pages) com árvores órfãs de commit único e force push
  - (scripts) atualizar gost-conform.sh para validar e injetar o rodapé canônico em site/index.html
  - (ci) atualizar pipeline de CI para deploy em Codeberg Pages via worktree órfã e force push sem acúmulo de histórico

## [v1.2.0] - 2026-10-06

### Features
  - (spec) canonizar o ciclo de desenvolvimento DD-TDD em 9 fases sequenciais e cláusulas pétreas (closes #18)
  - (meta) gerar card oficial de opengraph e banner social (closes #17)
  - (scripts) criar scripts de inicializacao e adequacao dos repositorios (closes #15)
  - (governance) definir regras para agentes de IA e template de issue com checklist das 9 fases

## Previous Releases

### [v1.1.0]

### Features
  - (legal) definir politica de licencas modular por perfil de repositorio (closes #13)

### [v1.0.0]

### Features
  - initial project setup and GOST 1.0 specification

