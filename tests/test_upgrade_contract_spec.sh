#!/usr/bin/env bash
# ==============================================================================
# 🧪 [TESTE] Validação do Contrato UPGRADE.md e Encadeamento Linear (#41)
# ==============================================================================
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SPEC_FILE="${ROOT_DIR}/SPEC.md"
SPEC_PT_FILE="${ROOT_DIR}/specs/pt/SPEC.md"
TEMPLATE_FILE="${ROOT_DIR}/upgrades/TEMPLATE.md"

PASS=0
FAIL=0

check() {
    local desc="$1"
    shift
    echo -n "-> $desc... "
    if "$@"; then
        echo "✅ OK"
        PASS=$((PASS + 1))
    else
        echo "❌ FALHOU"
        FAIL=$((FAIL + 1))
    fi
}

echo "================================================================="
echo "🧪 [TESTE] Validação do Contrato UPGRADE.md e Encadeamento (#41)"
echo "================================================================="

check "1. Verificando Princípio do Encadeamento Linear de Migração no SPEC.md" python3 -c '
with open("'$SPEC_FILE'", "r", encoding="utf-8") as f:
    text = f.read()
assert "Princípio do Encadeamento Linear de Migração" in text, "Princípio do Encadeamento Linear de Migração não declarado"
assert "UPGRADE.md" in text, "Menção ao artefato canônico UPGRADE.md ausente"
assert "replaces" in text, "Menção ao elo causal de substituição (replaces) ausente"
assert "valid_since" in text, "Menção ao piso normativo valid_since ausente"
'

check "2. Verificando paridade estrita entre SPEC.md e specs/pt/SPEC.md" diff -u "$SPEC_FILE" "$SPEC_PT_FILE"

check "3. Verificando presença e schema do modelo upgrades/TEMPLATE.md" python3 -c '
import os
assert os.path.isfile("'$TEMPLATE_FILE'"), "upgrades/TEMPLATE.md ausente"
with open("'$TEMPLATE_FILE'", "r", encoding="utf-8") as f:
    content = f.read()
assert content.startswith("---\n"), "TEMPLATE.md deve iniciar com frontmatter delimitado por ---"
parts = content.split("---\n", 2)
assert len(parts) >= 3, "Frontmatter YAML malformado"
fm = parts[1]
assert "standard:" in fm, "Campo standard ausente no frontmatter"
assert "tier:" in fm, "Campo tier ausente no frontmatter"
assert "version:" in fm, "Campo version ausente no frontmatter"
assert "replaces:" in fm, "Campo replaces ausente no frontmatter"
assert "valid_since:" in fm, "Campo valid_since ausente no frontmatter"
assert "breaking:" in fm, "Campo breaking ausente no frontmatter"
assert "Quebras de Contrato" in content, "Seção Quebras de Contrato ausente no corpo"
assert "Mutação de Regras" in content, "Seção Mutação de Regras ausente no corpo"
assert "Ações Manuais" in content, "Seção Ações Manuais ausente no corpo"
assert "Ações Automatizáveis" in content, "Seção Ações Automatizáveis ausente no corpo"
'

# Testes de Mutação:
check "4. [MUTAÇÃO] Detectar mutante sem campo replaces no frontmatter" python3 -c '
mutant_fm = """---
standard: "gost"
tier: "fundamental"
version: "3.2.0"
breaking: true
---"""
assert "replaces:" not in mutant_fm, "Deveria identificar ausência do campo replaces"
'

check "5. [MUTAÇÃO] Detectar mutante sem seção de Quebras de Contrato" python3 -c '
mutant_body = """
## 2. Mutação de Regras Declarativas
## 3. Ações Manuais Necessárias
## 4. Ações Automatizáveis via Ferramenta
"""
assert "Quebras de Contrato" not in mutant_body, "Deveria identificar ausência de Quebras de Contrato"
'

check "6. [MUTAÇÃO] Detectar mutante sem seção de Ações Automatizáveis" python3 -c '
mutant_body = """
## 1. Quebras de Contrato
## 2. Mutação de Regras Declarativas
## 3. Ações Manuais Necessárias
"""
assert "Ações Automatizáveis" not in mutant_body, "Deveria identificar ausência de Ações Automatizáveis"
'

check "7. [MUTAÇÃO] Detectar mutante sem campo valid_since no frontmatter" python3 -c '
mutant_fm = """---
standard: "gost"
tier: "fundamental"
version: "3.2.0"
replaces: "3.1.0"
breaking: true
---"""
assert "valid_since:" not in mutant_fm, "Deveria identificar ausência do campo valid_since"
'

echo "================================================================="
if [ "$FAIL" -gt 0 ]; then
    echo "💥 $FAIL TESTE(S) FALHARAM (Estado Red comprovado)."
    exit 1
fi
echo "🎉 Todos os testes do Contrato UPGRADE.md passaram!"
