# GOST-001 — RULES-PROFILE-REQUIRED

## Severidade
`ERROR` (Bloqueante)

## Escopo
`root`

## Descrição do Requisito
O repositório deve conter um arquivo `.gost/profile.toml` não vazio declarando seu perfil normativo, versão e linguagens.

## Caso Prático de Erro
O motor de governança emite `[FAIL] GOST-001` quando o arquivo `.gost/profile.toml` não é encontrado no projeto ou quando o seu conteúdo está vazio.

## Como Resolver
1. Crie o arquivo `.gost/profile.toml` no repositório (ou execute `cccp gost setup`).
2. Declare a URL base do perfil, a versão imutável e as linguagens (ex.: `url = "https://lilya.2lp.in"`, `version = "2.3.0"`, `languages = ["rust"]`).
3. Re-execute o comando de verificação para certificar-se da conformidade.

## Desativação Declarativa
Regras fundamentais de integridade constitucional não admitem desativação declarativa arbitrária.
