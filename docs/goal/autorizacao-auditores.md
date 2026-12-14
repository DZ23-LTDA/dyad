# Registro de autorização para auditoria externa

tipo: autorização
data: 2026-12-14
agente: codex
tags: [dz23/auditoria, autorização]

Este arquivo não é uma segunda fonte de autoridade operacional. A autorização
original permanece fora do checkout do produto. Este registro apenas comprova
que o dono autorizou auditorias externas sobre diffs delimitados, depois de
filtrados para remover segredos e dados pessoais.

## Auditores autorizados

- DeepSeek via API DeepSeek.
- Modelo esperado para o runner DeepSeek: `deepseek-flash`, identificado no
  metadado técnico da rodada.
- Gemini via API Gemini.
- Qwen 3.7 Max via API Qwen (`qwen3.7-max`) somente quando o modelo real
  estiver identificado no metadado técnico do parecer.

## Escopo do envio

- apenas o diff da fatia em revisão;
- apenas documentos e código necessários ao critério;
- nenhum diretório de trabalho completo;
- nenhum segredo, credencial ou dado pessoal;
- nenhum arquivo omitido pelo filtro pode ser considerado revisado.

## Evidência da autorização

EVIDENCE: a autorização foi fornecida pelo dono fora do checkout e este
registro delimita somente o escopo de auditoria. Não há auto-hash nem alegação
de que este arquivo prove a autoria da autorização. A cópia operacional
detalhada está em
`docs/goal/autorizacao-permanente.md`.

## Regra de independência

O Codex não conta como auditor. Cada parecer deve registrar o desenvolvedor e
o modelo que respondeu; dois pareceres do mesmo desenvolvedor não fecham o
lote.
