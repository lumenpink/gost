---
standard: "gost"
tier: "fundamental"
version: "3.1.0"
replaces: "3.0.0"
valid_since: "3.0.0"
breaking: true
---

# Guia de Migração: Norma GOST 3.0.0 ➔ 3.1.0

Este documento consolida as alterações contratuais e os passos operacionais para elevar um repositório regulado da versão `3.0.0` para `3.1.0`.

---

## 1. Quebras de Contrato (*Breaking Changes*)

- **Substituição definitiva de `.rules/profile.toml` e `GOSTVER` por `.gost/profile.toml`:** A declaração de perfil, versão imutável, linguagens e idiomas passa a residir exclusivamente em `.gost/profile.toml` (chaves na raiz: `url`, `version`, `languages`, `locales`).
- **Links normativos estritamente versionados:** Referências a normas sem versão (ex.: `https://gost.2lp.in` ou `profile.md` sem versão) foram abolidas em favor de URLs imutáveis `{base_url}/{version}/RULES.md`.

---

## 2. Mutação de Regras Declarativas (`.gost/rules.toml`)

- **Modificadas (~):**
  - `GOST-001` (`RULES-PROFILE-REQUIRED`): Passa a exigir exclusivamente `.gost/profile.toml` não vazio, com `docs_url` apontando para `https://gost.2lp.in/3.1.0/rules/GOST-001`.

---

## 3. Ações Manuais Necessárias

1. Remover eventuais arquivos legados `GOSTVER` e o diretório `.rules/` da raiz do repositório.
2. Garantir que `.gost/profile.toml` declare `url`, `version` e `languages` em chaves na raiz.

---

## 4. Ações Automatizáveis via Ferramenta

- `cccp gost setup`: Migra `GOSTVER`/`.rules/` para `.gost/profile.toml` e compila `.gost/GOST.md` + `.gost/rules.toml`.
- `cccp profile upgrade`: Atualiza a versão em `.gost/profile.toml` e remonta as regras em cascata.
