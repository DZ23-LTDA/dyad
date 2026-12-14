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
| DeepSeek | DeepSeek API | fornecido pelo parecer | rodada final pendente | AGUARDANDO_AUDITORIA | a preencher após a rodada | a preencher após a rodada |
| Qwen | Qwen/DashScope API | fornecido pelo parecer | rodada final pendente | AGUARDANDO_AUDITORIA | a preencher após a rodada | a preencher após a rodada |

EVIDENCE: a configuração de seleção de provedor usa DeepSeek API quando
`DZ23_REVIEWER` não está definido e Qwen/DashScope API quando
`DZ23_REVIEWER=qwen`; o modelo efetivo deve ser copiado do metadado da
resposta externa após a execução. O SHA do candidato é mantido fora deste registro
para evitar circularidade criptográfica; a rodada deve registrar o SHA do
diff no parecer externo.

EVIDENCE: `sh scripts/test-dz23-hooks.sh` -> exit 0; quinze cenários passaram,
incluindo HTTPS/SSH do fork, upstream, bypass por `@`, esquema HTTP,
namespace externo e deleção.

Limitação: Gemini não foi executado nesta sessão porque sua integração não
está validada no ambiente. A autorização exige dois revisores independentes;
DeepSeek e Qwen 3.7 Max satisfazem este lote. Gemini permanece auditor
disponível para rodadas futuras quando a capacidade for validada.
