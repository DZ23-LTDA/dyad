# Pins F0.2 — componentes e candidatos

tipo: pin
data: 2026-12-14
agente: codex
tags: [dz23/pins, F0.2, parallax]

## Pin candidato atual

| Componente | Versão | Commit/SHA | Origem | Baseline | Estado |
|---|---|---|---|---|---|
| Dyad base | `1.26.0-beta.1` | `35500f6c53e1d658e318c4360706e69bd7566c50` | `DZ23-LTDA/dyad` + upstream | F0.1 origem verificada | CANDIDATO |
| Parallax | `0.4.4` | `f82d8651a5a23f2a302c07a756310e5e8354fcd2` | checkout separado `parallax-inventory` | PASS técnico: typecheck, lint, 154 testes, build, web, plugin, MCPB; risco bloqueante DP-11 | CANDIDATO PROVISÓRIO |
| RTK | `0.49.0` declarada no ZIP | SHA/release oficial não verificados | `rtk-develop.zip` fora do Git | baseline não executado | PENDENTE_F0.5 |

## Candidatos Parallax comparados

| Candidato | Commit | Resultado da inspeção |
|---|---|---|
| referência histórica `0.4.2` | `eae0d3a307487cc31ec60f7ee93b2e25ae6c40e0` | disponível localmente; baseline não executado |
| tag `v0.4.3` | `fc87bba...` (tag anotada `6172ebd...`) | disponível localmente; baseline não executado |
| branch `pt-br` | ausente no clone | comparação não executada |
| branch `oauth-v1` | ausente como ref independente; histórico incorporado em `6c835f2...` | comparação independente não executada |
| tag `v0.4.4` | `f82d8651a5a23f2a302c07a756310e5e8354fcd2` (tag anotada `a69fdce...`) | baseline completo executado; escolhido como candidato |

## Motivo técnico provisório

`v0.4.4` é a release local mais recente e o baseline executado passou nos
gates de compilação, testes, lint, plugin e empacotamento MCPB. A escolha é
técnica/provisória: a divergência com o plano que cita `0.4.3`, a ausência das
refs `pt-br`/`oauth-v1`, a licença MIT e a proveniência de assets ainda exigem
F0.3/F0.5. Nenhum código Parallax foi copiado para o produto nesta fatia.

## Ambiente e riscos

- Node: `v26.13.1`; npm: `11.20.0`.
- `npm ci`: PASS; 592 pacotes instalados.
- `npm audit` no pós-instalação: 36 vulnerabilidades (7 low, 18 moderate,
  10 high, 1 critical); não foi aplicado `npm audit fix`.
- npm reportou scripts de instalação ainda não aprovados para
  `electron-winstaller@5.4.0` e `esbuild@0.28.2`.
- A licença raiz do Parallax é MIT; assets e avisos de terceiros permanecem
  em inventário F0.5.

## Evidências

Veja `docs/goal/evidence/F0.2/baseline-parallax.md` para comandos, resultados,
artefato MCPB e limitações. O checkout de origem permanece separado do
produto (`<PARALLAX_INVENTORY>` nos artefatos compartilháveis).
