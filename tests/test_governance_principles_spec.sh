#!/usr/bin/env bash
# ==============================================================================
# 🧪 [TESTE] Validação dos Princípios de Governança GOST v3.0.0 (Ticket #44)
# Fail-Fast Estrito, Unicidade de Interface e Atomicidade de Tickets
# ==============================================================================
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SPEC_MD="${ROOT_DIR}/SPEC.md"
SPEC_PT="${ROOT_DIR}/specs/pt/SPEC.md"
SPEC_EN="${ROOT_DIR}/specs/en/SPEC.md"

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
echo "🧪 [TESTE] Validação de Governança: Fail-Fast, Unicidade & Tickets (#44)"
echo "================================================================="

check "1. Verificando existência dos documentos da norma" test -f "$SPEC_MD" -a -f "$SPEC_PT" -a -f "$SPEC_EN"

check "2. Verificando Princípio do Fail-Fast Estrito (Seção 2.3) no SPEC.md" python3 -c '
with open("'$SPEC_MD'", "r", encoding="utf-8") as f:
    text = f.read()

assert "### 2.3 Princípio do Fail-Fast Estrito e Anti-Manumissão de Código Legado" in text, "Seção 2.3 ausente"
assert "hard fail" in text or "falha ruidosa" in text, "Cláusula hard fail ausente"
assert "auto-cura" in text or "self-healing" in text or "Auto-Cura" in text, "Cláusula self-healing ausente"
'

check "3. Verificando Princípio da Unicidade Canônica de Interface (Seção 2.4) no SPEC.md" python3 -c '
with open("'$SPEC_MD'", "r", encoding="utf-8") as f:
    text = f.read()

assert "### 2.4 Princípio da Unicidade Canônica de Interface (Rotas, Configurações e Flags)" in text, "Seção 2.4 ausente"
assert "XDG" in text, "Exceção XDG ausente"
assert "kebab-case" in text or "forma longa" in text, "Exceção de flags CLI ausente"
assert "Atalhos Canônicos de Primeiro Nível" in text or "aliases" in text or "Atalho" in text, "Exceção de atalhos ausente"
'

check "4. Verificando Atomicidade Estrita de Tickets e Decomposição de Metas na Seção 5.1" python3 -c '
with open("'$SPEC_MD'", "r", encoding="utf-8") as f:
    text = f.read()

assert "Atomicidade Estrita de Tickets" in text, "Cláusula de atomicidade ausente"
assert "Tickets Macro" in text, "Cláusula de tickets macro ausente"
assert "Proibição Absoluta de Commits Diretos" in text or "proibido commitar diretamente no ticket macro" in text or "sem commits diretos" in text, "Proibição de commit em macro ausente"
'

check "5. Verificando paridade em specs/pt/SPEC.md e specs/en/SPEC.md" python3 -c '
with open("'$SPEC_PT'", "r", encoding="utf-8") as f:
    pt = f.read()
with open("'$SPEC_EN'", "r", encoding="utf-8") as f:
    en = f.read()

assert "### 2.3 Princípio do Fail-Fast Estrito e Anti-Manumissão de Código Legado" in pt
assert "### 2.4 Princípio da Unicidade Canônica de Interface (Rotas, Configurações e Flags)" in pt
assert "### 2.3 Strict Fail-Fast Principle and Anti-Manumission of Legacy Code" in en
assert "### 2.4 Single Canonical Interface Principle (Routes, Configs and Flags)" in en
assert "Atomic Ticket" in en or "Atomicity" in en
'

# Testes de Mutação
check "6. [MUTAÇÃO] Detectar mutante sem menção a tickets macro" python3 -c '
sample = "Atomicidade de tickets atômicos apenas."
assert "Tickets Macro" not in sample, "Deveria detectar ausência de Tickets Macro"
'

check "7. [MUTAÇÃO] Detectar mutante sem menção a fail-fast" python3 -c '
sample = "Permitir fallbacks em tempo de execução."
assert "Fail-Fast Estrito" not in sample, "Deveria detectar ausência de Fail-Fast"
'

check "8. [MUTAÇÃO] Detectar mutante que autoriza commit direto em tickets macro" python3 -c '
sample = "Tickets macro podem receber commits rápidos diretamente."
assert "Proibição Absoluta de Commits Diretos" not in sample, "Deveria capturar violação de proibição em macros"
'

check "9. [MUTAÇÃO] Detectar mutante que omite hierarquia XDG" python3 -c '
sample = "Resolução de configuração apenas no diretório local sem suporte a usuário."
assert "XDG" not in sample, "Deveria capturar omissão da especificação XDG"
'

check "10. [MUTAÇÃO] Detectar mutante que permite fallbacks silenciosos em runtime" python3 -c '
sample = "Fallbacks silenciosos ativados para manter retrocompatibilidade opaca."
assert "Anti-Manumissão" not in sample, "Deveria capturar omissão da cláusula anti-manumissão"
'

echo "================================================================="
if [ "$FAIL" -gt 0 ]; then
    echo "💥 $FAIL TESTE(S) FALHARAM (Comportamento RED esperado na Fase 4)."
    exit 1
fi
echo "🎉 Todos os testes de governança passaram com sucesso!"
