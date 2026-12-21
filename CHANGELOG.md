# Changelog

## [1.7.2] - 2026-12-21

### Documentation
- bump canonico no 4.1: ator e a esteira do repo, ERR_BUMP_PUSH (closes #89 - ph9)
- **norma:** bump canonico no 4.1: ator e a esteira do repo, ERR_BUMP_PUSH (ref #89 - ph3)
- emenda ao ponto 2 do 4.1: versionCode sobre o historico de publicacao (closes #101 - ph9)
- **norma:** emenda ao ponto 2 do 4.1: versionCode sobre o historico de publicacao (ref #101 - ph3)
- versao de app e APK e a versao canonica: identidade no 4.1 (closes #87 - ph9)
- versao de app e APK e a versao canonica: carimbo unico no 4.1 (ref #87 - ph3)
- excecao chore em repo com branch protection: rota branch curta e PR (closes #85 - ph9)
- excecao chore em repo com branch protection: rota branch curta e PR sem ticket (ref #85 - ph3)

### Maintenance
- cascata de versões — GOST 3.3.0 (elo GOST do lumen/gost#106)' (#107) from chore/106-cascata-de-versoes-gost-3-3-0-emendas-4-1-dos-101-89-cadeia-gost-gosplan-kollontai-lilya into main
- atualizar testes de versao para GOST 3.3.0 (ref #106 - ph8)
- cascata de versoes: GOST 3.3.0 com snapshot site/3.3.0 e UPGRADE.md encadeado (ref #106)
- bump canonico no 4.1: ator e a esteira do repo, ERR_BUMP_PUSH (closes #89)' (#105) from docs/89-bump-de-versao-canonico-ator-e-a-esteira-do-repo-err-bump-push-barulhento-e-publicac into main
- emenda ao ponto 2 do 4.1: versionCode sobre o historico de publicacao (closes #101)' (#104) from docs/101-emenda-ao-ponto-2-do-4-1-versioncode-monotonico-sobre-o-histo into main
- espelho de checks no GitHub para o repo da norma (ref #101)
- versao de app e APK e a versao canonica (closes #87)' (#88) from docs/87-versao-de-app-e-apk-e-a-versao-canonica into main
- excecao chore em repo com branch protection (closes #85)' (#86) from docs/85-excecao-chore-em-repo-com-branch-protection into main
- remontar .gost/GOST.md compilado na cadeia nova (fecha o resíduo do #67, ref #55)' (#84) from chore/gost55-remontar-gost-compilado into main
- remontar .gost/GOST.md na cadeia 3.2.0/1.2.0/2.4.0/2.4.0 via cccp profile assemble; catalogo .gost/rules.toml mantido na propria camada (ref lumen/gost#55)
- declarar .gost/profile.toml pinando Lilya 2.4.0 (ref lumen/gost#55)

## [Unreleased]

### Documentation
- **spec:** cascata de versões — GOST 3.3.0: emendas do §4.1 publicadas (versionCode monotônico, gost#101; bump canônico com ERR_BUMP_PUSH, gost#89), snapshot `site/3.3.0`, `UPGRADE.md` encadeado (`replaces` 3.2.0, `valid_since` 3.0.0) (ref #106)
- **spec:** exceção chore da cláusula 7 do §5.1 ajustada para repos com branch protection — rota branch curta + PR sem ticket e merge pela forja; fronteira com a cláusula 10 atualizada (closes #85)
- **spec:** identidade de versão dos artefatos distribuídos no §4.1 — versão de app e APK é a versão canônica: carimbo único, `versionCode` derivado e monotônico, proibida republicação de conteúdo diferente sob a mesma versão e conferência artefato × `VERSION` na CI (closes #87)
- **spec:** emenda ao ponto 2 do §4.1 — `versionCode` monotônico sobre todo o histórico de publicação do pacote: contagem total de commits da `main`, sem zerar em tag estável e sem offset de transição; adoção em pacote com código histórico maior exige reinstalação manual uma única vez (closes #101)
- **spec:** bump de versão canônico no §4.1 — o ator é a esteira do próprio repositório (branch curta + PR sem ticket + auto-merge nativo da forja no head exato), anti-laço sem `[skip ci]` manual, `ERR_BUMP_PUSH` barulhento e a conferência artefato × `VERSION` barrando a publicação (closes #89)

## [1.7.1] - 2026-12-16

### Bug Fixes
- higiene de terminologia na secao de crates (ref #63 - ph8)

### Documentation
- **spec:** cascata de versões — GOST 3.3.0: emendas do §4.1 publicadas (versionCode monotônico, gost#101; bump canônico com ERR_BUMP_PUSH, gost#89), snapshot `site/3.3.0`, `UPGRADE.md` encadeado (`replaces` 3.2.0, `valid_since` 3.0.0) (ref #106)
- criterios e ordem normativa do dia zero (closes #59 - ph9)
- criterios e ordem normativa de criacao de repo novo dia zero (ref #59 - ph3)
- camada de artefatos compilados no novo fluxo (closes #66 - ph9)
- camada de artefatos compilados no novo fluxo (ref #66 - ph3)
- pacotes publicos sem auth e imagens de ci fora do registro local (closes #65 - ph9)
- pacotes publicos sem auth e imagens de ci fora do registro local (ref #65 - ph3)
- convencao de nomes de crates no crates.io prefixo gost- (closes #64 - ph9)
- convencao de nomes de crates no crates.io prefixo gost- (ref #64 - ph3)
- publicacao dupla de crates e descomissionamento do crates.2lp.in (closes #63 - ph9)
- publicacao dupla de crates e descomissionamento do crates.2lp.in (ref #63 - ph3)
- ci de checks fora da forja e ci.yml nos dois caminhos (closes #62 - ph9)
- ci de checks fora da forja e ci.yml nos dois caminhos (ref #62 - ph3)
- publicacao dos repos normativos somente por tag (closes #57 - ph9)
- publicacao dos repos normativos somente por tag (ref #57 - ph3)
- merge exclusivo da forja na norma de fluxo (closes #67 - ph9)
- merge exclusivo da forja na norma de fluxo (ref #67 - ph3)
- waiver exige referencia ao ticket que dispensou (closes #60 - ph9)
- waiver exige referencia ao ticket que dispensou (ref #60 - ph3)
- detalhar epicos branches permanentes e tickets secundarios (closes #56 - ph9)
- detalhar epicos branches permanentes e tickets secundarios (ref #56 - ph3)
- arquetipos por porte yoju honju e daikaju com criterios (closes #54 - ph9)
- arquetipos por porte yoju honju e daikaju com criterios (ref #54 - ph3)
- diretriz de severidades em camadas para as regras (closes #53 - ph9)
- diretriz de severidades em camadas para as regras (ref #53 - ph3)
- fase 7 obrigatoria para fix e dominio e prova de vermelho (closes #52 - ph9)
- fase 7 obrigatoria para fix e dominio e prova de vermelho (ref #52 - ph3)
- formalizar a excecao chore/ci/build na clausula 7 (closes #51 - ph9)
- formalizar a excecao chore/ci/build na clausula 7 (ref #51 - ph3)
- definicoes formais dos tipos de ticket (closes #58 - ph9)
- definicoes formais dos tipos de ticket (ref #58 - ph3)

### Maintenance
- cascata de versões — GOST 3.2.0 (elo GOST do lumen/gost#55)' (#83) from chore/55-cascata-de-versoes-da-revisao-2026-12-com-upgrade-md-encadeado into main
- atualizar testes de versao para GOST 3.2.0 (ref #55 - ph8)
- cascata de versoes: GOST 3.2.0 com snapshot site/3.2.0 e UPGRADE.md encadeado (ref #55)
- critérios e ordem normativa de criação de repo novo — Dia Zero (closes #59)' (#82) from docs/59-criterios-e-ordem-normativa-de-criacao-de-repo-novo-dia-zero into main
- camada de artefatos compilados (closes #66)' (#81) from docs/66-camada-de-artefatos-compilados-no-novo-fluxo-actions-compila-release-no-github-kombinat-redistribui into main
- pacotes públicos e imagens no GHCR (closes #65)' (#80) from docs/65-pacotes-publicos-sem-auth-e-imagens-de-ci-fora-do-registro-local into main
- convenção de nomes no crates.io, prefixo gost- (closes #64)' (#79) from docs/64-convencao-de-nomes-de-crates-no-crates-io-prefixo-gost into main
- publicação dupla de crates (closes #63)' (#78) from docs/63-publicacao-dupla-de-crates-e-descomissionamento-do-crates-2lp-in into main
- checks fora, publica em casa (closes #62)' (#77) from docs/62-ci-de-checks-fora-da-forja-e-ci-yml-nos-dois-caminhos-forgejo-e-github into main
- publicação dos normativos somente por tag (closes #57)' (#76) from docs/57-publicacao-dos-repos-normativos-somente-por-tag-ou-edic into main
- merge exclusivo da forja (closes #67)' (#75) from docs/67-merge-exclusivo-da-forja-na-norma-de-fluxo into main
- waiver (§14.2) exige referência ao ticket; agente proibido (closes #60)' (#74) from docs/60-waiver-14-2-exige-referencia-ao-ticket-que-dispensou-agente-proibido into main
- detalhar épicos, branches permanentes e secundários (closes #56)' (#73) from docs/56-detalhar-epicos-branches-permanentes-e-tickets-secunda into main
- arquétipos por porte Yoju, Honju e Daikaju (closes #54)' (#72) from docs/54-arquetipos-por-porte-yoju-honju-e-daikaju-com-crite into main
- diretriz de severidades em camadas (closes #53)' (#71) from docs/53-diretriz-de-severidades-em-camadas-para-as-regras into main
- fase 7 obrigatória para fix e domínio, prova de vermelho (closes #52)' (#70) from docs/52-fase-7-obrigatoria-para-fix-e-dominio-e-prova-de-vermelho-como-porta into main
- formalizar a exceção chore/ci/build na cláusula 7 (closes #51)' (#69) from docs/51-formalizar-a-excecao-chore-na-clausula-de-commit-direto-5-1 into main
- definições formais dos tipos de ticket (closes #58)' (#68) from docs/58-definicoes-formais-dos-tipos-de-ticket-atomico-agregador-secunda into main

## [Unreleased]

### Documentation
- **spec:** cascata de versões — GOST 3.3.0: emendas do §4.1 publicadas (versionCode monotônico, gost#101; bump canônico com ERR_BUMP_PUSH, gost#89), snapshot `site/3.3.0`, `UPGRADE.md` encadeado (`replaces` 3.2.0, `valid_since` 3.0.0) (ref #106)
- **spec:** cascata de versões da revisão 2026-12 — GOST 3.2.0: snapshot `site/3.2.0`, `UPGRADE.md` encadeado (`replaces` 3.1.0, `valid_since` 3.0.0) e pins de versão atualizados (closes #55)
- **spec:** Dia Zero normativo — critérios de repo próprio, ordem em 3 passos, execução pelo gossnab new com verificação do ticket de inauguração e conteúdo mínimo do ticket #1 (nova §5.5) (closes #59)
- **spec:** camada de artefatos compilados (Actions compila, release no GitHub, Kombinat redistribui) na nova §10.8 (closes #66)
- **spec:** pacotes públicos com leitura anônima e imagens gost-ci no GHCR na nova §10.7 (closes #65)
- **spec:** convenção de nomes públicos no crates.io (prefixo gost-, pacote × binário) na nova §10.6.1 (closes #64)
- **spec:** publicação dupla de crates (dev na Gambi, estável via tag no crates.io, prerelease só em casa) e descomissionamento do crates.2lp.in na nova §10.6 (closes #63)
- **spec:** checks fora, publica em casa — ci.yml nos dois caminhos, .github só de checks com guarda de server_url e publicação pelos serviços de casa (§10.1) (closes #62)
- **spec:** publicação dos repos normativos somente por tag v* (opção A) na nova §10.5 e gatilho do deploy-site virado nos 4 repos (closes #57)
- **spec:** merge exclusivo da forja como cláusula 10 do §5.1, fronteira com a exceção de commit direto e varredura de resíduos (closes #67)
- **spec:** §14.2 reescrito — waiver só vale com referência ao ticket e motivo; sem referência é inexistente; agente de IA proibido de criar/editar waiver (closes #60)
- **spec:** cláusula 9 do §5.1 e §5.2 detalhados (anatomia e ciclo de vida de macros, branches permanentes, secundários) (closes #56)
- **spec:** arquétipos por porte Yoju/Honju/Daikaju com teste mecânico de enquadramento e tabela de exigências na nova §2.6 (closes #54)
- **spec:** diretriz de severidades em camadas (error estrutural, warn de forma, promoção em auditoria periódica) na nova §17 (closes #53)
- **spec:** fase 7 obrigatória para fix e domínio e portão de prova de vermelho na fase 4 (closes #52)
- **spec:** exceção delimitada de commit direto na main para chore/ci/build sem código na cláusula 7 do §5.1 (closes #51)
- **spec:** definições formais dos tipos de ticket (atômico, agregador, secundário, épico e branch permanente) na nova §5.4 da SPEC (closes #58)

## [1.7.0] - 2026-12-15

### Features
- formalizar profile.toml e publicar GOST 3.1.0 (closes #48 - ph9)
- **spec:** migrar GOST-001 e site para 3.1.0 (ref #48 - ph5)
- normatizar fail-fast e tickets atomicos (closes #44 - ph9)
- quality gate aprovado para novos principios (ref #44 - ph8)
- testes de mutacao para governanca fail-fast (ref #44 - ph7)
- sincronizar portal publico site/SPEC.md (ref #44 - ph6)
- incorporar fail-fast, unicidade e atomicidade (ref #44 - ph5)
- red test para governanca fail-fast e tickets (ref #44 - ph4)
- spec de fail-fast, interface e tickets atomicos (ref #44 - ph3)
- incorporar valid_since ao contrato upgrade.md (closes #42 - ph9)
- aprovacao no quality gate (ref #42 - ph8)
- testes de mutacao para campo valid_since (ref #42 - ph7)
- paridade internacional de valid_since em ingles (ref #42 - ph6)
- incorporar valid_since ao contrato upgrade.md (ref #42 - ph5)
- red test para valid_since no contrato upgrade.md (ref #42 - ph4)
- spec de valid_since no contrato upgrade.md (ref #42 - ph3)
- principio de encadeamento e contrato upgrade.md (closes #41 - ph9)
- aprovacao no quality gate (ref #41 - ph8)
- testes de mutacao para contrato upgrade.md (ref #41 - ph7)
- paridade internacional no contrato upgrade (ref #41 - ph6)
- positivar principio de encadeamento e upgrade.md (ref #41 - ph5)
- red test para contrato upgrade.md e encadeamento (ref #41 - ph4)
- spec de encadeamento linear de migracao upgrade (ref #41 - ph3)
- **rules:** implementar RULES-PROFILE-REQUIRED (ref #38 - ph5)
- formalizar post-build e 4 arquétipos no spec (closes #36 - ph9)
- testes de mutação para post-build e arquétipos (ref #36 - ph6)
- formalizar post-build e 4 arquétipos no spec (ref #36 - ph5)
- testes para post-build e arquétipos (ref #36 - ph4)
- especificar post-build e 4 arquetipos (ref #36 - ph3)
- taxonomia de escopos de regras (closes #35 - ph9)
- validar escopos de regras no suite de teste (ref #35 - ph4)
- formalizar escopos de regras em SPEC.md (ref #35 - ph3)
- formalizar rules toml e engine lua (closes #33 - ph9)
- **rules:** implementar rules toml e catalogo pt-br (ref #33 - ph5)
- normatizar camada fundamental gost v3 (closes #32 - ph9)
- **spec:** formalizar frontmatter e hierarquia (ref #32 - ph5)

### Bug Fixes
- purgar fallback para gostver na regra gost-001 (closes #43 - ph9)
- quality gate aprovado para purga de gostver (ref #43 - ph8)
- teste de mutacao contra reintroducao de gostver (ref #43 - ph7)
- refatorar assercoes de pureza em gost-001 (ref #43 - ph6)
- purgar fallback para gostver na regra gost-001 (ref #43 - ph5)
- red test para purga de gostver em gost-001 (ref #43 - ph4)
- spec de purga do fallback gostver em gost-001 (ref #43 - ph3)
- atualizar GOST-001 para .rules/profile.toml (closes #38 - ph9)
- **ci:** remover deploy para codeberg pages (ref #37)

### Refactoring
- delegar deploy do site ao kombinat (closes #47 - ph9)
- especificar delegacao de site ao kombinat (ref #47 - ph3)
- purga de elementos obsoletos no gost (closes #46 - ph9)
- sanear 5 regras fundamentais GOST (closes #37 - ph9)
- implementar 5 axiomas fundamentais (ref #37 - ph5)
- especificar 5 regras fundamentais GOST 3.0 (ref #37 - ph3)

### Documentation
- **spec:** cascata de versões — GOST 3.3.0: emendas do §4.1 publicadas (versionCode monotônico, gost#101; bump canônico com ERR_BUMP_PUSH, gost#89), snapshot `site/3.3.0`, `UPGRADE.md` encadeado (`replaces` 3.2.0, `valid_since` 3.0.0) (ref #106)
- **spec:** formalizar .gost/profile.toml na GOST 3.1.0 (ref #48 - ph3)
- formalizar papeis abstratos de cd e fronteira (closes #40 - ph9)
- atualizar papeis abstratos na norma (closes #39 - ph9)
- **rules:** especificar atualizacao da regra GOST-001 (ref #38 - ph3)
- documentar casos de erro das regras (closes #34 - ph9)
- **rules:** documentar casos praticos de erro e solucao (ref #34 - ph5)
- **rules:** especificacao da documentacao de regras (ref #34 - ph3)
- **rules:** especificacao de rules toml e engine lua (ref #33 - ph3)
- **spec:** especificacao da metanorma gost v3 (ref #32 - ph3)
- normatizar produtor-curador e retencao (closes #31 - ph9)
- **spec:** normatizar produtor-curador e retencao (ref #31)
- finalize GOST 2.0.0 specification (closes #29)
- specify GOST 2.0.0 normative baseline (ref #29 - ph3)
- **changelog:** registrar remocao de deploy no codeberg (ref #37)
- **spec:** documentar remocao de deploy no codeberg (ref #37)

### Testing
- **spec:** testes red de GOST 3.1.0 e site versionado (ref #48 - ph4)
- **rules:** validar mutantes de .rules/profile.toml (ref #38 - ph7)
- **rules:** exigir RULES-PROFILE-REQUIRED e .rules (ref #38 - ph4)
- adicionar mutante de teto dos 5 axiomas (ref #37 - ph6)
- definir testes para os 5 axiomas fundamentais (ref #37 - ph4)
- **rules:** testes da documentacao de regras (ref #34 - ph4)
- **rules:** testes do padrao rules toml e locales (ref #33 - ph4)
- **spec:** testes da metanorma fundamental gost v3 (ref #32 - ph4)
- **spec:** verificar produtor-curador e retencao (ref #31)
- validar conformidade da norma GOST v2.0.0 (ref #29 - ph5)
- **mutation:** validar deteccao de deploy invalido no ci (ref #37)
- **ci:** adicionar auditoria de deploy no workflow (ref #37)

### Maintenance
- migrar e purgar docs/specs (closes #49 - ph9)
- **docs:** purgar docs/specs migrados para forja (ref #49 - ph5)
- **rules:** validacoes e quality gate aprovados (ref #38 - ph8)
- **version:** sincronizar VERSION para 1.6.1-dev.11+20261027.57de55f
- implement rules.json v2.0.0 and language specs (ref #29 - ph5)
- **version:** sincronizar VERSION para 1.6.1-dev.6+20261024.8d42db6

## [1.7.0] - 2026-12-15

### Features
- formalizar profile.toml e publicar GOST 3.1.0 (closes #48 - ph9)
- **spec:** migrar GOST-001 e site para 3.1.0 (ref #48 - ph5)
- normatizar fail-fast e tickets atomicos (closes #44 - ph9)
- quality gate aprovado para novos principios (ref #44 - ph8)
- testes de mutacao para governanca fail-fast (ref #44 - ph7)
- sincronizar portal publico site/SPEC.md (ref #44 - ph6)
- incorporar fail-fast, unicidade e atomicidade (ref #44 - ph5)
- red test para governanca fail-fast e tickets (ref #44 - ph4)
- spec de fail-fast, interface e tickets atomicos (ref #44 - ph3)
- incorporar valid_since ao contrato upgrade.md (closes #42 - ph9)
- aprovacao no quality gate (ref #42 - ph8)
- testes de mutacao para campo valid_since (ref #42 - ph7)
- paridade internacional de valid_since em ingles (ref #42 - ph6)
- incorporar valid_since ao contrato upgrade.md (ref #42 - ph5)
- red test para valid_since no contrato upgrade.md (ref #42 - ph4)
- spec de valid_since no contrato upgrade.md (ref #42 - ph3)
- principio de encadeamento e contrato upgrade.md (closes #41 - ph9)
- aprovacao no quality gate (ref #41 - ph8)
- testes de mutacao para contrato upgrade.md (ref #41 - ph7)
- paridade internacional no contrato upgrade (ref #41 - ph6)
- positivar principio de encadeamento e upgrade.md (ref #41 - ph5)
- red test para contrato upgrade.md e encadeamento (ref #41 - ph4)
- spec de encadeamento linear de migracao upgrade (ref #41 - ph3)
- **rules:** implementar RULES-PROFILE-REQUIRED (ref #38 - ph5)
- formalizar post-build e 4 arquétipos no spec (closes #36 - ph9)
- testes de mutação para post-build e arquétipos (ref #36 - ph6)
- formalizar post-build e 4 arquétipos no spec (ref #36 - ph5)
- testes para post-build e arquétipos (ref #36 - ph4)
- especificar post-build e 4 arquetipos (ref #36 - ph3)
- taxonomia de escopos de regras (closes #35 - ph9)
- validar escopos de regras no suite de teste (ref #35 - ph4)
- formalizar escopos de regras em SPEC.md (ref #35 - ph3)
- formalizar rules toml e engine lua (closes #33 - ph9)
- **rules:** implementar rules toml e catalogo pt-br (ref #33 - ph5)
- normatizar camada fundamental gost v3 (closes #32 - ph9)
- **spec:** formalizar frontmatter e hierarquia (ref #32 - ph5)

### Bug Fixes
- purgar fallback para gostver na regra gost-001 (closes #43 - ph9)
- quality gate aprovado para purga de gostver (ref #43 - ph8)
- teste de mutacao contra reintroducao de gostver (ref #43 - ph7)
- refatorar assercoes de pureza em gost-001 (ref #43 - ph6)
- purgar fallback para gostver na regra gost-001 (ref #43 - ph5)
- red test para purga de gostver em gost-001 (ref #43 - ph4)
- spec de purga do fallback gostver em gost-001 (ref #43 - ph3)
- atualizar GOST-001 para .rules/profile.toml (closes #38 - ph9)
- **ci:** remover deploy para codeberg pages (ref #37)

### Refactoring
- delegar deploy do site ao kombinat (closes #47 - ph9)
- especificar delegacao de site ao kombinat (ref #47 - ph3)
- purga de elementos obsoletos no gost (closes #46 - ph9)
- sanear 5 regras fundamentais GOST (closes #37 - ph9)
- implementar 5 axiomas fundamentais (ref #37 - ph5)
- especificar 5 regras fundamentais GOST 3.0 (ref #37 - ph3)

### Documentation
- **spec:** cascata de versões — GOST 3.3.0: emendas do §4.1 publicadas (versionCode monotônico, gost#101; bump canônico com ERR_BUMP_PUSH, gost#89), snapshot `site/3.3.0`, `UPGRADE.md` encadeado (`replaces` 3.2.0, `valid_since` 3.0.0) (ref #106)
- **spec:** formalizar .gost/profile.toml na GOST 3.1.0 (ref #48 - ph3)
- formalizar papeis abstratos de cd e fronteira (closes #40 - ph9)
- atualizar papeis abstratos na norma (closes #39 - ph9)
- **rules:** especificar atualizacao da regra GOST-001 (ref #38 - ph3)
- documentar casos de erro das regras (closes #34 - ph9)
- **rules:** documentar casos praticos de erro e solucao (ref #34 - ph5)
- **rules:** especificacao da documentacao de regras (ref #34 - ph3)
- **rules:** especificacao de rules toml e engine lua (ref #33 - ph3)
- **spec:** especificacao da metanorma gost v3 (ref #32 - ph3)
- normatizar produtor-curador e retencao (closes #31 - ph9)
- **spec:** normatizar produtor-curador e retencao (ref #31)
- finalize GOST 2.0.0 specification (closes #29)
- specify GOST 2.0.0 normative baseline (ref #29 - ph3)
- **changelog:** registrar remocao de deploy no codeberg (ref #37)
- **spec:** documentar remocao de deploy no codeberg (ref #37)

### Testing
- **spec:** testes red de GOST 3.1.0 e site versionado (ref #48 - ph4)
- **rules:** validar mutantes de .rules/profile.toml (ref #38 - ph7)
- **rules:** exigir RULES-PROFILE-REQUIRED e .rules (ref #38 - ph4)
- adicionar mutante de teto dos 5 axiomas (ref #37 - ph6)
- definir testes para os 5 axiomas fundamentais (ref #37 - ph4)
- **rules:** testes da documentacao de regras (ref #34 - ph4)
- **rules:** testes do padrao rules toml e locales (ref #33 - ph4)
- **spec:** testes da metanorma fundamental gost v3 (ref #32 - ph4)
- **spec:** verificar produtor-curador e retencao (ref #31)
- validar conformidade da norma GOST v2.0.0 (ref #29 - ph5)
- **mutation:** validar deteccao de deploy invalido no ci (ref #37)
- **ci:** adicionar auditoria de deploy no workflow (ref #37)

### Maintenance
- migrar e purgar docs/specs (closes #49 - ph9)
- **docs:** purgar docs/specs migrados para forja (ref #49 - ph5)
- **rules:** validacoes e quality gate aprovados (ref #38 - ph8)
- **version:** sincronizar VERSION para 1.6.1-dev.11+20261027.57de55f
- implement rules.json v2.0.0 and language specs (ref #29 - ph5)
- **version:** sincronizar VERSION para 1.6.1-dev.6+20261024.8d42db6

## [Unreleased]

### Features
- **spec:** formalizar `.gost/profile.toml` como SSOT na GOST `3.1.0`, publicar `site/3.1.0/` e arquivar `3.0.0` (closes #48)

### Documentation
- **spec:** cascata de versões — GOST 3.3.0: emendas do §4.1 publicadas (versionCode monotônico, gost#101; bump canônico com ERR_BUMP_PUSH, gost#89), snapshot `site/3.3.0`, `UPGRADE.md` encadeado (`replaces` 3.2.0, `valid_since` 3.0.0) (ref #106)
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
- **spec:** cascata de versões — GOST 3.3.0: emendas do §4.1 publicadas (versionCode monotônico, gost#101; bump canônico com ERR_BUMP_PUSH, gost#89), snapshot `site/3.3.0`, `UPGRADE.md` encadeado (`replaces` 3.2.0, `valid_since` 3.0.0) (ref #106)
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
- **spec:** cascata de versões — GOST 3.3.0: emendas do §4.1 publicadas (versionCode monotônico, gost#101; bump canônico com ERR_BUMP_PUSH, gost#89), snapshot `site/3.3.0`, `UPGRADE.md` encadeado (`replaces` 3.2.0, `valid_since` 3.0.0) (ref #106)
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
- **spec:** cascata de versões — GOST 3.3.0: emendas do §4.1 publicadas (versionCode monotônico, gost#101; bump canônico com ERR_BUMP_PUSH, gost#89), snapshot `site/3.3.0`, `UPGRADE.md` encadeado (`replaces` 3.2.0, `valid_since` 3.0.0) (ref #106)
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
- **spec:** cascata de versões — GOST 3.3.0: emendas do §4.1 publicadas (versionCode monotônico, gost#101; bump canônico com ERR_BUMP_PUSH, gost#89), snapshot `site/3.3.0`, `UPGRADE.md` encadeado (`replaces` 3.2.0, `valid_since` 3.0.0) (ref #106)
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

