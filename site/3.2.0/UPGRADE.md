---
standard: "gost"
tier: "fundamental"
version: "3.2.0"
replaces: "3.1.0"
valid_since: "3.0.0"
breaking: true
---

# Guia de Migração: Norma GOST 3.1.0 ➔ 3.2.0

Este documento consolida as alterações contratuais e os passos operacionais para elevar um repositório regulado da versão `3.1.0` para `3.2.0`. A 3.2.0 é a emissão da revisão de 2026-12 (pacote lumen/gost#50, cascata lumen/gost#55): o texto normativo muda, a migração é linear e este elo substitui imediatamente a `3.1.0` (`replaces`), com trilha contínua de migração válida desde a `3.0.0` (`valid_since`).

---

## 1. Quebras de Contrato (*Breaking Changes*)

- **Merge exclusivo da forja (§5.1, cláusula 10):** a integração de branches passa a ser ato exclusivo da forja (PR + merge registrado na API). Merge local por push deixa de ser caminho válido de integração; o commit direto autorizado para `chore`/`ci`/`build` sem código (cláusula 7) **não** é merge e segue válido.
- **Waiver sem referência é inexistente (§14.2):** dispensa de regra só vale com referência ao ticket que a concedeu e o motivo registrados; waiver sem referência não produz efeito. Agentes de IA são expressamente proibidos de criar ou editar waivers.
- **Publicação dos repositórios normativos somente por tag (§10.5):** nos quatro repositórios normativos (`gost`, `gosplan`, `gost-profile-kollontai`, `gost-profile-lilya`), a publicação só dispara em tag `v*`; push comum na `main` não publica texto normativo.

---

## 2. Mutação de Regras Declarativas (`.gost/rules.toml`)

- **Adicionadas (+):** nenhuma regra nova no catálogo fundamental. As regras mecânicas desta revisão vivem nos catálogos das camadas herdeiras e do avaliador (GOSPLAN-012 a GOSPLAN-016, KOLLONTAI-019 e GOST-006 no catálogo do `lunokhod`).
- **Removidas (-):** nenhuma.
- **Modificadas (~):**
  - `GOST-001` a `GOST-005`: `docs_url` passa a apontar para `https://gost.2lp.in/3.2.0/rules/<id>`.

**Novidades normativas sem regra nova neste catálogo:** arquétipos por porte Yoju/Honju/Daikaju (§2.6); exceção delimitada de commit direto na `main` para `chore`/`ci`/`build` sem código (§5.1, cláusula 7); taxonomia formal de tickets (§5.4) e anatomia de macros/épicos (§5.1, cláusula 9, e §5.2); rito do Dia Zero (§5.5); fase 7 obrigatória para `fix` e domínio e portão de prova de vermelho (§5.3, §7.2); diretriz de severidades em camadas (§17); checks fora da forja e publicação pelos serviços de casa (§10.1); publicação dupla de crates com prerelease só no registro interno (§10.6), convenção de nomes `gost-` (§10.6.1), pacotes públicos com leitura anônima e imagens no GHCR (§10.7) e camada de artefatos compilados (§10.8).

---

## 3. Ações Manuais Necessárias

1. Revisar os waivers existentes no repositório: os que não tiverem referência a ticket e motivo passam a não valer (§14.2).
2. Ajustar qualquer automação local que integre branches por push: a integração deve passar a ser PR + merge na forja (§5.1, cláusula 10).
3. Atualizar a declaração de perfil (`.gost/profile.toml`) para a versão 3.2.0 quando a camada operacional adotada (Lilya 2.4.0) for adotada — a adoção é voluntária por repositório e não é condição desta cascata.

---

## 4. Ações Automatizáveis via Ferramenta

- `cccp profile upgrade`: atualiza a versão declarada em `.gost/profile.toml` e remonta as regras em cascata a partir dos elos novos (GOST 3.2.0 → GOSPLAN 1.2.0 → Kollontai 2.4.0 → Lilya 2.4.0).
- `cccp check --strict`: audita a conformidade do repositório contra o catálogo vigente, incluindo o portão de prova de vermelho e a guarda da fase 7.
