# ADR-DZ23-001 — Estrutura do fork DZ23

Status: PROPOSTA TÉCNICA F0.1 · Data: 2026-12-14

## Contexto

O produto será construído sobre o fork `DZ23-LTDA/dyad`, preservando a
possibilidade de sincronização com `dyad-sh/dyad`. A fonte de verdade da
autorização do dono fica fora do checkout. O checkout contém somente registros
sanitizados exigidos pelo Goal, sem caminhos pessoais, credenciais ou dados
pessoais. Parallax e RTK permanecem fora do checkout do produto até as fases de
inventário e integração previstas no Goal.

## Decisão

- `origin` do checkout do produto é `https://github.com/DZ23-LTDA/dyad.git`.
- `upstream` é `https://github.com/dyad-sh/dyad.git`.
- `main` do fork permanece espelho do upstream.
- O desenvolvimento DZ23 ocorre em branches `dz23/*`.
- A branch base de integração é `dz23/main`.
- Cada fatia usa branch própria, iniciando por `dz23/f0-01-repository-origin`.
- Código DZ23 novo será colocado em `src/dz23/*`; alterações em arquivos
  existentes do Dyad serão registradas em `docs/fork-patches.md`.
- ZIPs, `node_modules`, binários, instaladores e artefatos gerados não fazem
  parte do repositório do produto; fixtures ZIP já versionadas pelo upstream
  são mantidas até uma decisão específica de remoção.

## Evidência

EVIDENCE: `git remote -v`, `git rev-parse HEAD`, refs de `origin/main` e
`upstream/main` | os três refs estão em
`35500f6c53e1d658e318c4360706e69bd7566c50` | `docs/goal/evidence/F0.1/remote-and-pins.txt`

## Consequências

- O fork pode receber alterações DZ23 sem contaminar a `main` espelho.
- A sincronização futura deve comparar o SHA do upstream e os patches listados.
- O Parallax não é mesclado durante F0.1.
- A autorização de auditoria não concede aprovação de parecer: ela apenas
  autoriza o envio do diff sanitizado. Elegibilidade, custo e execução seguem
  as condições do plano e ficam registrados em `pendencias-dono.md` quando
  dependerem de decisão humana.
- O aceite desta proposta técnica é do processo de auditoria; não representa
  assinatura formal do dono nem aprovação de release.
