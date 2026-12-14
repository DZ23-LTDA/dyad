# Autorização permanente do dono — DZ23 Dyad + Parallax

**Data:** 14/12/2026
**Dono:** DZ23 (o titular da conta deste computador)
**Origem:** autorização escrita do dono registrada fora do repositório em 14/12/2026.
**Validade:** até o MVP atingir 10/10 conforme a seção 1 do `GOAL_COMPLETO.md`, ou até o dono revogar por escrito.
**Fonte de verdade:** o arquivo original fora do checkout do produto; esta cópia é um registro sanitizado e não é fonte de autoridade independente.

## O que está autorizado sem nova pergunta

1. **Envio aos auditores:** enviar somente o diff delimitado da fatia, após filtro de segredos e PII, para **DeepSeek**, **Gemini** ou **Qwen** conforme a configuração registrada no parecer. Não enviar o diretório de trabalho inteiro, arquivos não relacionados, credenciais ou dados pessoais.
2. **Git e GitHub:** criar branches `dz23/*`, commitar, fazer push para o fork `DZ23-LTDA/dyad`, abrir PRs para `dz23/main` e integrar depois da auditoria aprovada. Continua proibido: push direto em `main` ou `dz23/main`, `--force`, pular hooks ou enviar ao upstream original.
3. **VMs:** criar, configurar, fazer checkpoint e apagar somente VMs identificadas por inventário persistente deste projeto, com prefixo reservado e hash da ISO registrado. A ISO é referenciada como `<ISO_WINDOWS_11_F0>` nos artefatos enviados.
4. **Decisões pendentes (DP-01 a DP-09):** registrar cada alternativa padrão em `docs/goal/pendencias-dono.md` como hipótese operacional, sem marcar decisão humana como aprovada. DP-04, DP-05, DP-06, DP-08 e DP-09 permanecem pendentes quando envolverem licença, elegibilidade, gasto, assinatura ou compra. Isso não simula parecer jurídico nem aprovação de produção.
5. **Rotas de provedor por chave de API:** esta é uma **pré-autorização expressa do dono** para uso de uma rota por chave de API oficial somente depois de o parecer F0.7 ser favorável sem condições, ser auditado pelos dois revisores independentes e a reserva de custo estar dentro do teto. O Codex não pode fabricar parecer, alterar o parecer ou chamar rotas com condições, dúvida jurídica, assinatura ou OAuth.
6. **Portões de fase:** avançar sobre **portão técnico** quando os critérios técnicos e as duas auditorias estiverem aprovados, registrando apenas o resultado verificável e mantendo qualquer assinatura formal como pendência do dono. O agente não cria nem simula assinatura. Isso não declara o MVP lançado nem substitui a homologação independente.
7. **Dependências e ferramentas:** instalar dependências do projeto dentro da pasta do projeto, com lockfile; ferramentas de desenvolvimento só no escopo do usuário, sem alterar o PATH global nem configurações do sistema.

## Gasto com provedores (chamadas reais no produto, fora as auditorias)

Teto total autorizado para chamadas reais de teste (F0.11, piloto F1.11, testes de rotas e benchmark F7): **US$ 100 no total** (definido pelo dono no chat em 14/12/2026), somando todas as chamadas reais de teste até o 10/10.
- Cada chamada usa reserva pelo valor máximo (seção 10.6 do plano); nenhuma chamada é despachada se a soma reservada ultrapassar o saldo.
- O consumo acumulado fica registrado em `docs/goal/gasto-provedores.md` (data, rota, modelo, tokens, valor, saldo).
- Ao chegar a 80% do teto (US$ 80), o Codex registra alerta nas pendências do dono e prioriza o que falta medir.
- Atingido o teto, nenhuma chamada real nova é feita; o que ainda exigir chamada real vira pendência e o Codex segue com provedores simulados.
- O custo das auditorias (DeepSeek, Gemini, Qwen) não entra neste teto.

## O que esta autorização NÃO cobre (o Codex não faz, mas também não fica parado: registra como pendência e segue)

- Publicar release, tag pública ou instalador; deploy; mudar configuração do repositório no GitHub (proteções, segredos, Actions com segredos); abrir PR nos repositórios originais do Dyad ou do Parallax. O hook local é apenas um guardrail; a proteção efetiva contra `--no-verify` depende de ruleset server-side, registrada em GIT-01.
- Criar contas, comprar qualquer coisa (inclusive o certificado de assinatura da DP-09), usar credenciais de produção, gastar acima do teto acima.
- Produzir ou simular parecer jurídico, aprovação, evidência ou assinatura do dono; marcar como APROVADO algo não executado.
- Enviar ao exterior qualquer conteúdo com segredo ou dado pessoal.

## Condição de parada

O Codex só encerra a execução quando:
- **10/10 atingido**, conforme a seção 1 do `GOAL_COMPLETO.md`; ou
- **só restarem itens que dependem de uma pessoa** (parecer jurídico, compra do certificado, teto de gasto esgotado, rotas por assinatura, assinaturas finais do dono). Nesse caso, entrega `docs/goal/pendencias-dono.md` completo, com o que falta, por que só o dono resolve e o que fica destravado com cada item.
