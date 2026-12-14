# Patches do fork DZ23

O patch de guardrails locais (`.githooks/pre-push` e
`scripts/enable-dz23-hooks.ps1`) foi aplicado no escopo DZ23; ele não altera o
runtime do Dyad e deve ser preservado durante ressincronizações.

| Arquivos | Commit | Verificação | Revisão |
|---|---|---|---|
| `.githooks/pre-push`, `scripts/enable-dz23-hooks.ps1`, `scripts/test-dz23-hooks.sh`, `.gitattributes` | `25fc7b3c` (candidato auditado) | `sh scripts/test-dz23-hooks.sh` | DeepSeek + Qwen aprovados; fechamento pós-auditoria |

Quando um arquivo fora de `src/dz23/*` for alterado, registrar aqui:

| Arquivo | Motivo | Commit | Testes | Revisão |
|---|---|---|---|---|
