# Auditorias finais F0.1

tipo: evidencia
data: 2026-12-14
agente: codex
tags: [dz23/auditoria, F0.1, final]

Os dois pareceres abaixo foram executados após o commit `4e6394e5`, com o
diff delimitado de F0.1. O Codex não é contado como auditor. Os arquivos dos
pareceres permanecem no vault local; os SHA256 permitem correlacionar o
artefato consultado sem copiar a resposta inteira para o repositório.

| Auditor | Modelo real | Projeto da rodada | Resultado | Parecer no vault | SHA256 do parecer |
|---|---|---|---|---|---|
| DeepSeek | `deepseek-flash` | `dyad-f0-01-qwen37-final-3` | APROVADO | `2026-12-14-111523-686-cb9cf4-dyad-f0-01-qwen37-final-3-qwen-adversarial.md` | `04b1483e01c76e88772e7534a4e9638621183e5be99480626077105c712008ca` |
| Qwen | `qwen3.7-max` | `dyad-f0-01-qwen37-final-4` | APROVADO | `2026-12-14-112050-883-d919c8-dyad-f0-01-qwen37-final-4-qwen-adversarial.md` | `241490b5650eff6013ce1a1b6590738b4e12db9adcc4d24ff86421125da8bd2a` |

EVIDENCE: o script `qwen-review.mjs` identificou `deepseek-flash` na rodada
DeepSeek e `qwen3.7-max` na rodada Qwen; ambos terminaram com
`VEREDITO: APROVADO` e exit code 0.

EVIDENCE: `sh scripts/test-dz23-hooks.sh` -> exit 0; oito cenários passaram,
incluindo HTTPS/SSH do fork, upstream, bypass por `@`, esquema HTTP,
namespace externo e deleção.

Limitação: Gemini não foi executado nesta sessão porque sua integração não
está validada no ambiente. A autorização exige dois revisores independentes;
DeepSeek e Qwen 3.7 Max satisfazem este lote. Gemini permanece auditor
disponível para rodadas futuras quando a capacidade for validada.
