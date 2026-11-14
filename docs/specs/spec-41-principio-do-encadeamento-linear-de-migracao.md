# Especificação Técnica — Ticket #41: Princípio do Encadeamento Linear de Migração e Contrato UPGRADE.md

- **Ticket:** [#41](https://gambi.2lp.in/lumen/gost/issues/41)
- **Branch:** `feat/41-principio-do-encadeamento-linear-de-migracao-e-contrato-upgrade-md`
- **Autoridade Normativa:** GOST v3.0.0 (`tier: fundamental`)

---

## 1. Contexto & Motivação

A evolução contínua da Metanorma Fundamental GOST v3.0.0 e dos perfis operacionais (como Lilya e Kollontai) impõe rigor na rastreabilidade entre versões consecutivas. Quando um projeto salta versões normativas (ex.: de `3.0.0` para `3.2.0`), a ausência de um encadeamento formal de migração obriga a desenvolvedora ou a Natasha a adivinhar as alterações contratuais por tentativa e erro contra o linter de auditoria.

Para garantir que toda evolução de norma seja auditável e reproduzível, formaliza-se o **Princípio do Encadeamento Linear de Migração**, estabelecendo o artefato canônico `UPGRADE.md` em cada release de norma ou perfil.

---

## 2. Decisão Arquitetural

```mermaid
flowchart LR
    Target["Versão Alvo (ex: 3.2.0/UPGRADE.md)"] -->|"replaces: 3.1.0"| Intermediate["Versão Intermediária (3.1.0/UPGRADE.md)"]
    Intermediate -->|"replaces: 3.0.0"| Installed["Versão Instalada (3.0.0)"]
    Installed -->|"Elo fechado"| Synthesizer["Sintetizador Local (.gost/UPGRADE.md)"]
```

### 2.1 O Contrato do `UPGRADE.md`
Toda versão imutável de norma ou perfil (`tier: fundamental`, `strategic`, `tactical` ou `operational`) DEVE publicar o artefato `UPGRADE.md` em sua raiz pública versionada (`{base_url}/{version}/UPGRADE.md`).

O artefato DEVE conter Frontmatter YAML estrito com os campos:
```yaml
---
standard: "gost"               # identificador único da norma ou perfil
tier: "fundamental"            # fundamental | strategic | tactical | operational
version: "3.2.0"               # versão semântica imutável da release
replaces: "3.1.0"              # versão imediatamente anterior obrigatória
breaking: true                 # booleano indicando presença de quebras contratuais
---
```

*Nota:* Para a versão inaugural da norma (`0.1.0` ou `1.0.0`), o campo `replaces` deve ser explicitamente `null`.

### 2.2 Anatomia Padronizada do Delta
O corpo do documento `UPGRADE.md` deve estruturar-se em quatro seções canônicas:
1. **Quebras de Contrato (*Breaking Changes*):** Requisitos que deixaram de ser aceitos ou novos requisitos de cumprimento obrigatório.
2. **Mutação de Regras Declarativas:** Regras adicionadas (`+`), removidas (`-`) ou modificadas (`~`) no catálogo `.rules/rules.toml`.
3. **Ações Manuais Necessárias:** Alterações de arquivos, remoção de legados ou reconfigurações exigidas antes da validação.
4. **Ações Automatizáveis via Ferramenta:** Instruções e mutações passíveis de execução autônoma pelo Maestro local (`cccp migrate`).

### 2.3 Algoritmo Determinístico de Resolução Reversa no Cliente
Quando uma ferramenta cliente (como o Maestro local) planeja ou executa a migração da `versao_atual` para a `versao_alvo`:
1. Consulta `{base_url}/versions.json` para validar a existência da `versao_alvo`.
2. Baixa `{base_url}/{versao_alvo}/UPGRADE.md` e inspeciona o campo `replaces`.
3. Se `replaces == versao_atual`: o elo está concluído.
4. Se `replaces > versao_atual`: empilha o documento e busca recursivamente `{base_url}/{replaces}/UPGRADE.md`.
5. Se `replaces < versao_atual` ou elo inexistente: aborta com erro de topologia linear.
6. Limite de segurança: profundidade máxima de 20 elos e detecção de ciclos para impedir recursão infinita.
7. Síntese local: inverte a pilha e concatena os deltas em ordem cronológica ascendente gerando o guia consolidado em `.gost/UPGRADE.md`.

---

## 3. Árvore de Decisões e Alternativas Descartadas (Para a Natasha)

- **Alternativa Descartada 1: Utilizar apenas o `CHANGELOG.md` na raiz do repositório da norma.**
  - *Motivo do Descarte:* O `CHANGELOG.md` mistura histórico de desenvolvimento, correções de documentação, refatorações internas e notas gerais. O `UPGRADE.md` é estritamente focado no contrato de consumo do desenvolvedor/projeto regulado.
- **Alternativa Descartada 2: Confiar unicamente na ordenação do array em `versions.json`.**
  - *Motivo do Descarte:* `versions.json` lista apenas versões disponíveis, mas não garante a relação causal e cronológica de substituição (`replaces`), permitindo saltos acidentais entre ramos incompatíveis.
- **Alternativa Descartada 3: Formato livre em texto sem frontmatter estruturado.**
  - *Motivo do Descarte:* Impediria a interpretação determinística por ferramentas automatizadas (como o `cccp`), forçando análise heurística frágil.

---

## 4. Critérios de Aceite e Matriz de Testes (Fase 4 - Red Test)

1. `test_upgrade_contract_declaration_in_spec`:
   - Verifica se a seção `Princípio do Encadeamento Linear de Migração` está positivada em `SPEC.md`.
   - Verifica presença da menção compulsória ao artefato `UPGRADE.md`, campo `replaces` e frontmatter YAML.
2. `test_upgrade_contract_parity_in_specs_pt`:
   - Garante paridade textual estrita entre `SPEC.md` e `specs/pt/SPEC.md`.
3. `test_upgrade_template_presence`:
   - Valida a presença de um modelo oficial de `UPGRADE.md` em `upgrades/` ou `templates/` com o frontmatter normatizado.

---

## 5. Status e Resultados da Validação
- Status: Aprovado no Quality Gate (Fase 8).
- `SPEC.md`, `specs/pt/SPEC.md` e `specs/en/SPEC.md` atualizados em estrita paridade com o Princípio do Encadeamento Linear de Migração.
- Template normativo criado em `upgrades/TEMPLATE.md` com validação de frontmatter YAML (`replaces`, `standard`, `tier`, `version`, `breaking`) e as 4 seções estruturadas de delta.
- Suíte `test_upgrade_contract_spec.sh`, `test_fundamental_spec.sh` e `test_spec_conformance.sh` 100% verdes com testes de mutação aprovados.
