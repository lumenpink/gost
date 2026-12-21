#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

echo "=== [TEST] Auditoria do Catálogo versions.json e Links Versionados GOST 3.3.0 (#55, #106) ==="

check_site_and_links() {
    local root="$1"
    python3 -c '
import json, os, re

root = "'"$root"'"
vjson = os.path.join(root, "site", "versions.json")
assert os.path.isfile(vjson), "site/versions.json ausente"
with open(vjson, "r", encoding="utf-8") as f:
    cat = json.load(f)
assert cat.get("standard") == "gost", f"standard inesperado: {cat}"
assert cat.get("tier") == "fundamental", f"tier inesperado: {cat}"
assert cat.get("latest") == "3.3.0", f"latest esperado 3.3.0, obtido {cat}"
assert "3.0.0" in cat.get("versions", []) and "3.1.0" in cat.get("versions", []) and "3.2.0" in cat.get("versions", []) and "3.3.0" in cat.get("versions", []), "versions deve conter 3.0.0, 3.1.0, 3.2.0 e 3.3.0"

for legacy in ["SPEC.md", "RULES.md", "RULES.toml", "rules.toml"]:
    assert not os.path.exists(os.path.join(root, "site", legacy)), f"Artefato solto na raiz de site/: {legacy}"

for ver in ["3.0.0", "3.1.0", "3.2.0", "3.3.0"]:
    for fname in ["RULES.md", "RULES.toml"]:
        assert os.path.isfile(os.path.join(root, "site", ver, fname)), f"site/{ver}/{fname} ausente"
assert os.path.isfile(os.path.join(root, "site", "3.3.0", "UPGRADE.md")), "site/3.3.0/UPGRADE.md ausente"

# Verificar ausência de links normativos sem versão em SPEC.md, README.md e site/index.html
unversioned_re = re.compile(r"https://(gost|gosplan|kollontai|lilya)\.2lp\.in(?:/profile\.md)?(?=[)\"\x27\s<]|$)")
for rel in ["SPEC.md", "README.md", "site/index.html"]:
    p = os.path.join(root, rel)
    with open(p, "r", encoding="utf-8") as f:
        content = f.read()
    matches = unversioned_re.findall(content)
    assert not matches, f"Links normativos sem versão detectados em {rel}: {matches}"
'
}

check_site_and_links "$ROOT_DIR"
echo "  [PASS] Catálogo versions.json, rotas versionadas e links auditados com sucesso!"

# Mutação: link sem versão deve ser detectado
python3 -c '
import re
unversioned_re = re.compile(r"https://(gost|gosplan|kollontai|lilya)\.2lp\.in(?:/profile\.md)?(?=[)\"\x27\s<]|$)")
assert unversioned_re.search("Veja https://gost.2lp.in para detalhes")
assert unversioned_re.search("extends: \"https://kollontai.2lp.in/profile.md\"")
assert not unversioned_re.search("Veja https://gost.2lp.in/3.3.0/RULES.md")
'
echo "  [PASS] Mutação de link não-versionado capturada com precisão."
