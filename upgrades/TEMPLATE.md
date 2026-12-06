---
standard: "gost"
tier: "fundamental"
version: "X.Y.Z"
replaces: "A.B.C"
valid_since: "A.B.C"
breaking: false
---

# Guia de Migração: Norma {standard} {replaces} ➔ {version}

Este documento consolida as alterações contratuais e os passos operacionais para elevar um repositório regulado da versão `{replaces}` para `{version}`.

---

## 1. Quebras de Contrato (*Breaking Changes*)

- Descreva requisitos eliminados, substituídos ou novos mandatos estritos (*MUST*).

---

## 2. Mutação de Regras Declarativas (`.gost/rules.toml`)

- **Adicionadas (+):**
  - `GOST-XXX`: Descrição da nova regra.
- **Removidas (-):**
  - `GOST-YYY`: Motivo da descontinuação.
- **Modificadas (~):**
  - `GOST-ZZZ`: Alteração de escopo, severidade ou script de validação.

---

## 3. Ações Manuais Necessárias

Passos que exigem intervenção humana antes de executar a auditoria de conformidade:
1. Renomeação de arquivos ou reestruturação de diretórios.
2. Atualização de variáveis de ambiente ou configurações de pipeline.

---

## 4. Ações Automatizáveis via Ferramenta

Mutações passíveis de execução autônoma pelo Maestro local (`cccp upgrade`):
- `cccp profile set <novo-perfil>`: Sincronização do manifesto `.gost/profile.toml`.
- `cccp profile assemble`: Recompilação do catálogo em cascata `.gost/rules.toml` e `.gost/GOST.md`.
