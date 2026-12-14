# Pendências do dono — estado inicial F0.1

tipo: pendencias
data: 2026-12-14
agente: codex
tags: [dz23/pendencias, decisões]

As alternativas abaixo são hipóteses operacionais autorizadas para manter o
modo contínuo. Nenhuma delas é apresentada como assinatura formal, parecer
jurídico, aprovação de produção ou lançamento.

| ID | Alternativa padrão registrada | Estado | Impacto |
|---|---|---|---|
| DP-01 | P2 (dev/PME técnica) primeiro; P3 na V1.x | DEFAULT_REGISTRADA | onboarding e linguagem |
| DP-02 | uso interno DZ23 + beta fechado | DEFAULT_REGISTRADA | modelo comercial e atualização |
| DP-03 | nome provisório interno | DEFAULT_REGISTRADA | marca e instalador |
| DP-04 | excluir `src/pro` do pacote e reescrever somente o necessário | PENDENTE_F0.5 | licença e cronograma |
| DP-05 | API Claude com teto ou binário oficial aberto pelo usuário, conforme elegibilidade | PENDENTE_F0.7 | custo e termos |
| DP-06 | DeepSeek/Qwen desligados por padrão no produto; auditoria externa usa somente diff filtrado sob autorização específica | PENDENTE_DONO_COM_DEFAULT_SEGURO | diversidade de revisores e LGPD |
| DP-07 | não suportar Windows 10 | DEFAULT_REGISTRADA | matriz de testes |
| DP-08 | valor medido no F0.11 × 1,5 | PENDENTE_F0.11 | teto de custo |
| DP-09 | Azure Trusted Signing se elegível | PENDENTE_F6 | assinatura e SmartScreen |
| DP-10 | manter Parallax `v0.4.4` como pin técnico provisório enquanto `pt-br`/`oauth-v1` e licença/proveniência são fechados | DEFAULT_TECNICO_PENDENTE_F0.3_F0.5 | divergência do plano e escopo de integração |
| DP-11 | não integrar Parallax ao produto enquanto houver vulnerabilidade crítica no baseline sem análise/mitigação | PENDENTE_F0.5 | `npm audit` reportou 1 crítica e 10 altas |
| GIT-01 | Proteção server-side para `main`/`dz23/main`, tags e `--no-verify` | PENDENTE_DONO_CONFIG_GITHUB | o hook local não substitui ruleset/branch protection |

EVIDENCE: alternativas extraídas das seções 5 e 23 do plano mestre e
registradas como hipóteses, sem execução de decisão jurídica ou compra.

Nota de escopo DP-06: a autorização de auditoria não habilita DeepSeek/Qwen
como provedores de runtime do produto. Ela é uma exceção operacional limitada
à revisão independente de diffs filtrados, sem segredos ou PII; o produto
continua com esses provedores desligados por padrão até decisão específica.

GIT-02: resolvido tecnicamente em 14/12/2026: `dz23/main` foi criada no fork
via API de criação de ref no SHA-base e o PR #1 foi aberto. Proteção
server-side continua em GIT-01; não foi usado `--no-verify` nem push direto
protegido.
