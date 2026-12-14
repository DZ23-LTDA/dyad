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
- Gemini via API Gemini.
- Qwen via API Qwen somente quando o modelo real estiver identificado no
  metadado técnico do parecer.

## Escopo do envio

- apenas o diff da fatia em revisão;
- apenas documentos e código necessários ao critério;
- nenhum diretório de trabalho completo;
- nenhum segredo, credencial ou dado pessoal;
- nenhum arquivo omitido pelo filtro pode ser considerado revisado.

## Evidência da autorização

EVIDENCE: prefixos dos hashes SHA-256 da autorização original (`C5A9C7F2`) e
da cópia operacional (`D777ED87`) registrados no checkpoint da fatia; o hash
deste registro não é declarado dentro do próprio arquivo. A cópia operacional
detalhada está em
`docs/goal/autorizacao-permanente.md`.

## Regra de independência

O Codex não conta como auditor. Cada parecer deve registrar o desenvolvedor e
o modelo que respondeu; dois pareceres do mesmo desenvolvedor não fecham o
lote.
