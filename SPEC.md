---
standard: "gost"
tier: "fundamental"
version: "3.2.0"
locale: "pt-br"
authority: "Standards Committee"
published_at: "2026-12-16"
---

# GOST — Metanorma Fundamental para Repositórios Abertos
**Versão da Norma:** `3.2.0`  
**Status:** Oficial / Metanorma Fundamental  
**Referência:** ГОСТ (Государственный Стандарт / General Open Source Standard)

---

## 1. Escopo e Propósito

Esta especificação define a **Metanorma Fundamental** do ecossistema, estabelecendo a teoria geral das normas, a hierarquia de camadas, a gramática de requisitos, a anatomia documental canônica e as garantias de governança e integridade aplicáveis universalmente a repositórios de software aberto.

A GOST opera sob o princípio da neutralidade tecnológica perene: ela positiva as regras de validade, delegação e controle sem vincular-se a ferramentas utilitárias efêmeras ou tecnologias particulares.

As palavras-chave **DEVE** (*MUST*), **NÃO DEVE** (*MUST NOT*), **DEVERIA** (*SHOULD*), **NÃO DEVERIA** (*SHOULD NOT*) e **PODE** (*MAY*) neste documento devem ser interpretadas conforme descrito na [RFC 2119](https://datatracker.ietf.org/doc/html/rfc2119).

---

## 2. Teoria Geral das Normas e Hierarquia em Quatro Camadas

O ordenamento regulatório do ecossistema estrutura-se em quatro esferas subordinadas e interdependentes:

1. **Camada Fundamental (`tier: fundamental`):**
   - Papel constitucional e meta-regulatório do ecossistema (GOST).
   - Estabelece as regras sobre a criação, vigência, formato, tipicidade e controle de todas as normas subordinadas.
2. **Camada Estratégica (`tier: strategic`):**
   - Define o planejamento plurianual, filosofia de desenvolvimento, autonomia popular e metodologia de ciclo de vida (ex.: ciclo DD-TDD de 9 fases e protocolo do Dia Zero).
3. **Camada Tática (`tier: tactical`):**
   - Fixa as toolchains homologadas de engenharia, interfaces de interoperabilidade e contratos universais de CLI.
4. **Camada Operacional (`tier: operational`):**
   - Determina a infraestrutura concreta, topologia de storage, cotas de retenção, esteiras de deploy e serviços de suprimento/estado.
5. **Autonomia Local (`tier: local`):**
   - Regras e especificações customizadas do próprio repositório (`CUSTOM.md` e `custom-rules.toml`), respeitando os limites da hierarquia superior.

### 2.1 Princípio da Tríade Normativa Fechada
* Todo projeto regulado vincula-se formalmente a uma tríade imutável de normas: `Operacional X.Y.Z -> Tática A.B.C -> Estratégica D.E.F -> Fundamental G.H.I`.
* É vedada a vinculação a versões instáveis (`-dev.XX`), tags flutuantes (`latest`) ou o uso do prefixo `v` nas declarações de versão.
* A alteração de uma norma superior exige a emissão de nova versão imutável nas normas inferiores correspondentes, garantindo determinismo histórico e auditabilidade perene.

### 2.2 Princípio do Encadeamento Linear de Migração (Contrato UPGRADE.md)
* Toda versão imutável de norma ou perfil (`tier: fundamental`, `strategic`, `tactical` ou `operational`) DEVE publicar o artefato canônico `UPGRADE.md` em sua raiz pública versionada (`{base_url}/{version}/UPGRADE.md`).
* O artefato DEVE conter Frontmatter YAML estrito declarando:
  - `standard`: identificador único da norma ou perfil (ex.: `gost`, `lilya`, `kollontai`).
  - `tier`: camada da hierarquia normativa.
  - `version`: versão semântica imutável da release atual.
  - `replaces`: versão imediatamente anterior substituída (elo da cadeia linear).
  - `valid_since`: versão mínima suportada para início da trilha contínua de migração.
  - `breaking`: booleano indicando presença de quebras contratuais.
* A evolução normativa forma um grafo acíclico estritamente linear de sucessão. É vedada a emissão de versão sem declarar explicitamente o elo anterior (`replaces`), ressalvada a versão primordial (`0.1.0` ou `1.0.0` com `replaces: null`).
* O corpo do `UPGRADE.md` DEVE estruturar o delta de transição em quatro seções padronizadas:
  1. Quebras de Contrato (*Breaking Changes*);
  2. Mutação de Regras Declarativas (`.gost/rules.toml`);
  3. Ações Manuais Necessárias;
  4. Ações Automatizáveis via Ferramenta.
* O resolvedor de cliente (Maestro) DEVE validar se a versão instalada no projeto é igual ou superior ao `valid_since` da versão alvo. Caso seja inferior, a resolução recursiva é interrompida imediatamente com diagnóstico indicando a necessidade de elevação manual prévia para a baseline `valid_since`. Em projetos compatíveis, o resolvedor percorre a cadeia de `replaces` recursivamente do alvo até a versão instalada, concatenando os deltas em ordem cronológica ascendente para gerar o roteiro consolidado de migração.

### 2.3 Princípio do Fail-Fast Estrito e Anti-Manumissão de Código Legado
* O ecossistema GOST recusa terminantemente a manumissão (manutenção benevolente ou tolerância permissiva) de código, manifestos, esquemas ou configurações obsoletos e descontinuados.
* Toda violação de contrato, ausência de manifesto mandatório ou divergência de esquema **DEVE** provocar interrupção imediata, determinística e ruidosa da execução (*hard fail*). É vedado implementar bifurcações de tolerância (*fallbacks ad-hoc*) em tempo de execução para manter compatibilidade opaca com padrões aposentados ("ou o projeto está em estrita conformidade, ou o processo é barrado no ato").
* **Diretriz de Auto-Cura (*Self-Healing*):** Toda falha de conformidade deve emitir diagnóstico inteligível contendo código canônico de erro (`ERR_*`), identificar com precisão o caminho ou campo violado e indicar o ponteiro normativo (`docs_url` ou seção correspondente no `UPGRADE.md`) com passos claros para adequação imediata.
* **Transições Exclusivamente Declarativas:** A evolução estrutural e migração de versões ocorrem exclusivamente através do grafo linear de `UPGRADE.md` e ferramentas de migração de manifesto, nunca através de camadas de retrocompatibilidade escondidas no runtime.

### 2.4 Princípio da Unicidade Canônica de Interface (Rotas, Configurações e Flags)
* Para cada responsabilidade técnica, caminho de API, manifesto de configuração ou opção de CLI, existe **exatamente um único padrão canônico** reconhecido pelo ecossistema. É proibido admitir variações redundantes concorrentes na mesma camada (ex.: proibir `.yaml` vs `.yml`, `rules.json` vs `rules.toml`, arquivos na raiz vs subdiretórios versionados).
* **Exceções Canônicas Estritas e Delimitadas:**
  1. **Hierarquia Escalar de Configuração:** Quando uma ferramenta suportar configurações em múltiplos escopos, a busca obedece à ordem estrita de precedência:
     - **1º Local (Projeto):** Raiz ou diretório normativo do repositório (`.gost/profile.toml`, `.cccprc`).
     - **2º Usuário (XDG):** Diretório de configuração do usuário em `$XDG_CONFIG_HOME/<app>/` (ou `~/.config/<app>/`).
     - **3º Sistema / Padrão de Fábrica:** Configuração global do host (`/etc/<app>/`) ou valores padrão embutidos (*built-in*).
     *A busca é sequencial e exclusiva: a primeira camada encontrada encerra a resolução, sendo vedada a mesclagem arbitrária de estados entre camadas distintas.*
  2. **Flags de Linha de Comando (CLI):** Toda opção DEVE possuir uma forma longa semântica em kebab-case (`--verbose`, `--output`) e PODE fornecer uma forma curta mnemônica de caractere único (`-v`, `-o`). É proibido ter duas formas longas distintas com a mesma finalidade (ex.: proibir `--dir` e `--folder`).
  3. **Atalhos Canônicos de Primeiro Nível (Aliases de Alta Frequência):** Subcomandos compostos com frequência operacional muito alta podem expor um atalho direto no nível primário da CLI (ex.: `cccp divan` como atalho canônico de `cccp ticket divan`), desde que seja um despachante direto para a mesmíssima rotina interna, compartilhando contratos, parâmetros e documentação sem criar implementações paralelas.

### 2.5 Anatomia Documental e Frontmatter Canônico
Todo documento normativo DEVE ser redigido em Markdown UTF-8 com Frontmatter YAML obrigatório em inglês declarando:
`standard`, `tier`, `version`, `locale`, `authority`, `published_at` e o bloco `inherits_from` com `base_url` canônica apontando para o portal público (`https://<norma>.2lp.in/<versao>/`).

### 2.6 Arquétipos por Porte: Yoju, Honju e Daikaju

Todo repositório enquadra-se em um arquétipo de **porte**, que calibra as exigências desta norma à realidade do projeto. O enquadramento é por **vida esperada e raio de dano** — nunca por tamanho de código ou contagem de linhas. O porte é declarado na inauguração do repositório (rito do Dia Zero) e só muda por reenquadramento (§2.6.3). O arquétipo de porte é um eixo independente do arquétipo de aplicação (`APP_TYPE`, §9.1).

#### 2.6.1 Teste Mecânico de Enquadramento

O enquadramento é mecânico e se resolve nesta ordem estrita: **primeiro Daikaju, depois Yoju; o que não se enquadrar em nenhum dos dois é Honju**.

**Gatilhos Daikaju** — basta **um** sim:

| # | Pergunta | Sim ⇒ |
| :---: | :--- | :--- |
| 1 | O projeto roda como serviço contínuo (daemon, API ou processo sempre ativo)? | **Daikaju** |
| 2 | O projeto trata, guarda ou processa dados de outras pessoas? | **Daikaju** |
| 3 | Outro repositório ou sistema consome a saída deste via API ou contrato? | **Daikaju** |
| 4 | O projeto expõe superfície pública acessível a terceiros? | **Daikaju** |
| 5 | O projeto mantém estado compartilhado entre usuários ou processos? | **Daikaju** |
| 6 | O projeto custodia segredos de terceiros? | **Daikaju** |

**Condições Yoju** — exigem-se **todas**:

| # | Pergunta | Exigido |
| :---: | :--- | :--- |
| 1 | O propósito é único e delimitado? | Sim |
| 2 | A execução é sob demanda ou em lote curto (não é serviço contínuo)? | Sim |
| 3 | Os dados são apenas da própria autora ou públicos não pessoais? | Sim |
| 4 | Não há consumidor externo da saída? | Sim |
| 5 | Não há superfície pública? | Sim |
| 6 | Uma falha não produz efeito algum sobre terceiros? | Sim |

#### 2.6.2 Exigências por Porte

| Exigência | **Yoju** (pequeno) | **Honju** (médio) | **Daikaju** (grande) |
| :--- | :--- | :--- | :--- |
| Ciclo DD-TDD (9 fases, ticket, branch, laudo) | Integral — **não relaxa** | Integral | Integral |
| Anatomia da raiz | Reduzida ao mínimo aplicável | Integral (§3) | Integral |
| Domínio puro (GOST-27) | Recomendado, não exigido | Exigido | Exigido |
| Portas e *fakes* em memória | Não exigidos | Exigidos | Exigidos |
| Cobertura mínima | Reduzida (piso declarado no perfil) | 90% (meta 100% no domínio) | 90% (meta 100% no domínio) |
| Contrato formal de API (OpenAPI 3.1 *type-first*) | — | Quando houver API | **Obrigatório** quando houver API |
| Suíte de contrato de adaptadores | — | — | **Obrigatória** |
| Backup com restauração ensaiada | — | — | **Obrigatório** |
| Observabilidade (logs/métricas estruturados) | — | Recomendada | **Obrigatória** |
| Migração de dados declarada | — | Quando houver dados | **Obrigatória** |
| Deploy com *rollback* | — | Recomendado | **Obrigatório** |
| Retenção formal de dados | — | — | **Obrigatória** |

**Honju** é o porte padrão: o texto integral desta norma, sem reduções nem acréscimos, descreve o Honju.

#### 2.6.3 Promoção de Porte (Reenquadramento)

Quando um projeto passa a atender a um gatilho de porte maior (ex.: um Yoju ganha consumidor externo), a promoção **DEVE** ser formalizada em **ticket próprio de reenquadramento**, executado como `chore` em fast-track **com ticket** (fases 1, 2, 3, 5, 8 e 9). O ticket registra o novo porte, os gatilhos que o impõem e as exigências que passam a valer a partir dele. Porte nunca muda por inércia ou por commit comum.

---

## 3. Filosofia e Licenciamento

Todo projeto em conformidade com o GOST **DEVE** declarar sua licença de forma explícita na raiz do repositório através de um arquivo `LICENSE`. A especificação técnica detalhada, perfis e matriz normativa encontram-se em [specs/legal/licenses.md](./specs/legal/licenses.md).

### 3.1 Princípio da Menor Permissividade como Padrão Raiz
* **Regra da Raiz:** O arquivo `LICENSE` na raiz **DEVE** ser a licença padrão e geral de todo o repositório.
* Em repositórios com múltiplos tipos de artefatos (como monorepos ou aplicações híbridas), o arquivo `LICENSE` **DEVE** conter a licença menos permissiva (mais restritiva) adotada (ex: `GPL-3.0`).
* Quaisquer licenças mais permissivas (ex: `Apache-2.0` para sub-bibliotecas ou `CC-BY-SA-4.0` para mídias) funcionam como exceções modulares declaradas.

### 3.2 Tipologia por Perfil de Repositório
1. **Aplicações Completas / Monorepos Híbridos:** Adotam `GPL-3.0` (ou `AGPL-3.0` para serviços web) na raiz (`LICENSE`).
2. **Utilitários, Ferramentas Autônomas e Microapps:** Adotam `Apache-2.0` na raiz (`LICENSE`) diretamente, sem necessidade de arquivos satélites supérfluos.
3. **Bibliotecas, Protocolos e SDKs:** Adotam `Apache-2.0` na raiz (`LICENSE`) para máxima interoperabilidade.
4. **Especificações e Normas:** Adotam `CC-BY-SA-4.0` para os textos normativos na raiz (`LICENSE`), com esquemas e templates em `CC0-1.0` e marcas protegidas via satélite.

### 3.3 Arquivos Satélites Padronizados
Quando houver artefatos que exijam tratamentos jurídicos específicos, os seguintes arquivos canônicos **DEVEM** ser utilizados:
* `LICENSE-MEDIA`: Creative Commons Atribuição-CompartilhaIgual 4.0 Internacional (`CC-BY-SA-4.0`) para mídias, áudios, vídeos, fontes e ilustrações.
* `LICENSE-LOGO`: Creative Commons Atribuição-SemDerivações 4.0 Internacional (`CC-BY-ND-4.0`) para marcas, insígnias, ícones oficiais e logotipos.
* `LICENSE-APACHE`: Apache License 2.0 (`Apache-2.0`) para módulos, sub-crates ou bibliotecas desacopladas contidas em monorepos de aplicações.

### 3.4 Mapeamento Obrigatório no `README.md`
A presença de qualquer arquivo satélite (`LICENSE-MEDIA`, `LICENSE-LOGO` ou `LICENSE-APACHE`) **OBRIGA** a inclusão de uma seção explícita de mapeamento de diretórios e arquivos cobertos por cada licença no `README.md`.

### 3.5 Princípio Anti-Boilerplate
Cada repositório implementa exclusivamente as licenças condizentes com seu perfil real. É vedado copiar blocos genéricos de licenciamento e arquivos satélites vazios para projetos simples.

---

## 3. Anatomia Mínima da Raiz e Metadados

Todo repositório GOST **DEVE** conter em sua raiz a seguinte estrutura mínima independente da stack ou linguagem utilizada:

```text
.
├── .gost/
│   ├── profile.toml            # Declaração SSOT de perfil, versão e linguagens (Regra GOST-001)
│   ├── GOST.md                 # Especificação compilada em cascata (artefato gerado)
│   ├── rules.toml              # Catálogo compilado de regras declarativas (artefato gerado)
│   ├── metadata.json           # Manifesto SSOT de metadados do projeto (Regra GOST-26)
│   └── delivery.toml           # Manifesto declarativo de entrega contínua
├── LICENSE                     # Termo legal de licenciamento padrão (Seção 3)
├── LICENSE-MEDIA               # (Opcional) Licença CC-BY-SA para mídias e assets
├── LICENSE-LOGO                # (Opcional) Licença CC-BY-ND para marcas e logos
├── LICENSE-APACHE              # (Opcional) Licença Apache-2.0 para bibliotecas internas
├── VERSION                     # Versão semântica em texto plano (Seção 4)
├── CHANGELOG.md                # Registro cronológico de mudanças (Seção 4)
├── README.md                   # Apresentação executiva e portal enxuto (Seção 9)
├── .gitignore                  # Higiene do repositório e arquivos ignorados
├── .editorconfig               # Configuração canônica de formatação para editores
├── site/                       # Portal estático de documentação pública (Seção 9)
│   ├── index.html              # Ponto de entrada da documentação
│   └── _headers                # Cabeçalhos HTTP de segurança (ou wrangler.jsonc)
└── .forgejo/workflows/ci.yml   # Esteira hermética de CI/CD em arquivo único (Seção 10)
```

### 3.1 Proibição de Poluição na Raiz
É terminantemente proibida a presença de arquivos legados (`GOSTVER`, `.rules/`), arquivos avulsos de linters (`.prettierrc`, `.prettierrc.json`, `.eslintrc`, `.eslintrc.js`) ou arquivos de orquestração legados (`compose.yml`, `docker-compose.yml`, `docker-compose.yaml`). Arquivos de configuração devem residir em subdiretórios apropriados (`.gost/`) ou aderir estritamente aos nomes canônicos (`compose.yaml`).

### 3.2 Manifesto Canônico de Metadados (`.gost/metadata.json` — Regra `GOST-26`)
O arquivo `.gost/metadata.json` é a autoridade central (SSOT) para identidade, vitrine e catálogos:
* `slug`: Identificador único minúsculo em kebab-case ($\le 24$ caracteres, `^[a-z0-9-]+$`).
* `title`: Nome próprio legível do aplicativo ou biblioteca ($\le 25$ caracteres).
* `site_type`: Tipo de vitrine pública (`"doc"` para documentação/CLI ou `"app"` para aplicação web interativa).
* `tagline`: Subtítulo resumido em uma frase clara ($\le 60$ caracteres), respeitando `len(title + " — " + tagline) <= 65`.
* `summary`: Resumo executivo objetivo ($50$ a $140$ caracteres), consumido em meta tags Open Graph e feeds.
* `abstract`: Resumo expandido ($150$ a $500$ caracteres) utilizado no lead do `README.md` e hero do site.
* `tags`: Lista contendo entre 3 e 8 tags em kebab-case ($\le 20$ caracteres cada).
* `icon`: Ícone representativo ou caractere visual.
* `theme`: Objeto com `bg_color` e `accent_color` em formato hexadecimal.
* **Filtro Anti-Jargão:** As descrições em prosa **NÃO DEVEM** conter termos técnicos vazios ou autorreferenciais (`"autônomo"`, `"autônomo"`, `"hexagonal"`, `"ssot"`, `"rust puro"`, `"em rust"`, `"em php"`, `"wasm"`).

---

## 4. Versionamento Semântico e Histórico

### 4.1 Arquivo `VERSION` e Conformidade SemVer 2.0.0
* O repositório **DEVE** manter um arquivo `VERSION` na raiz contendo exclusivamente a versão atual do projeto em formato de texto puro UTF-8, finalizado por quebra de linha.
* O formato de versionamento **DEVE** aderir estritamente ao [Semantic Versioning 2.0.0](https://semver.org/) (`MAJOR.MINOR.PATCH[-PRERELEASE][+BUILD]`).
* **Exibição Dual Padronizada:**
  - *Versão Short:* `v{MAJOR}.{MINOR}.{PATCH}` (truncada antes do `-` ou `+`) para cabeçalhos, banners e títulos.
  - *Versão Long:* String integral idêntica ao arquivo `VERSION` para rodapés e CLI `--version`.
* **Sincronia Multi-Arquivo Mandatória:** A versão base declarada em `VERSION` deve coincidir rigorosamente com a versão declarada no topo do `CHANGELOG.md`, no arquivo `site/index.html` e nos manifestos de pacotes correspondentes (`Cargo.toml`, `package.json`, `composer.json`, `DESCRIPTION`).
* **Identidade de Versão dos Artefatos Distribuídos:** A sincronia multi-arquivo estende-se ao artefato construído: a versão embutida em qualquer artefato distribuído (APK, binário, pacote) é um manifesto da versão canônica e **DEVE** coincidir com ela.
  - **Carimbo único:** Todo artefato distribuído **DEVE** carregar exatamente a versão canônica do commit de onde foi construído — a calculada pelo Maestro (cccp) e registrada no arquivo `VERSION` da `main` naquele commit. Não existe segunda versão: nem a do índice, nem a da vitrine, nem a embutida no app **PODEM** divergir dela.
  - **`versionCode` derivado e monotônico:** Em plataformas com código numérico de versão (Android), o `versionCode` **DEVE** derivar da versão canônica por fórmula monotônica sobre **todo o histórico de publicação do pacote**: o `versionCode` é a **contagem total de commits da `main`** desde o início do repositório. O contador **nunca zera** — nem em tag estável, nem em mudança de linha de release — e nunca é reutilizado. **Transição:** pacote que já publicou códigos por outra fórmula (contador `dev`, fórmula de data) pode ter código histórico maior que a contagem na adoção; nesse caso, a primeira publicação sob esta fórmula **exige reinstalação manual** nos aparelhos afetados, uma única vez. É **proibido** compensar a transição com offset, constante de ajuste ou exceção por pacote: a fórmula é absoluta.
  - **Versão é identidade, não rótulo:** É proibido republicar conteúdo diferente sob a mesma versão. Mudou o conteúdo, a versão **DEVE** mudar — sem exceção, nem para correção pequena.
  - **Conferência na esteira (fail-fast, §2.3):** A CI de cada repositório que distribui artefato **DEVE** conferir o carimbo do artefato contra o `VERSION` do commit e **DEVE** falhar em caso de divergência: dessincronismo de versão é erro de esteira, nunca surpresa em produção. A conferência **barra a publicação**: artefato cuja versão diverge da canônica do commit, ou commit cujo `VERSION` está atrás da versão calculada pelo Maestro, **não publica** — o job de publicação **DEVE** falhar antes do upload, com código próprio e diagnóstico escandaloso.
  - **Bump canônico — o ator é a esteira do próprio repositório:** após merge na `main` protegida, o job de bump da esteira do repo calcula a versão pelo Maestro (cccp) e entrega o commit por branch curta `chore/version-bump-<NNN>` + PR sem ticket (exceção da Cláusula 7, §5.1), com auto-merge nativo da forja preso ao head exato e CI verde. São **vedados**: push direto com whitelist ou bypass criado para esse fim, e ator externo (CD/Kombinat) com credencial de escrita na árvore-fonte.
  - **Anti-laço sem `[skip ci]` manual:** o merge do bump dispara a esteira normalmente; quem não gera novo bump é a guarda do job sobre o HEAD `chore(version):`. Publicação e CD rodam sobre a `main` já bumpada, sem dispatch manual.
  - **`ERR_BUMP_PUSH`:** qualquer recusa ou falha ao entregar o bump (push, abertura do PR, auto-merge, credencial incapaz) **DEVE** falhar a esteira com o código `ERR_BUMP_PUSH`, nomeando repositório, versão esperada, etapa que recusou e ponteiro para esta cláusula (§2.3, fail-fast barulhento). Falha silenciosa, ou seguir sem bump, é violação desta norma.
  *(Evidências: lauda#233 e lauda#236 — a cadeia do bump provada ao vivo (o job abre o PR de bump, o merge acontece pela forja e o `VERSION` da `main` avança); Lauda com o `VERSION` congelado em `0.6.0-dev.262` e APK novo republicado sob a mesma versão enquanto o app instalado exibia `dev.267`; quati#31 e tatupeba#36 com o mesmo sintoma de bump órfão.)*

### 4.2 Arquivo `CHANGELOG.md`
* O repositório **DEVE** manter um histórico de modificações legível por humanos e baseado no padrão [Keep a Changelog](https://keepachangelog.com/).
* As seções de cada versão **DEVEM** categorizar alterações em: `Added`, `Changed`, `Deprecated`, `Removed`, `Fixed`, `Security` ou subdivisões semânticas convencionais.

---

## 5. Ciclo DD-TDD, Branches e o Protocolo de 9 Fases

O fluxo de trabalho em repositórios GOST **DEVE** seguir o ciclo rigoroso de **Documentation-Driven & Test-Driven Development (DD-TDD)** em 9 fases sequenciais e indivisíveis, governado pela regra de rastreabilidade estrita de tickets e isolamento em branches.

### 5.1 Cláusulas Pétreas do Ciclo

1. **Inviolabilidade das 9 Fases e Inferência Automática:** Todas as 9 etapas **DEVEM** ser seguidas em ordem sequencial estrita. O desenvolvedor não informa a fase manualmente; o Maestro de Governança deduz a fase (`ph3` a `ph9`) a partir do estado do histórico e dos arquivos alterados no commit.
2. **Zero Código sem Ticket e Documentação Prévia:** Nenhuma alteração em código de produção é permitida sem ticket aberto e especificação prévia de contrato/documentação.
3. **Isolamento Estrito da Fase de Documentação (Fase 3):** Na Fase 3, é terminantemente proibido alterar qualquer linha de código executável em `src/`, `lib/`, `bin/` ou `tests/`. Apenas especificações textuais, contratos e esquemas são aceitos.
4. **Rastreabilidade Estrita de Commits e Marcadores de Fase:**
   - Commits intermediários **DEVEM** seguir o padrão: `<tipo>: <resumo> (ref #<id> - ph<N>)` (onde `N` varia de 3 a 8).
   - O commit final de encerramento da Fase 9 **DEVE** seguir o padrão: `<tipo>: <resumo> (closes #<id> - ph9)`.
5. **Laudo Textual de Resolução Obrigatório na Fase 9:** O commit de fechamento da Fase 9 (`closes #<id> - ph9`) **DEVE** conter corpo textual ($\ge 80$ caracteres) com os cabeçalhos formais:
   - `[Resumo]:` Síntese objetiva do escopo tratado.
   - `[Solução]:` Descrição das modificações arquiteturais e técnicas efetuadas.
   - `[Validação]:` Relação dos testes determinísticos e gates executados para comprovação.  
   *No momento do merge — ato exclusivo da forja (Cláusula 10) —, esse laudo é extraído do commit de fechamento e registrado como comentário de fechamento no issue tracker.*
6. **Fast-Tracks Declarados:**
   - `docs`: Isenção formal das Fases 4 a 7 (exige estritamente as Fases 1, 2, 3, 8 e 9).
   - `chore`: Isenção formal das Fases 4 e 7 para manutenções de infraestrutura (exige estritamente as Fases 1, 2, 3, 5, 8 e 9).
7. **Proibição Absoluta de Commit Direto na `main`:** É estritamente proibido commitar diretamente na branch base `main`. Todo trabalho reside em branch de ticket isolada.
   - **Exceção Delimitada (sem ticket):** Commits dos tipos `chore`, `ci` e `build` **PODEM** ser feitos sem ticket, desde que cumpram cumulativamente as condições: (a) tratar-se de correção pequena; e (b) não envolver nenhum código de produto — apenas arquivos de configuração, documentação, CI ou build. A rota de entrega depende da branch protection da `main`:
     - **Sem branch protection na `main`** (ou com whitelist de push que admita o autor): o commit **PODE** ser feito diretamente na `main`, sem branch.
     - **Com branch protection na `main` sem whitelist de push:** o commit direto é recusado pela forja, e a exceção **DEVE** ser entregue por branch curta `chore/<desc>` e pull request **sem ticket**, com merge exclusivamente pela forja (Cláusula 10) após CI verde no head exato, quando houver CI. É vedado contornar a protection para preservar a forma direta — em especial, **NÃO DEVE** ser criada whitelist de push com esse fim, pois a forja não restringe push por tipo de commit e a whitelist abriria push direto irrestrito na `main`.
     Fora dessas condições, commits `chore`, `ci` e `build` seguem o fluxo normal com ticket e branch (o `chore`, pelo fast-track da Cláusula 6). *(Evidência: kombinat#68 — o chore do snapshot `docs/external/gossnab.yaml`, commit `191165b`, foi recusado no push direto à `main` protegida e pousou por branch curta + PR sem ticket + merge pela forja.)*
8. **Atomicidade Estrita de Tickets:** Todo ticket de entrega (`feat`, `fix`, `refactor`, `test`, `docs`, `chore`) DEVE ser atômico, contemplando exatamente uma única funcionalidade, correção, refatoração ou escopo normativo indivisível. É vedado agrupar entregas desconexas sob o mesmo ID de ticket.
9. **Tickets Macro (Agregadores e Épicos) e Proibição Absoluta de Commits Diretos:** As definições formais dos tipos constam do §5.4; esta cláusula regula o regime dos tickets macro.
   - **Natureza:** Tickets macro destinam-se exclusivamente ao planejamento de alto nível, especificação de arquitetura ampla ou agrupamento temático de múltiplos tickets dependentes (agregador: §5.4) ou a empreendimentos com CI e deploy próprios (épico: §5.4).
   - **Proibição de Commits Diretos:** É terminantemente proibido abrir branches de desenvolvimento direto ou comitar fases do ciclo DD-TDD referenciando o ID de um ticket macro (`ref #<macro> - ph*` ou `closes #<macro> - ph9`). O histórico git permanece 100% atômico e vinculado exclusivamente aos subtickets de entrega.
   - **Anatomia Obrigatória do Corpo:** Todo ticket macro **DEVE** conter: (a) **objetivo** — o resultado que o macro entrega; (b) **fronteiras** — o que o macro explicitamente **não** é e não cobre; (c) **lista viva de subtickets** — cada membro com seu estado, atualizada a cada abertura ou fechamento de membro; e (d) **critério de pronto do macro** — a condição objetiva de encerramento.
   - **Ciclo de Vida:** (a) **abertura** com a anatomia completa; (b) **decomposição compulsória antes de qualquer código** — em plano com mais de uma entrega, a totalidade dos tickets do plano é criada na forja antes da primeira linha de código (Regra de Ouro); (c) **revisão de escopo** registrada em comentário quando o entendimento mudar, com a lista viva atualizada no mesmo ato; e (d) **fechamento exclusivo via tracker**, somente após a conclusão e o fechamento de todos os subtickets vinculados, com laudo consolidado de auditoria no comentário de encerramento e sem qualquer commit de código vinculado.
   - **Subticket Novo no Meio do Caminho:** Necessidade descoberta durante a execução **não entra ad-hoc**: volta à decomposição — é criada como ticket secundário, entra na lista viva do macro e só então é trabalhada, no seu próprio ciclo.
   - **Épicos — CI e Deploy Próprios:** O épico passa na CI como qualquer entrega e possui estratégia de deploy própria, em canal separado do estável (**canal alpha**): a branch `epic/<slug>` (§5.2) publica exclusivamente no canal alpha e nunca promove artefato ao canal estável. A promoção ao estável ocorre somente no fechamento do épico, pela integração da branch à `main`.
   - **Tickets Secundários (Subtickets):** O corpo do ticket secundário **DEVE** declarar o pai na forma `Pai: #<id>` e manter referência cruzada com a lista viva do macro. O secundário conserva atomicidade integral (Cláusula 8 e §5.4) e percorre o ciclo DD-TDD completo; o seu laudo de fechamento (ph9) **alimenta** o laudo consolidado do macro, que o referencia no encerramento.
10. **Merge Exclusivo da Forja:** A integração de branch à `main` (merge) é **ato exclusivo da forja**, executado pelo botão ou pela API da forja. Nenhuma ferramenta de ciclo integra branch por push local: o subcomando de merge do Maestro é **recusado**, com mensagem apontando para a forja — merge local por push deixa o estado da forja incoerente (PR consta aberto/não mergeado com o conteúdo já na `main`), ao passo que o merge pela forja mantém estado, portões de CI obrigatória e webhooks coerentes num lugar só. O Maestro mantém, sem mudança: abertura de branch, commits de fase, push de branch de trabalho, fechamento ph9 com o laudo no commit da branch, e release/tag.
    - **Fronteira com a Cláusula 7:** Nos repositórios sem branch protection, os commits autorizados diretamente na `main` pela exceção delimitada (`chore`/`ci`/`build`, sem código, sem ticket) são **commits, não merges**. Nos repositórios com branch protection sem whitelist de push, a mesma exceção é entregue por PR sem ticket cujo merge é ato desta cláusula — muda a rota de entrega, não a natureza da exceção, que continua sem ticket e sem ciclo de fases.

**Exemplo mínimo de épico bem formado (informativo):**

> **Título:** `feat: publicar a camada de artefatos compilados`
> **Objetivo:** Artefatos compilados nascem dos checks verdes e chegam aos destinos de casa sem credencial externa.
> **Fronteiras:** Não cobre crates-fonte (publicação dupla é outro ticket) nem imagens de contêiner (vão ao GHCR).
> **Lista viva:** #A — norma da camada (aberto) · #B — workflow canônico (aberto) · #C — redistribuição (aberto)
> **Critério de pronto:** Os três membros fechados com laudo e um artefato real trafegando pelo fluxo completo.

### 5.2 Estratégia de Branches e Governança Local-First
* **Branches de Trabalho:** Devem seguir o padrão `^(feat|fix|docs|refactor|test|chore)/([0-9]+)-([a-z0-9-]+)$`.
* **Governança Local-First:** As branches de trabalho existem exclusivamente no ambiente local. O envio de branches de trabalho para a forja remota é proibido, exceto se autorizado via flag explícita (`--multidev`).
* **Branches Persistentes Autorizadas:** Além da `main` (e `pages`), são autorizadas no remote `origin`:
  - Branches de manutenção de versão maior: `v<MAJOR>` ou `release/v<MAJOR>.x`.
  - Branches de épicos multi-ticket: `epic/<slug>`.
* **Ciclo de Vida das Branches Permanentes:** Branch permanente nunca nasce nem morre ad-hoc: criação e remoção são sempre vinculadas a ticket e executadas pelo Maestro.

  | Branch | Nasce quando | Morre quando | Quem cria |
  | :--- | :--- | :--- | :--- |
  | `main` | Na gênese do repositório (rito do Dia Zero) | Nunca | Autoridade de Forja (`gossnab new`) |
  | `pages` | Na primeira publicação de site estático, quando houver | Na desativação do site | O Maestro, via esteira de publicação |
  | `v<MAJOR>` / `release/v<MAJOR>.x` | Quando a `main` avança para a versão maior seguinte e a anterior segue viva, em manutenção | Quando a versão sai de suporte | Via ticket (reenquadramento ou manutenção de versão), pelo Maestro |
  | `epic/<slug>` | Na abertura do épico (§5.4) | No fechamento do épico: integrada à `main` e removida do remote | Via ticket do épico, pelo Maestro |

* **Branches Permanentes e Versionamento:** Cada branch de versão carrega a sua linha de versões: releases dela são tagueados na própria branch (`v<MAJOR>.x.y`), e a cascata normativa aplica-se por linha — cada linha segue o `UPGRADE.md` da sua versão. O destino da branch de épico ao fechar o épico é a integração final à `main`, o encerramento do deploy no canal alpha e a remoção da branch do remote.
* **Exemplo de branch permanente legítima (informativo):** Um projeto cuja `main` está na v2 mantém a v1 — ainda em uso e recebendo correções — na branch permanente `release/v1.x`; os tickets de manutenção da v1 referenciam essa branch e integram somente nela, sem tocar a linha da v2.
* **Protocolo de Gênese (Ticket #1):** Novos repositórios são inicializados pela Autoridade de Forja e Abastecimento (`new`/`init`), gerando `.gost/profile.toml`, a anatomia básica e vinculando o ciclo inicial ao Ticket #1 (`chore`).

### 5.3 As 9 Fases Canônicas do Ciclo DD-TDD

| Fase | Nome | Obrigatoriedade | Padrão do Commit |
| :---: | :--- | :---: | :--- |
| **1** | **Ticket / Issue** | ✅ **OBRIGATÓRIO** | *(Abertura no tracker — sem commit)* |
| **2** | **New Branch** | ✅ **OBRIGATÓRIO** | *(Criação da branch — sem commit)* |
| **3** | **Doc / Spec Contract** | ✅ **OBRIGATÓRIO** | `docs: specify <comportamento> (ref #<id> - ph3)` |
| **4** | **Red: Failing Test** | 🔴 **OBRIGATÓRIO** *(exceto fast-track)* | `test: add failing test for <requisito> (ref #<id> - ph4)` |
| **5** | **Green: Implement** | ✅ **OBRIGATÓRIO** | `feat: implement <funcionalidade> (ref #<id> - ph5)` ou `fix: resolve <bug> (ref #<id> - ph5)` |
| **6** | **Refactor to Excellence** | 🟡 **CONDICIONAL** | `refactor: optimize and polish <escopo> (ref #<id> - ph6)` |
| **7** | **Mutation Test & Fortify** | 🔴 **OBRIGATÓRIO** para `fix` e código de domínio; 🟡 **CONDICIONAL** nos demais casos *(ordem estrita)* | `test: eliminate surviving mutants in <escopo> (ref #<id> - ph7)` *(testes primeiro)*;<br>`refactor: eliminate dead code in <escopo> (ref #<id> - ph7)` *(código depois)* |
| **8** | **Fast Local Hygiene** | ✅ **OBRIGATÓRIO** | `fix: lint and formatting hygiene (ref #<id> - ph8)` *(se houver ajustes)* |
| **9** | **Finish Docs & Close** | ✅ **OBRIGATÓRIO** | `<tipo>: finalize <escopo> (closes #<id> - ph9)` *(com Laudo no corpo)* |

**Portão Mecânico da Fase 4 — Prova de Vermelho:** O teste novo da Fase 4 **DEVE** ser executado contra o código anterior à mudança e **DEVE** falhar (vermelho comprovado e registrado). Sem a prova de vermelho, o ciclo **não avança** para a Fase 5. A prova é executada localmente pelo Maestro no commit da Fase 4 e repetida na esteira de CI. Teste sem asserção não produz vermelho válido: não conta para a prova de vermelho nem para a cobertura (§7.2).

### 5.4 Taxonomia Formal de Tickets

Os tickets que governam o ciclo DD-TDD classificam-se formalmente nas categorias abaixo. Esta seção é a definição canônica dos tipos de ticket; qualquer outra seção desta norma que empregue os termos aqui definidos remete a esta taxonomia.

1. **Ticket Atômico:** A unidade normal de trabalho. Um ticket atômico contempla exatamente um requisito indivisível e percorre um único ciclo DD-TDD completo (Fases 1 a 9), em conformidade com a Cláusula 8 do §5.1. É o único tipo de ticket que recebe branches de trabalho e commits de fase.
2. **Ticket Agregador:** Ticket de planejamento que reúne **3 (três) ou mais tickets dependentes** entre si. O gatilho é mecânico e obrigatório: constatados 3 ou mais tickets dependentes, a abertura do ticket agregador **DEVE** ocorrer — não se trata de recomendação. O ticket agregador mantém **lista viva** dos tickets membros, com o estado atualizado de cada um, e observa o regime dos tickets macro da Cláusula 9 do §5.1: não recebe branches nem commits diretos, e seu fechamento ocorre exclusivamente via tracker, após a conclusão de todos os membros.
3. **Ticket Secundário (Subticket):** Ticket filho de um ticket agregador ou de um épico. O ticket secundário **não existe solto**: sua abertura exige a referência explícita ao ticket pai, e seu escopo é uma fração delimitada do escopo do pai. Como ticket de entrega, o secundário é ele próprio atômico e percorre o ciclo DD-TDD completo.
4. **Épico:** Empreendimento de grande porte que, além de agrupar tickets, possui **esteira de CI própria** e **estratégia de deploy própria**. Um épico não é um ticket agregador de maior tamanho: o que o distingue é a infraestrutura de entrega independente. Épicos podem operar com branch de integração persistente `epic/<slug>` (§5.2) e se decompõem em tickets atômicos ou secundários, nunca em commits diretos.
5. **Branch Permanente:** Forma de governança de versão viva: uma versão maior continua em desenvolvimento ativo e separado numa branch persistente (`v<MAJOR>` ou `release/v<MAJOR>.x`, §5.2), enquanto a `main` avança na versão seguinte. Os tickets de manutenção dessa versão referenciam a branch permanente e seguem o ciclo normal, com integração restrita à branch da versão.

### 5.5 Dia Zero: Critérios e Ordem Normativa de Criação de Repositório

A criação de um repositório novo é ato normativo, não improviso: obedece a critérios de merecimento, a uma ordem fixa de passos e a um conteúdo mínimo de inauguração. O rito estratégico correspondente consta da camada estratégica (GOSPLAN, §4); os detalhes de ferramenta constam dos contratos do Maestro e da Autoridade de Forja (§6).

1. **Critérios para Repo Próprio:** Um projeto ganha repositório próprio quando cumpre cumulativamente: (a) é uma unidade de software com **ciclo de vida, versionamento e entrega próprios** (aplicação, biblioteca, serviço, ferramenta ou perfil normativo); (b) tem **fronteira de responsabilidade delimitada** — um repositório responde por uma responsabilidade, sem sobreposição com repositório existente (unicidade canônica, §2.4); e (c) é **enquadrável num arquétipo de porte** (§2.6). **Não ganha** repositório próprio: módulo ou pacote que vive dentro de um produto existente sem ciclo próprio; experimento descartável, sem vida esperada (permanece como branch ou pasta até provar vida); e duplicação de responsabilidade já coberta por outro repositório.
2. **Ordem Normativa (3 passos, sem inversão):** (1) criar o repositório **na forja**; (2) abrir o **ticket de inauguração** — por padrão o ticket **#1** — com a descrição do aplicativo; (3) rodar o **`gossnab new`**, que faz o `init` e executa o `cccp start 1` **antes de gravar o primeiro arquivo**. Nenhum arquivo nasce antes do ticket nem antes do início do ciclo.
3. **Execução pelo `gossnab new`:** Quem executa o rito é o `gossnab new`, com parâmetros **obrigatórios**: nome do repositório, forja e norma/perfil. **Antes de qualquer ação**, ele **verifica se o ticket de inauguração já existe** na forja (por padrão, o #1); se não existir, **aborta sem criar nada**. Parâmetro opcional: o número do ticket de inauguração, quando ele não for o #1 (caso de especificação ou tickets criados antes) — nesse caso, o `gossnab new` usa o número informado e confere que o ticket existe e está **aberto**.
4. **Conteúdo Mínimo do Ticket de Inauguração:** O ticket #1 **DEVE** conter: (a) a **descrição do aplicativo** — o que é, para quem é e o que ele **não** é; (b) o **arquétipo de porte declarado** (Yoju, Honju ou Daikaju, §2.6), já enquadrado na inauguração; e (c) a **licença pretendida**, conforme a política de licenciamento (§3).
5. **Verificabilidade do Rito:** O cumprimento é conferível item a item sobre qualquer repositório recém-criado: existe o repositório na forja → existe o ticket de inauguração com descrição, arquétipo e licença → o primeiro ciclo aberto é o do ticket de inauguração e é anterior ao primeiro arquivo. Desvio em qualquer item é não conformidade do rito, não variação legítima.

---

## 6. O Maestro de Governança

### 6.1 Política de Ponto Único de Entrada (*Single Entrypoint*) e Papéis Abstratos
O ecossistema divide as responsabilidades em cinco papéis abstratos cooperantes:
1. **Maestro Local:** Orquestra o ciclo de vida local do repositório, execução das fases DD-TDD, interceptação de convenções de commit, higiene e integração de branches.
2. **Autoridade de Forja e Abastecimento:** Gerencia a comunicação com forjas remotas, consulta e ciclo de vida de tickets, triagem assistida, inventário e operações de catálogo multi-repositório.
3. **Motor de Avaliação Normativa:** Avalia regras declarativas (`rules.toml`), laudos de conformidade e testes de sanidade em tempo de execução.
4. **Agente de Entrega e Orquestração Contínua (CD):** Valida artefatos compilados, orquestra o despacho para storages de distribuição, purga estágios efêmeros, comanda o deploy de serviços conteinerizados e propaga atualizações de versão em cascata.
5. **Controlador de Fronteira e Quarentena:** Gerencia a sincronização de espelhos públicos externos, reconciliação de webhooks multi-forja e o isolamento de contribuições externas no namespace de quarentena `refs/heads/inbox/*`.

O gerenciamento do ciclo de vida, git, tickets e conformidade deve ser operado exclusivamente através das ferramentas normatizadas do ecossistema. É terminantemente proibido o uso de comandos manuais do Git (`git commit`, `git merge`, `git push`, `git pull`, `git tag`) ou ferramentas ad-hoc de terceiros sem respaldo normativo (`tea`, `gh`, `glab`).

### 6.2 Contrato Universal de Subcomandos do Maestro Local e Abastecimento
Qualquer implementação compatível com a GOST deve expor a seguinte interface determinística segmentada por papel:
* **Abastecimento e Forja:** `new`/`init` (provisionamento Dia Zero com `.gost/profile.toml`), `ticket` (consulta, abertura, comentário e fechamento), `divan` (triagem assistida) e `catalog` (inventário multi-repositório).
* **Maestro Local (DD-TDD):**
  - `start <id>`: Cria e faz checkout da branch de trabalho padronizada.
  - `status`: Audita a conformidade atual do repositório, branch e hooks.
  - `commit`: Valida e cria commits com inserção determinística de tags de ticket e fase (`ph3` a `ph8`).
  - `mutate`: Executa testes de mutação restritos ao diff local.
  - `hygiene`: Executa os formatadores determinísticos e linters rápidos (Fase 8).
  - `close`: Registra o laudo e gera o commit canônico de encerramento (`closes #<id> - ph9`).
  - `merge`: **Aposentado.** O Maestro não integra branches (Cláusula 10 do §5.1): o subcomando é recusado, com mensagem apontando para a forja, onde o merge valida o laudo e a tag de fechamento.
  - `push`: Executa pré-checagens e realiza o envio para o remote autorizado.
  - `release`: Conduz o processo de tag semântica e auditoria pré-release.
  - `gost setup/assemble/check`: Configura `.gost/profile.toml`, compila `.gost/GOST.md` + `.gost/rules.toml` e audita regras técnicas.

### 6.3 Protocolo de Comandos para Agentes de IA
Agentes autônomos de IA devem seguir o vocabulário de comandos operacionais determinísticos:
* `DCPD`: Despacho completo com planejamento e documentação prévia.
* `DCP`: Despacho padrão de implementação e correção.
* `PLAN`: Elaboração e detalhamento de plano de ação sem escrita de código.
* `TDD`: Execução estrita do ciclo Red-Green-Refactor.
* `AUDIT`: Auditoria estática de conformidade e integridade.
* `FIX`: Correção de bugs pontuais com teste de regressão comprovado.
* `RELEASE`: Preparação e condução de versão estável.

---

## 7. Estratégia de Testes e Cobertura

### 7.1 Taxonomia de Testes
1. **Testes Unitários:** Isolamento absoluto, sem dependência de I/O externo, execução em milissegundos.
2. **Testes Funcionais:** Validação de regras de negócio e transformações de dados.
3. **Testes de Integração:** Validação entre subsistemas internos e adaptadores concretos.
4. **Testes Ponta a Ponta (E2E):** Simulação de interação real de usuários em navegadores headless via Playwright quando aplicável.

### 7.2 Delegação de Cobertura para a Esteira
* **Piso Mínimo Inviolável:** A cobertura global de testes automatizados **DEVE** ser de no mínimo **`90%`**, com meta de **`100%`** no domínio.
* **Aferição na Esteira Remota:** A verificação estrita de cobertura com quebra de build é critério bloqueante delegado categoricamente à esteira remota hermética (`ci.yml`), liberando o fluxo de desenvolvimento local de overhead excessivo.
* **Testes sem Asserção:** Teste desprovido de asserção verificável **não conta** para a cobertura nem para a prova de vermelho da Fase 4 (§5.3).

### 7.3 Mutação Restrita ao Diff
Na Fase 7 local, as ferramentas de teste de mutação devem operar restritas ao diff de alterações (`--in-diff` ou `--git-diff-lines`), deixando baterias globais de mutação para esteiras de auditoria periódica.

---

## 8. Análise Estática e Tolerância Zero a Avisos (*Zero Warnings*)

### 8.1 Tolerância Zero a Warnings
Linters e analisadores estáticos devem operar com severidade máxima (ex: `-D warnings`). Avisos são tratados como erros fatais e bloqueiam a integração. É proibida a permanência de tokens de depuração (`dbg!`, `debugger;`, `var_dump`, `dd()`, `print_r`) em código final.

### 8.2 Formatação Determinística e `.editorconfig`
Todo projeto deve adotar um formatador oficial determinístico verificado com flags `--check`. O arquivo `.editorconfig` é obrigatório na raiz e padroniza UTF-8, LF, newline final e remoção de espaços em branco.

---

## 9. Vitrine Pública, SSOT e Banners

### 9.1 Topologia de Vitrine e Arquétipos de Aplicação (`APP_TYPE` / `site_type`)
Todo repositório deve declarar sua natureza estrutural através do metadado `APP_TYPE` (ou `site_type` em `.gost/metadata.json`), categorizado sob quatro arquétipos canônicos:
1. **`web` (Webapps Autônomas e Autorais):** O componente principal é uma aplicação gráfica interativa web (*ex.: Navalha, Lírica*). A frontpage é a própria aplicação ou manifesto vivo, com liberdade estética e de design absoluta. Documentação técnica e de apoio é embutida sob rota `/docs` ou diretório `docs/`.
2. **`hybrid` (Aplicações Híbridas):** O foco principal reside no utilitário binário ou serviço compilado, acompanhado de uma interface web por conveniência (*ex.: Lacraia, Lauda*). A frontpage apresenta o produto e documentação de usuário (`docs/user/`), reservando subdiretório dedicado (`web/` ou subrota `/app/`) para a webapp interativa.
3. **`binary` (Utilitários Binários Puros):** Ferramentas de linha de comando (CLI) ou daemons sem interface web interativa (*ex.: compiladores, utilitários de sistema e motores de auditoria*). O site institucional é 100% voltado à apresentação, manuais de usuário, documentação técnica e notas de versão, gerado de forma determinística por motor SSG padronizado.
4. **`manifesto` (Documentações e Manifestos Puros):** Projetos estritamente textuais, normativos ou literários sem compilação binária (*ex.: GOST, Travesti*). O site é uma publicação editorial de alta legibilidade, índice remissivo e preservação integral dos textos.

### 9.2 SSOT em Markdown e README Enxuto
* **SSOT:** Documentações, manuais e guias residem estritamente em Markdown. É proibido duplicar textos extensos manualmente em HTML.
* **README Enxuto:** O arquivo `README.md` na raiz deve ter um teto rígido de **50 linhas**, servindo como portal rápido para a vitrine oficial.

### 9.3 Banner Open Graph Minimalista
* **Resolução:** `1200 × 630 px` com Safe Zone centralizada 4:3 (`720–840px` $\times$ `500px`).
* **Conteúdo Visual:** Apenas o ícone/logo sobre as cores do tema e o texto `{title} — {tagline}` ($\le 65$ caracteres). Veto a badges de linguagem ou links impressos diretamente na imagem.
* **Sincronia de Meta Tags:** `<meta property="og:title">` deve equivaler a `{title} — {tagline}`, e `<meta property="og:description">` ao `{summary}` ($\le 140$ caracteres).

### 9.4 Rodapé Canônico em Duas Linhas
Aplicações e documentações estáticas devem exibir rodapé em duas linhas:
* **Linha 1 — Afirmação Identitária:** Definida e parametrizada conforme o perfil adotado.
* **Linha 2 — Metadados de Versão e Licença:** `{Nome do App} v{Versão} • [{Licença}](LICENSE)`.

### 9.5 Cabeçalhos HTTP de Segurança
A vitrine estática deve declarar cabeçalhos `X-Content-Type-Options: nosniff`, `X-Frame-Options: DENY` e `Referrer-Policy: strict-origin-when-cross-origin` em `site/_headers` ou `wrangler.jsonc`.

---

## 10. Esteira Hermética de CI/CD

### 10.1 Arquivos de Esteira e Hermeticidade
* **Dois Caminhos Legítimos, Um Arquivo por Caminho:** A automação reside em **um único arquivo por caminho**: `.forgejo/workflows/ci.yml` (esteira da forja de casa) e/ou `.github/workflows/ci.yml` (checks no espelho). A unicidade canônica (§2.4) é por caminho e por responsabilidade: nunca dois arquivos com a mesma responsabilidade no mesmo caminho.
* **Divisão "Checks Fora, Publica em Casa":**
  - O arquivo `.github/workflows` é **somente de checks** (`fmt`, `clippy`, testes), executados no espelho: **sem segredos, sem registro interno e sem nenhum passo de publicação**. Formato obrigatório com a guarda contra disparo duplicado pelo *fallback* da forja: `if: github.server_url == 'https://github.com'`.
  - **Publicação é ato dos serviços de casa, não de job de workflow:** quem publica é o ecossistema de casa (Gossnab/Kombinat/`cccp release`), a partir de checks verdes — a versão `dev` é publicada pelo Kombinat sob despacho do Gossnab, acionado pelo webhook de checks verdes no espelho; artefatos compilados seguem a camada própria do §10.8; imagens de contêiner publicam-se direto no GHCR e os destinos de casa apenas as puxam no deploy. Nenhuma credencial de escrita de casa reside em CI externa.
  - Os checks externos leem os pacotes públicos do registro da casa por **leitura anônima**, sem token: pacote público não exige segredo para ser lido por uma esteira de checks.
* **Hermeticidade (nos dois caminhos):** São proibidos comandos de download ou instalação em runtime (`apt-get`, `apk add`, `pip install`, `npm i -g`, `cargo install`, `wget`, `curl`). Todas as ferramentas necessárias devem estar pré-instaladas na imagem do runner (família de imagens `gost-ci`, servida pelo GHCR); ferramenta que falta se resolve na imagem, nunca com passo de instalação no workflow.

### 10.2 Filas Canônicas e Dependência Estrita
* Filas padronizadas: `test` (Quality Gate), `build`/`release` e `deploy`.
* A fila `test` é obrigatória; todas as filas posteriores devem declarar expressamente `needs: [test]`.
* Builds de release e empacotamento ocorrem exclusivamente na esteira; é proibido compilar releases pesadas na máquina local.
* As filas de publicação (`build`/`release`/`deploy`) executam-se pelos serviços de casa (§10.1); o arquivo de checks externo contém apenas a fila `test` e suas dependências de verificação.

### 10.3 Zero Binários no Histórico Git (Regra `GOST-24`)
É expressamente proibido versionar artefatos compilados, arquivos ELF, pacotes ou tarballs (`.exe`, `.dll`, `.so`, `.tar.gz`, `.zip`, `.deb`, `.rpm`, `.apk`) no repositório Git.

### 10.4 Arquitetura de Distribuição Desacoplada e Retenção de Artefatos
* **Modelo Produtor–Curador Desacoplado:** A publicação de softwares opera sob divisão estrita de responsabilidades:
  - **Produtor (Repositório do Software):** Compila o código na esteira, calcula os hashes de integridade criptográfica (SHA-256), envia os artefatos diretamente para o storage de distribuição e notifica a autoridade curadora de catálogo via evento estruturado.
  - **Curador (Repositório Central de Catálogo):** Ouve os eventos, executa auditoria estrita de rede e integridade de checksum dos arquivos novos e do histórico ativo, gerencia a retenção no storage e publica o catálogo consolidado.
* **Política Mandatória de Retenção e Ciclo de Vida:** Todo catálogo ou esteira de distribuição **DEVE** adotar política formal de retenção e rotação de artefatos por canal de entrega (`stable`, `dev`, etc.), purgando compilações antigas excedentes para impedir a proliferação desgovernada de ativos e garantir previsibilidade de armazenamento. As cotas numéricas e particularidades operacionais são fixadas nos perfis operacionais.
* **Tolerância Zero a Links Quebrados:** Se qualquer artefato declarado (novo ou histórico ativo) falhar na verificação de rede ou apresentar divergência de checksum, a publicação do catálogo **DEVE** ser abortada preventivamente e um chamado/issue automático **DEVE** ser emitido para o repositório produtor.

### 10.5 Publicação dos Repos Normativos Somente por Tag
* **Âmbito Restrito:** Esta regra vale **exclusivamente** para os 4 repositórios normativos (`gost`, `gosplan`, `gost-profile-kollontai` e `gost-profile-lilya`). Os demais repositórios seguem com os canais `dev` + `stable` definidos nos perfis, sem este portão.
* **Portão de Publicação:** Nos repositórios normativos, a publicação (o job `deploy-site` da esteira) dispara **somente em tag `v*`**: o gatilho de `push` inclui `tags: ['v*']` e o job de publicação exige `startsWith(github.ref, 'refs/tags/v')`. Push comum na `main` **não publica nada** nesses repositórios.
* **Motivo:** O consumidor lê a norma do site publicado e versionado (`versions.json` + `{versão}/RULES.*`), nunca da `main`. Sem o portão, editar o snapshot `site/<versão-vigente>/` e mergear mudaria o texto daquela versão em produção sem que nenhuma versão nova existisse — norma alterada sem versão é indistinguível de norma vigente.
* **Rito de Release:** A publicação normativa ocorre pelo rito de release do Maestro (auditoria pré-tag, CHANGELOG consolidado, `VERSION` limpo): a versão do pacote sai do arquivo `VERSION`, e tag e `VERSION` **DEVEM** coincidir. Publicar a partir de `VERSION` em `-dev` cai no canal `nightly` e não constitui publicação normativa.
* **Curadoria do Snapshot:** O snapshot `site/<versão>/` é curado a partir das fontes permanentes da norma; edição de fonte sem atualização do snapshot não chega ao consumidor. A curadoria é passo do rito de release, fora do gatilho automático.

### 10.6 Publicação Dupla de Crates (Registro da Casa × crates.io)
Esta seção **revoga** a regra antiga de "só registro local" para crates e estabelece a publicação em dois registros. Ao falar em publicar crate, o registro **DEVE** ser nomeado explicitamente (registro da casa ou crates.io) — "publicar" sem registro nomeado é frase incompleta.
* **Canal `dev` — registro Cargo da casa (Gambi):** As versões de desenvolvimento (`-dev.N`, geradas automaticamente pelo Maestro) publicam-se **somente** no registro da casa, que é o barramento interno da cascata de dependências (o código da cascata é amarrado a `registry = "gambi"`). O registro da casa é público para leitura anônima (§10.1).
* **Canal estável — crates.io, só via tag:** O crates.io recebe **apenas versões estáveis, publicadas a partir de tag** pelo rito de release. Nenhuma versão `dev` ou pré-estável toca o crates.io.
* **Prerelease só em casa, sem canal beta:** Não existe rito de beta manual em nenhum registro (nada de `-beta.N` publicado à mão): as únicas versões pré-estáveis são as `dev` automáticas do Maestro, e elas vivem só no registro da casa.
* **Executor da publicação `dev`:** Quem publica a `dev` é o **Kombinat**, sob despacho do Gossnab: checks verdes no espelho disparam o webhook, o Gossnab valida repo e SHA e despacha, e o Kombinat publica com `cargo publish --no-verify` a partir do mesmo commit testado — só o SHA aprovado. A CI externa não publica artefato nenhum e nenhuma credencial de escrita de casa reside fora de casa. Webhook perdido não trava o fluxo: webhook gerencia o estado, polling só reconcilia.
* **Critério Interno × Público:** Vai ao crates.io a crate **pública por desenho**: biblioteca ou ferramenta destinada a consumidores fora da fábrica, sem dependência de infraestrutura interna. Ficam **só no registro da casa**: crates internas de suporte ao ecossistema, forks de projetos de terceiros e crates que embutam endereços ou credenciais de infraestrutura interna.
* **Guardas do Release:** O rito de release **recusa** publicar aplicação Rust com dependência em versão `dev` — estabiliza-se a dependência antes, na ordem topológica da cascata. A reescrita de manifesto para o crates.io (remoção do `registry = "gambi"` das dependências internas) ocorre **somente na cópia do artefato de release**, nunca na `main`.
* **Cascata sem Verificação Local:** Ao propagar um bump de dependência, a cascata **não** executa verificação local (`cargo check`): o portão é a CI do PR do bump no espelho, e o merge — ato exclusivo da forja (§5.1, Cláusula 10) — só ocorre com o verde lido no run. Em vermelho, o PR do bump fica aberto e visível na forja, sem laço de repetição.
* **Descomissionamento do `crates.2lp.in`:** O registro antigo é desligado ao fim da migração, em **ordem obrigatória**: primeiro migram-se todos os consumidores para a nova fonte (registro da casa), e só depois o registro antigo é desligado. Desligar antes de migrar é violação desta norma.

#### 10.6.1 Convenção de Nomes Públicos no crates.io
* **Prefixo `gost-` para a toolchain normativa:** As ferramentas do ecossistema GOST publicam no crates.io com o prefixo `gost-` no nome público do pacote: `gost-cccp`, `gost-gossnab`, `gost-lunokhod`, `gost-kombinat` (nomes verificados livres no crates.io em 2026-12-15). O prefixo não é enfeite: é disponibilidade (o nome puro `cccp` pertence a terceiro desde 2018) e identidade do ecossistema.
* **Produtos fora da toolchain:** Aplicações e produtos que não são toolchain normativa usam o nome próprio do produto; quando o nome puro estiver ocupado ou for ambíguo, usa-se sufixo descritivo — caso canônico: o CLI do Fuxico publica como `fuxico-cli` (`fux` é de terceiro).
* **Pacote × binário:** A convenção renomeia **somente o pacote** (o campo `name` do `Cargo.toml`). O **binário mantém o nome original**, declarado explicitamente via `[[bin]]` — nenhum binário é renomeado por causa desta convenção.
* **Âmbito:** A convenção vale apenas para o nome público no crates.io. No registro da casa e no uso interno, os nomes seguem **sem prefixo**, como sempre foram.

### 10.7 Pacotes Públicos e Imagens de CI
* **Packages Públicos, Leitura Anônima:** Os packages do registro da casa (crates, pacotes genéricos e demais artefatos de registro) são **públicos**: qualquer consumidor os lê **sem token** — inclusive os checks externos (§10.1) e a cascata de dependências. Fica **aposentada** a peça de desenho "token `read:package` como secret": nenhum texto normativo ou desenho derivado prescreve token para leitura de pacote ou imagem. Público é o acesso de **leitura**; a escrita continua sendo ato credenciado dos serviços de casa (§10.1, §10.6).
* **Imagens de Contêiner Fora do Registro Local:** Abandona-se a publicação de imagens de contêiner no registro local. As imagens de CI (família `gost-ci`) publicam-se no **GHCR** — decisão de 2026-12-15, com o Docker Hub descartado pelo limite de pulls anônimos. As referências de imagem nos workflows apontam para o GHCR, e os destinos de casa apenas **puxam** a imagem pronta no deploy, sem construir nem hospedar registro local de imagens.

### 10.8 Camada de Artefatos Compilados
Crates são **fonte** (§10.6); artefato compilado é **outra camada**, com fluxo próprio — esta seção é a norma da camada.
* **Quem Compila:** O artefato é compilado pela CI externa (GitHub Actions), **no mesmo workflow e commit dos checks**: artefato só nasce de commit com checks verdes.
* **Release no GitHub:** O artefato é anexado a uma release no próprio GitHub — a versão estável, na tag; o canal `dev`, em **prerelease rolante**. Quem publica a release é o **token embutido do Actions**, de escopo restrito àquele repositório: nenhuma credencial pessoal participa do fluxo.
* **Redistribuição pelo Kombinat:** Release pública é download público sem autenticação: o **Kombinat** busca o artefato na release e o redistribui aos destinos de casa declarados na entrega (`delivery.toml`), que seguem como vitrines de casa.
* **Inventário Canônico de Artefatos e Destinos:**
  - APK da La Craia → Banca → índice da Pratilera (com canal `dev` contínuo a partir da `main`);
  - biblioteca C-ABI do lunokhod (`.so`) e binários das ferramentas → Banca;
  - imagens de contêiner → **GHCR direto** (§10.7): fogem deste passeio, e os destinos de casa só as puxam no deploy;
  - pacotes de site → registro da casa via Gossnab: fluxo próprio, **fora** desta camada.
* **Distinção Obrigatória — Entrega × Verificação:** **Compilação de entrega** (esta seção: produzir o artefato que chega ao destino) não se confunde com **compilação de verificação** da cascata de dependências — que é a CI do PR do bump (§10.6), sem `cargo check` local. Esta seção trata somente de artefatos de entrega.

---

## 11. Internacionalização (Intl)

### 11.1 Paridade Matemática de Chaves nas 10 Línguas
Projetos internacionalizados devem manter paridade estrita de chaves nos 10 idiomas canônicos: `en`, `pt`, `es`, `fr`, `de`, `it`, `ru`, `zh`, `ja` e `ar`.

### 11.2 Suporte RTL e Propriedades Lógicas
O idioma árabe (`ar`) requer ativação do atributo `dir="rtl"`. Interfaces devem empregar propriedades lógicas em CSS (`margin-inline`, `padding-inline`), banindo propriedades físicas horizontais estáticas.

---

## 12. Arquitetura de Domínio, DDD e SOLID (Regra `GOST-27`)

### 12.1 Pureza de Domínio (Zero I/O no Core)
O diretório e módulos de domínio/core (`src/domain/`, `lib/core.sh`, `internal/domain/`, etc.) **NÃO DEVEM** conter operações ou importações diretas de I/O (rede, filesystem, banco de dados, variáveis de ambiente ou chamadas a processos de sistema).

### 12.2 Inversão de Dependência e In-Memory Fakes
* O Core comunica-se com o mundo externo exclusivamente através de abstrações (Portas).
* Mocks dinâmicos pesados são rejeitados em favor de adaptadores em memória leves (*In-Memory Fakes*) baseados em tipos nativos da linguagem.
* Fakes e adaptadores reais compartilham a mesma suíte de testes de contrato (LSP).

### 12.3 Validação na Borda e Primitivos Confiáveis
A entrada de dados é validada e sanitizada nas bordas do sistema (*Parse, Don't Validate*). O Core opera com tipos confiáveis e enums nativos da linguagem para modelar estados finitos.

---

## 13. Aderência a Padrões de Sistema e Operação (XDG, 12-Factor & OCI)

### 13.1 Diretórios do Sistema (XDG Base Directory)
Aplicações devem respeitar `$XDG_CONFIG_HOME`, `$XDG_DATA_HOME`, `$XDG_STATE_HOME`, `$XDG_CACHE_HOME` e `$XDG_RUNTIME_DIR`. É terminantemente proibido criar arquivos e pastas ocultas soltas na home do usuário (`~/.app`). Devem oferecer suporte a `NO_COLOR`.

### 13.2 Contêineres OCI e Compose
* Manifestos de orquestração devem adotar o nome canônico `compose.yaml`.
* Dockerfiles devem implementar build multi-stage, execução sob usuário não-root, healthchecks e banimento de tags `:latest`. É proibido o uso de Watchtower.

---

## 14. Perfis de Implementação e Política de Waivers

### 14.1 Herança em Cascata de Perfis e `.gost/profile.toml`
Repositórios declaram a URL base, versão imutável e linguagens do perfil folha em `.gost/profile.toml` (`url`, `version`, `languages`, `locales`). Perfis derivados (`{base_url}/{version}/RULES.md`) especializam e complementam a norma central em ordem hierárquica de precedência através do bloco `inherits_from` (ou diretiva `extends`) apontando exclusivamente para URLs versionadas.

### 14.2 Mecanismo de Waivers Auditados
O waiver é o mecanismo de exceção **individual** desta norma: dispensa uma regra para um caso concreto, mediante decisão registrada em ticket. É um freio cognitivo deliberado — a sua função é tornar a dispensa uma decisão consciente e auditável, jamais um atalho silencioso. Não se confunde com as exceções **gerais** escritas na própria norma (ex.: §5.1, Cláusula 7), que valem para todos os casos enquadrados sem ticket específico.
* **Formas de Registro:** Arquivo `custom_rules.json`, declarando `rule_id`, `reason` ($\ge 20$ caracteres) e o ID do ticket que aprovou a dispensa; ou diretiva inline `gost-ignore: <RULE_ID> (ticket #<id> - <motivo>)`.
* **Condição de Validade:** Waiver só é válido se trouxer a **referência ao ticket que aprovou a dispensa**, acompanhada do **motivo**. Referência e motivo são constitutivos do waiver, não formalidade acessória.
* **Waiver sem Referência é Inexistente:** Waiver desprovido da referência ao ticket (ou do motivo) **não produz efeito algum**: é tratado como inexistente, e a regra original aplica-se integralmente ao caso.
* **Cláusula de Proibição de Agente de IA:** Agente de IA é **terminantemente proibido de criar ou editar waiver**, em qualquer das formas de registro. A dispensa é ato humano deliberado; ao agente é permitido apontar a necessidade de uma dispensa, jamais formalizá-la.

**Exemplo de waiver válido:**
```text
gost-ignore: GOST-24 (ticket #123 - binário de fixture gerado em build-time e removido antes do release)
```
**Exemplo de waiver inválido (inexistente):**
```text
gost-ignore: GOST-24
```
Sem referência a ticket e sem motivo, a diretiva acima não produz efeito: a regra `GOST-24` aplica-se integralmente.

---

## 15. Governança de Fronteira e Quarentena de Branches (`inbox/*`)

### 15.1 Topologia de Remotes Git
O remote `origin` na forja primária é o único destino autorizado para operações de push. Espelhos remotos públicos operam exclusivamente como mirrors de consulta e devem ser configurados com `pushurl = no_push`.

### 15.2 Quarentena de Contribuições Externas
Contribuições externas e Pull Requests vindos de espelhos são recebidos sob isolamento no namespace `refs/heads/inbox/*`, sujeitos a esteiras não-confiáveis offline antes de qualquer integração.

---

## 16. Taxonomia e Contratos dos Escopos de Avaliação de Regras

As regras e verificações declaradas em toda a hierarquia normativa (`rules.toml`) operam sob escopos canônicos de avaliação que delimitam estritamente o momento do ciclo de vida, o alvo inspecionado e o contexto dos dados injetados:

1. **Escopo `commit-msg` (Interceptação Atômica de Commit):**
   - **Gatilho de Execução:** Hook de interceptação `commit-msg` ou comando do Maestro Local.
   - **Alvo:** Mensagem e corpo do commit em preparação (`.git/COMMIT_EDITMSG`).
   - **Responsabilidade:** Validação de convenções sintáticas de Conventional Commits, referências obrigatórias a tickets, declaração explícita de fase DD-TDD e completude do laudo estruturado de fechamento na Fase 9.
2. **Escopo `project` (Auditoria Estática de Repositório):**
   - **Gatilho de Execução:** Auditoria local pelo Motor de Avaliação Normativa e esteiras de integração contínua (CI).
   - **Alvo:** Sistema de arquivos da árvore de trabalho do projeto.
   - **Responsabilidade:** Validação da anatomia mínima da raiz, metadados (`VERSION`, `CHANGELOG.md`, arquivos de configuração de perfil), manifestos de contêineres OCI, contratos OpenAPI e higiene documental permanente.
3. **Escopo `pre-push` (Interceptação de Envio Remoto):**
   - **Gatilho de Execução:** Hook `pre-push` ou comando de envio do Maestro Local.
   - **Alvo:** Branches locais contra referências remotas.
   - **Responsabilidade:** Prevenção de commits diretos na branch principal, confirmação de fechamento de tickets associados e checagens rápidas de integridade pré-publicação.
4. **Escopo `git-history` (Integridade Retroativa):**
   - **Gatilho de Execução:** Auditoria retroativa e checagem de integridade profunda.
   - **Alvo:** Grafo e cadeia de commits da branch contra a base canônica.
   - **Responsabilidade:** Garantia de que a sequência de fases DD-TDD e laudos históricos não foram alterados ou corrompidos.
5. **Escopo `post-build` (Sanidade e Conformidade de Artefatos Compilados):**
   - **Gatilho de Execução:** Pós-compilação em auditorias locais pelo Motor de Avaliação Normativa, rotinas de build e esteiras de integração contínua (CI/CD).
   - **Alvo:** Artefatos executáveis ou empacotados gerados em `target/debug`, `target/release` ou `dist/`.
   - **Responsabilidade:** Verificação funcional dinâmica (*smoke tests*), prevenção de falhas de segmentação (`SIGSEGV`) ou *panics* imediatos de inicialização, integridade de ligação dinâmica (*dynamic linking* / bibliotecas compartilhadas ausentes) e conformidade das interfaces mínimas (`--help`, `--version` idêntico à versão canônica e subcomandos de ciclo de vida).

---

## 17. Diretriz de Severidades em Camadas

Toda regra declarada em qualquer camada da hierarquia normativa carrega uma severidade, que expressa o **raio de dano** da violação — não a preferência estética de quem a escreveu. Esta diretriz é a classificação canônica; os perfis derivados herdam-na e derivam dela.

1. **Severidade `error` (bloqueante):** Reservada ao **estrutural**: integridade do ciclo DD-TDD e da rastreabilidade, anatomia do repositório e metadados canônicos, segurança e contratos entre camadas e consumidores. A violação de regra `error` é *hard fail* imediato no escopo em que a regra é avaliada (fail-fast, §2.3).
2. **Severidade `warn` (não bloqueante):** Regras de **forma e estética** — apresentação documental, convenções de estilo e higiene não estrutural. A violação gera aviso registrado e **não bloqueia** commit, ciclo nem publicação.
3. **Critérios de Classificação:** Uma regra classifica-se como `error` quando a sua violação: (a) quebra o ciclo DD-TDD ou a rastreabilidade de tickets e fases; (b) viola a anatomia mínima ou os metadados canônicos; (c) expõe risco de segurança; ou (d) rompe contrato com outra camada ou consumidor. Não atendendo a nenhum desses critérios, a regra é `warn`.
4. **Rito de Promoção de `warn` a Bloqueio:** Regras `warn` são promovidas a bloqueio **exclusivamente em auditoria periódica**, executada nos escopos `git-history` e `post-build` (§16) — nunca como portão de todo commit. Na auditoria periódica, o acúmulo de violações `warn` é tratado como não conformidade a sanear antes do fechamento do período auditado.
5. **Herança pelas Camadas Derivadas:** As camadas estratégica, tática e operacional declaram os seus catálogos de regras sob esta diretriz e classificam as regras próprias pelos mesmos critérios. Nenhuma camada derivada pode **rebaixar** a severidade de regra herdada de camada superior.

