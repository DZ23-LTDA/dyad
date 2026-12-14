# Baseline F0.2 — Parallax `v0.4.4`

tipo: evidencia
data: 2026-12-14
agente: codex
tags: [dz23/baseline, F0.2, parallax]

Checkout: `<PARALLAX_INVENTORY>` (caminho local omitido dos artefatos)
SHA: `f82d8651a5a23f2a302c07a756310e5e8354fcd2`
Versão: `0.4.4`

| Verificação | Resultado | Evidência |
|---|---|---|
| `npm ci` | PASS | exit 0; 592 pacotes; 36 vulnerabilidades reportadas pelo npm |
| `npm run typecheck` | PASS | três projetos TypeScript concluídos sem erro |
| `npm run lint` | PASS | `oxlint src scripts` concluído sem erro |
| `npm test` | PASS | 22 arquivos, 154 testes |
| `npm run build` | PASS | renderer, main, server e preload gerados |
| `npm run build:web` | PASS | `dist/web` gerado; 2629 módulos transformados |
| `npm run build:plugin` | PASS | `plugins/parallax/server/parallax-mcp.cjs`, 1029 KB |
| `npm run pack:mcpb` | PASS | `release/Parallax-0.4.4.mcpb`, 278.8 KB, SHA1 `7901eafc2850feb6986f120785aeb7612d5475e7` |

O primeiro comando de teste usado foi `npm test -- --runInBand`, que o Vitest
rejeitou com `Unknown option --runInBand`; essa tentativa não é evidência de
falha do produto. A verificação válida foi repetida com `npm test` e passou.

Não executados nesta fatia: `npm run serve`/smoke HTTP, `npm run dist:win`,
baseline dos candidatos `0.4.2`/`0.4.3`, refs ausentes `pt-br`/`oauth-v1`,
SBOM completo e análise jurídica de licenças.
