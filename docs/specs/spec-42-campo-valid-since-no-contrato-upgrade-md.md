# Especificação Técnica — Ticket #42: Campo valid_since no Contrato UPGRADE.md

- **Ticket:** [#42](https://gambi.2lp.in/lumen/gost/issues/42)
- **Branch:** `feat/42-adicionar-campo-valid-since-ao-contrato-upgrade-md`
- **Autoridade Normativa:** GOST v3.0.0 (`tier: fundamental`)

---

## 1. Contexto & Motivação

O Princípio do Encadeamento Linear de Migração (Ticket #41) estabeleceu o artefato `UPGRADE.md` e o elo causal `replaces`. No entanto, em um ecossistema maduro com versões históricas pré-existentes (como GOST 1.4.0 e 1.5.0), não existem artefatos `UPGRADE.md` retroativos para versões já congeladas.

Sem um ponto de corte inferior formalizado, a ferramenta de resolução tentaria buscar recursivamente versões inexistentes na rede, resultando em múltiplos erros `404 Not Found` e ambiguidade entre falhas de rede e o fim da trilha histórica.

---

## 2. Decisão Arquitetural

### 2.1 Especificação do Campo `valid_since`
Adiciona-se o campo compulsório `valid_since` ao Frontmatter YAML do artefato `UPGRADE.md`:

```yaml
---
standard: "gost"               # identificador único da norma ou perfil
tier: "fundamental"            # fundamental | strategic | tactical | operational
version: "3.2.0"               # versão semântica imutável da release
replaces: "3.1.0"              # versão imediatamente anterior substituída
valid_since: "2.0.0"           # versão mínima a partir da qual a cadeia contínua é válida
breaking: true                 # booleano indicando presença de quebras contratuais
---
```

### 2.2 Comportamento do Resolvedor no Cliente
Ao iniciar a resolução da migração:
1. O resolvedor inspeciona o campo `valid_since` da versão alvo.
2. Se `versao_instalada < valid_since`:
   - A busca na rede é imediatamente abortada sem efetuar requisições redundantes.
   - Emite-se um diagnóstico orientativo informando que a versão instalada pertence à era legada e requer alinhamento manual prévio para a versão indicada em `valid_since`.
3. Se `versao_instalada >= valid_since`:
   - A cadeia linear segue a resolução reversa recursiva via `replaces` até atingir a versão instalada ou `replaces: null`.

---

## 3. Árvore de Decisões e Alternativas Descartadas (Para a Natasha)

- **Alternativa Descartada 1: Flag booleana `chain_root: true/false`.**
  - *Motivo do Descarte:* Redundância desnecessária. O término da cadeia já é identificado naturalmente por `replaces: null` ou pelo piso numérico delimitado por `valid_since`.
- **Alternativa Descartada 2: Publicar retrospectivamente artefatos UPGRADE.md para versões já arquivadas.**
  - *Motivo do Descarte:* Violação da imutabilidade das releases publicadas da norma.
- **Alternativa Descartada 3: Tratar HTTP 404 como critério de fim de cadeia.**
  - *Motivo do Descarte:* Induz a Natasha e as ferramentas a falsos positivos, confundindo indisponibilidade temporária de rede ou CDN com o término legítimo do histórico suportado.

---

## 4. Critérios de Aceite e Matriz de Testes (Fase 4 - Red Test)

1. `test_valid_since_presence_in_spec`:
   - Verifica se a Seção 2.2 de `SPEC.md` define expressamente o campo `valid_since` no frontmatter YAML do `UPGRADE.md`.
2. `test_valid_since_parity_in_specs`:
   - Verifica presença de `valid_since` em `specs/pt/SPEC.md` e `specs/en/SPEC.md`.
3. `test_valid_since_in_template`:
   - Valida que `upgrades/TEMPLATE.md` contém `valid_since:` no frontmatter.

---

## 5. Status e Resultados da Validação
- Status: Aprovado no Quality Gate (Fase 8).
- `SPEC.md`, `specs/pt/SPEC.md` e `specs/en/SPEC.md` atualizados em paridade estrita com o campo `valid_since` e regras de corte para versões anteriores à baseline.
- Template normativo atualizado em `upgrades/TEMPLATE.md` contendo `valid_since:` no frontmatter YAML.
- Suíte `test_upgrade_contract_spec.sh`, `test_fundamental_spec.sh` e `test_spec_conformance.sh` 100% aprovados, incluindo mutações contra ausência de `valid_since`.
