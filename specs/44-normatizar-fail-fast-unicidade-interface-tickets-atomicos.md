# Especificação Técnica: Normatizar Fail-Fast, Unicidade de Interface e Tickets Atômicos (Ticket #44)

- **Ticket:** [#44](https://gambi.2lp.in/lumen/gost/issues/44)
- **Branch:** `feat/44-normatizar-fail-fast-unicidade-de-interface-e-tickets-atomicos`
- **Autoridade Normativa:** GOST v3.0.0 (`tier: fundamental`)

---

## 1. Contexto & Motivação

A governança do ecossistema GOST v3.0.0 repousa sobre determinismo e auditabilidade perene. Três práticas essenciais emergiram na prática de engenharia e precisam de fundamentação constitucional na Metanorma Fundamental:
1. **Anti-Manumissão de Código Legado (Fail-Fast):** A tolerância implícita com formatos depreciados gera duplicidade de código no runtime, oculta falhas operacionais e adia manutenções críticas, prejudicando a Natasha.
2. **Unicidade Canônica de Interface:** Ambiguidade em extensões de arquivo (`.yaml` vs `.yml`), caminhos de rota ou flags de CLI fragmenta ferramentas e documentações.
3. **Atomicidade de Tickets e Decomposição de Metas:** A rastreabilidade do DD-TDD exige que commits e branches correspondam a entregas atômicas e indivisíveis. Metas amplas ou épicos devem atuar puramente como agregadores sem commits diretos.

---

## 2. Decisões Arquiteturais

### 2.1 Princípio do Fail-Fast Estrito e Anti-Manumissão de Código Legado
- **Normatização na Seção 2.3:**
  - O ecossistema recusa a manutenção tolerante ou benevolente de contratos quebrados ou arquivos obsoletos.
  - Violações de contrato ou esquema **DEVEM** interromper imediatamente a execução com falha ruidosa e determinística (*hard fail*).
  - É vedado adotar caminhos alternativos silenciosos (*fallbacks ad-hoc*) em tempo de execução para tolerar legado.
  - **Diretriz de Auto-Cura (*Self-Healing*):** Toda falha deve emitir mensagem descritiva com código canônico (`ERR_*`), identificar o artefato/campo faltante ou violado e indicar o ponteiro normativo (`docs_url` ou `UPGRADE.md`) com passos claros para adequação.
  - Transições entre versões ocorrem exclusivamente via migração declarativa guiada por `UPGRADE.md`.

### 2.2 Princípio da Unicidade Canônica de Interface (Rotas, Configurações e Flags)
- **Normatização na Seção 2.4:**
  - Para cada responsabilidade, arquivo ou rota, existe **exatamente um único padrão canônico** aceito.
  - É proibido aceitar variações redundantes na mesma camada (ex.: proibir `.yaml` vs `.yml`, `rules.json` vs `rules.toml`).
  - **Exceções Legítimas e Estritas:**
    1. *Hierarquia Escalar de Configuração:* Resolução em ordem estrita de precedência (1º Local do Projeto -> 2º Usuário via XDG `$XDG_CONFIG_HOME/<app>/` -> 3º Sistema `/etc/<app>/` ou *built-in*). A primeira camada encontrada encerra a busca, sem mesclagem caótica.
    2. *Flags de CLI:* Toda opção DEVE ter forma longa semântica em kebab-case (`--verbose`) e PODE ter forma curta mnemônica (`-v`). Proibido ter duas formas longas com a mesma função.
    3. *Atalhos Canônicos de Primeiro Nível:* Comandos compostos de altíssima frequência podem expor um atalho direto na raiz (ex.: `cccp divan` para `cccp ticket divan`), sendo um despachante estrito para a mesma rotina interna sem duplicação de lógica.

### 2.3 Atomicidade Estrita de Tickets e Decomposição de Metas
- **Normatização na Seção 5.1:**
  - Todo ticket de entrega no GOST DD-TDD deve ser estritamente atômico, contemplando uma única unidade de valor ou correção técnica.
  - **Tickets Macro (Metas / Épicos de Arquitetura):**
    - Destinados exclusivamente a planejamento, visão estratégica e agrupamento de escopo.
    - É **terminantemente proibido** commitar código direto ou abrir branches referenciando o ID de um ticket macro (`ref #<macro> - ph*` ou `closes #<macro> - ph9`).
    - O ticket macro DEVE ser decomposto e linkar subtickets atômicos de entrega.
    - O fechamento do ticket macro ocorre exclusivamente via rastreador (comentário de encerramento com auditoria consolidada), mantendo o histórico git 100% atômico.

---

## 3. Árvore de Decisões e Alternativas Descartadas (Para a Natasha)

- **Alternativa Descartada 1: Permitir commits diretos em tickets macro caso sejam 'pequenos'.**
  - *Motivo do Descarte:* Cria ambiguidade e quebra a rastreabilidade unívoca do histórico git. A Natasha nunca saberia se um ticket macro é apenas planejamento ou entrega concreta.
- **Alternativa Descartada 2: Manter fallbacks legados silenciosos com aviso visual de warning.**
  - *Motivo do Descarte:* Warnings em logs são sistematicamente ignorados. Adiar quebras inevitáveis acumula dívida técnica oculta.
- **Alternativa Descartada 3: Aceitar múltiplos sinônimos para flags longas em CLIs (ex.: `--dir` e `--folder`).**
  - *Motivo do Descarte:* Aumenta a superfície de suporte, fragmenta exemplos na documentação e confunde scripts de automação.

---

## 4. Critérios de Aceite e Matriz de Testes

1. `test_spec_has_fail_fast_principle`:
   - Valida a presença explícita da Seção 2.3 e das cláusulas de fail-fast em `SPEC.md`, `specs/pt/SPEC.md` e `specs/en/SPEC.md`.
2. `test_spec_has_canonical_interface_principle`:
   - Valida a presença da Seção 2.4 delimitando unicidade e as 3 exceções canônicas (XDG, flags longas/curtas, atalhos).
3. `test_spec_has_atomic_tickets_principle`:
   - Valida as cláusulas pétreas de atomicidade de tickets e proibição de commits diretos em tickets macro na Seção 5.1.
4. `test_mutants_coverage`:
   - Testes de mutação cobrindo a omissão de qualquer uma dessas seções ou diretivas.

---

## 5. Resultados de Validação (Quality Gate)
- **Suítes Normativas:** Todas as 7 suítes em `tests/*.sh` executadas com 100% de sucesso.
- **Paridade Tridimensional:** `SPEC.md`, `specs/pt/SPEC.md` e `specs/en/SPEC.md` atualizados em estrita equivalência.
- **Cobertura de Mutações:** 5 mutantes de governança eliminados no teste `test_governance_principles_spec.sh`.
