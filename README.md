# GOST — Padrão Técnico para Repositórios Abertos

> **Norma Técnica Canônica para Arquitetura de Repositórios, Governança, Ciclo DD-TDD e Qualidade de Software.**

O **GOST** (General Open Source Standard) é uma especificação aberta que estabelece requisitos de higiene de diretórios, metadados canônicos, governança via Maestro CLI e o ciclo rigoroso de **Documentation-Driven & Test-Driven Development (DD-TDD)** em 9 fases determinísticas.

---

## 📑 Navegação e Especificações

* **[Norma Técnica Canônica (`SPEC.md`)](./SPEC.md)**: Metanorma Fundamental (`3.3.0`) — [Portal](https://gost.2lp.in/3.3.0/RULES.md).
* **[Regras Determinísticas (`specs/rules.toml`)](./specs/rules.toml)**: Catálogo auditável em Lua ([`3.3.0/RULES.toml`](https://gost.2lp.in/3.3.0/RULES.toml)) e [documentação](./docs/rules/).
* **[Contrato de Migração (`upgrades/TEMPLATE.md`)](./upgrades/TEMPLATE.md)**: Encadeamento linear `UPGRADE.md` e catálogo `versions.json`.
* **[Vitrine Web (`site/`)](./site/index.html)**: Portal versionado e artefatos públicos (`3.0.0`, `3.1.0`, `3.2.0`, `3.3.0`).

---

## 🏛️ Governança e Metadados

1. **Papéis Cooperantes:** Abastecimento/forja (`new`, `ticket`, `catalog`), Maestro local (`start`, `commit`, `hygiene`, `close`, `merge`, `push`) e Validador (`check`).
2. **Ciclo DD-TDD (9 Fases):** Ticket $\to$ Branch $\to$ Spec $\to$ Red $\to$ Green $\to$ Refactor $\to$ Mutation $\to$ Hygiene $\to$ Close.
3. **Anatomia `.gost/`:** `.gost/profile.toml` (SSOT declarativa), `.gost/GOST.md`, `.gost/rules.toml`, `.gost/metadata.json` e `.gost/delivery.toml`.
4. **Pureza de Domínio (GOST-27):** Zero I/O no Core de negócio e adaptadores em memória obrigatórios para testes instantâneos.

---

## 📄 Licenciamento e Mapeamento de Satélites

* **Especificação Técnica e Textos Normativos:** [CC-BY-SA-4.0](./LICENSE).
* **Esquemas JSON, Metadados e Templates:** [CC0-1.0](https://creativecommons.org/publicdomain/zero/1.0/).
* **Identidade Visual, Insígnias e Marcas (`site/assets/`, `LICENSE-LOGO`):** [CC-BY-ND-4.0](./LICENSE-LOGO).

---

Feito com amor travesti.
