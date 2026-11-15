# Especificação Técnica: Purgar Fallback para GOSTVER na Regra GOST-001 (Ticket #43)

- **Ticket:** [#43](https://gambi.2lp.in/lumen/gost/issues/43)
- **Branch:** `fix/43-purgar-fallback-para-gostver-na-regra-gost-001`
- **Autoridade Normativa:** GOST v3.0.0 (`tier: fundamental`, Seção 1)

---

## 1. Contexto & Motivação

O princípio constitucional de **Fail-Fast** determina que a metanorma fundamental deve ser rígida, determinística e livre de camadas implícitas de tolerância. No Ticket #38, a regra fundamental `GOST-001` foi rebatizada como `RULES-PROFILE-REQUIRED` para consagrar a transição rumo à arquitetura desacoplada sob `.rules/profile.toml`.

Entretanto, foi introduzido um desvio no script Lua de validação: permitiu-se a leitura de `GOSTVER` caso `.rules/profile.toml` estivesse ausente. Essa condescendência retarda a percepção de erro pelos repositórios dependentes, cria duplicidade na fonte de verdade e esconde dívida técnica da Natasha.

---

## 2. Decisão Arquitetural

### 2.1 Eliminação Absoluta do Fallback
O script Lua da regra `GOST-001` em `specs/rules.toml` deve validar **exclusivamente** o manifesto canônico `.rules/profile.toml`:

```lua
local has_profile = gost.file_exists(".rules/profile.toml")
if not has_profile then
    return false, "ERR_RULES_PROFILE_MISSING", {}
end
local content = gost.read_file(".rules/profile.toml")
if not content or #content:match("^%s*(.-)%s*$") == 0 then
    return false, "ERR_RULES_PROFILE_EMPTY", {}
end
return true
```

### 2.2 Proibição da String GOSTVER no Script
É terminantemente proibido referenciar o arquivo legado `GOSTVER` dentro do script da regra `GOST-001`. A mera presença de `GOSTVER` sem `.rules/profile.toml` deve disparar erro fatal imediato (`ERR_RULES_PROFILE_MISSING`).

---

## 3. Árvore de Decisões e Alternativas Descartadas (Para a Natasha)

- **Alternativa Descartada 1: Emitir warning/depreciação quando GOSTVER for encontrado.**
  - *Motivo do Descarte:* Fere o princípio Fail-Fast estrito ("Ou estamos certos ou não estamos"). Warnings em esteiras CI frequentemente são ignorados, perpetuando o legado.
- **Alternativa Descartada 2: Manter regra satélite GOST-001-LEGACY.**
  - *Motivo do Descarte:* Violação do princípio anti-boilerplate e da cota máxima de 5 axiomas fundamentais da Metanorma GOST v3.0.0.

---

## 4. Critérios de Aceite e Matriz de Testes

1. `test_gost_001_no_gostver_in_script`:
   - O script da regra `GOST-001` em `specs/rules.toml` não deve conter a substring `"GOSTVER"`.
2. `test_gost_001_inspects_only_profile_toml`:
   - O script deve chamar `gost.file_exists(".rules/profile.toml")` e `gost.read_file(".rules/profile.toml")`.
3. `test_mutation_fail_on_gostver_reintroduction`:
   - Um mutante que reintroduz `gost.file_exists("GOSTVER")` deve ser sumariamente capturado e rejeitado pelos testes.

---

## 5. Resultados de Validação (Quality Gate)
- **Suíte Normativa:** Todas as 6 suítes de testes em `tests/*.sh` executadas com 100% de sucesso.
- **Auditoria de Regras:** 9 verificações e testes de mutação aprovados em `tests/test_rules_toml_spec.sh`.
- **Pureza da Regra:** GOST-001 opera com fail-fast absoluto para `.rules/profile.toml`.
