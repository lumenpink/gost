---
standard: "gost"
tier: "fundamental"
version: "3.3.0"
replaces: "3.2.0"
valid_since: "3.0.0"
breaking: true
---

# Guia de Migração: Norma GOST 3.2.0 ➔ 3.3.0

Este documento consolida as alterações contratuais e os passos operacionais para elevar um repositório regulado da versão `3.2.0` para `3.3.0`. A 3.3.0 publica as emendas do §4.1 decididas na tranche de 2026-12-21 (gost#101 e gost#89, cascata lumen/gost#106): o texto normativo muda, a migração é linear e este elo substitui imediatamente a `3.2.0` (`replaces`), com trilha contínua de migração válida desde a `3.0.0` (`valid_since`).

---

## 1. Quebras de Contrato (*Breaking Changes*)

- **`versionCode` monotônico sobre todo o histórico de publicação (§4.1, ponto 2):** o código numérico de artefatos Android passa a ser a **contagem total de commits da `main`**, sem zerar em tag estável e sem janela por ciclo. Derivar o código do contador `dev` está aposentado: ele zerava na primeira tag estável e o Android recusava a atualização. Pacote cujo histórico já publicou código maior que a contagem atual da `main` exige **reinstalação manual uma única vez** na adoção; **é proibido** offset, constante de ajuste ou exceção por pacote — a fórmula é absoluta.
- **Bump canônico com ator nomeado (§4.1):** o avanço do `VERSION` após merge na `main` protegida é ato da **esteira do próprio repositório**: branch curta `chore/version-bump-<NNN>` + PR sem ticket (exceção da Cláusula 7) com auto-merge nativo da forja preso ao head exato e CI verde. São vedados push direto com whitelist ou bypass criado para esse fim e ator externo (CD/Kombinat) com credencial de escrita na árvore-fonte.
- **`ERR_BUMP_PUSH` e publicação barrada (§4.1, §2.3):** recusa ou falha ao entregar o bump **DEVE** falhar a esteira com o código `ERR_BUMP_PUSH` (repositório, versão esperada, etapa que recusou, ponteiro para a cláusula). A conferência artefato × `VERSION` passa a **barrar a publicação**: divergência não publica, e o job de publicação falha antes do upload. Anti-laço sem `[skip ci]` manual: quem não gera novo bump é a guarda do job sobre o HEAD `chore(version):`.

## 2. Passos de Migração

1. **Publicadores Android:** recalcular o `versionCode` pela fórmula nova (contagem total de commits da `main`) e conferir contra o maior código já publicado do pacote; se o histórico for maior, planejar a reinstalação manual única nos aparelhos afetados antes da primeira publicação sob a 3.3.0.
2. **Repositórios que distribuem artefato:** adotar o job de bump canônico na própria esteira (branch curta + PR sem ticket + auto-merge nativo no head exato), removendo qualquer bump por hook local, whitelist de push ou ator externo com escrita na árvore-fonte.
3. **Esteiras de publicação:** ligar a guarda anti-laço ao HEAD `chore(version):` (nunca a `[skip ci]` manual) e fazer a conferência artefato × `VERSION` falhar **antes** do upload, com `ERR_BUMP_PUSH` nas recusas de entrega do bump.
4. **Perfis e consumidores:** atualizar o pin da cadeia para GOST `3.3.0` (e, na cascata, GOSPLAN `1.3.0`, Kollontai `2.5.0`, Lilya `2.5.0`) e remontar o material compilado com `cccp profile assemble`.
