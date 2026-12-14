# Registro de auditoria final F0.1 — candidato

tipo: evidencia
data: 2026-12-14
agente: codex
tags: [dz23/auditoria, F0.1, final]

Este arquivo registra o escopo e os artefatos candidatos; o resultado de cada
rodada deve ser preenchido somente depois de o commit candidato ser auditado.
O Codex não é contado como auditor. Os arquivos dos
pareceres permanecem no vault local; os SHA256 permitem correlacionar o
artefato consultado sem copiar a resposta inteira para o repositório.

| Auditor | Desenvolvedor/provedor | Modelo solicitado | Projeto da rodada | Resultado | Parecer no vault | SHA256 do parecer |
|---|---|---|---|---|---|
| DeepSeek | DeepSeek API | `deepseek-flash` | `dyad-f0-01-final-deepseek-last-2` | APROVADO | `2026-12-14-114522-252-90d660-dyad-f0-01-final-deepseek-last-qwen-adversarial.md` | `56b84631167c8458f0d06cd3900d6269578ec358685f91b42071346b297dcbb2` |
| Qwen | Qwen/DashScope API | `qwen3.7-max` | `dyad-f0-01-final-qwen37-last` | APROVADO | `2026-12-14-114311-967-9d859e-dyad-f0-01-final-qwen37-last-qwen-adversarial.md` | `fb6e23b43db97105bc33a97e8c6b0b048bbd788d64aab23c8c7c355ccb8052d1` |

Registro pós-auditoria do candidato `25fc7b3c`: a configuração de seleção de provedor usa DeepSeek API quando
`DZ23_REVIEWER` não está definido e Qwen/DashScope API quando
`DZ23_REVIEWER=qwen`; os modelos acima foram copiados do metadado técnico
observado na saída das rodadas. Este registro é posterior aos pareceres e não
é apresentado como parte da árvore auditada do candidato.

EVIDENCE: `sh scripts/test-dz23-hooks.sh` -> exit 0; dezesseis cenários passaram,
incluindo HTTPS/SSH do fork, upstream, bypass por `@`, esquema HTTP,
namespace externo e deleção.

Limitação: Gemini não foi executado nesta sessão porque sua integração não
está validada no ambiente. A autorização exige dois revisores independentes;
DeepSeek e Qwen 3.7 Max satisfazem este lote. Gemini permanece auditor
disponível para rodadas futuras quando a capacidade for validada.
