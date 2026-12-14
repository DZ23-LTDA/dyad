# Autorização permanente do dono — DZ23 Dyad + Parallax

**Data:** 14/12/2026
**Dono:** DZ23 (o titular da conta deste computador)
**Origem:** instrução do dono no chat em 14/12/2026: "de autorização completa pra ele executar e só para quando estiver 10/10 completo".
**Validade:** até o MVP atingir 10/10 conforme a seção 1 do `GOAL_COMPLETO.md`, ou até o dono revogar por escrito.
**Onde registrar no repositório:** copiar este arquivo para `app/docs/goal/autorizacao-permanente.md` e para `app/docs/goal/autorizacao-auditores.md` no primeiro commit da próxima fatia.

## O que está autorizado sem nova pergunta

1. **Envio aos auditores:** enviar diffs, documentos e evidências deste projeto (repositório `DZ23-LTDA/dyad`, branches `dz23/*`, e documentos em `C:\Users\lmpra\Documents\Codex\dyad`) para auditoria pelo **DeepSeek (API do DeepSeek)**, pelo **Gemini (API do Gemini)** e pelo **Qwen (API do Qwen, `DZ23_REVIEWER=qwen`, modelo Qwen confirmado no parecer)**, em todos os lotes do `GOAL_COMPLETO.md`. Condição: o conteúdo enviado passa antes pelo filtro de segredos e não contém dados pessoais nem credenciais.
2. **Git e GitHub:** criar branches `dz23/*`, commitar, fazer push para `https://github.com/DZ23-LTDA/dyad`, abrir PRs para `dz23/main` e integrar depois da auditoria aprovada (seção 4 do `GOAL_COMPLETO.md`). Continua proibido: push na `main`, `--force`, pular hooks.
3. **VMs:** criar, configurar, fazer checkpoint e apagar VMs no Hyper-V desta máquina a partir de `C:\Users\lmpra\Downloads\Windows11_Client_x64_pt-br_26300_9457.iso`, para as provas do F0.8 e os testes do F6.4. Só VMs criadas pelo próprio Codex para este projeto podem ser apagadas.
4. **Decisões pendentes (DP-01 a DP-09):** aplicar a **alternativa padrão** da seção 5 do plano e seguir, registrando em `docs/goal/pendencias-dono.md`. O dono pode trocar qualquer uma depois.
5. **Rotas de provedor por chave de API:** cada rota por **chave de API oficial** (DeepSeek, OpenAI, Qwen/Model Studio, Gemini, OpenRouter) cujo parecer de elegibilidade (F0.7) conclua **"favorável" sem condições** fica aprovada pelo dono (`ELEGIBILIDADE_APROVADA`) no momento em que o parecer for concluído e auditado. Rotas por **assinatura ou OAuth** (Claude Code, ChatGPT, Copilot, Qwen Code) e qualquer parecer "com condições" ou com dúvida jurídica ficam pendentes para o dono.
6. **Portões de fase:** avançar para a fase seguinte sobre **portão técnico** (todos os critérios técnicos APROVADOS e os dois auditores sem crítico ou alto). As assinaturas formais do dono ficam reunidas para o final.
7. **Dependências e ferramentas:** instalar dependências do projeto dentro da pasta do projeto, com lockfile; ferramentas de desenvolvimento só no escopo do usuário, sem alterar o PATH global nem configurações do sistema.

## Gasto com provedores (chamadas reais no produto, fora as auditorias)

Teto total autorizado para chamadas reais de teste (F0.11, piloto F1.11, testes de rotas e benchmark F7): **US$ 100 no total** (definido pelo dono no chat em 14/12/2026), somando todas as chamadas reais de teste até o 10/10.
- Cada chamada usa reserva pelo valor máximo (seção 10.6 do plano); nenhuma chamada é despachada se a soma reservada ultrapassar o saldo.
- O consumo acumulado fica registrado em `docs/goal/gasto-provedores.md` (data, rota, modelo, tokens, valor, saldo).
- Ao chegar a 80% do teto (US$ 80), o Codex registra alerta nas pendências do dono e prioriza o que falta medir.
- Atingido o teto, nenhuma chamada real nova é feita; o que ainda exigir chamada real vira pendência e o Codex segue com provedores simulados.
- O custo das auditorias (DeepSeek, Gemini, Qwen) não entra neste teto.

## O que esta autorização NÃO cobre (o Codex não faz, mas também não fica parado: registra como pendência e segue)

- Publicar release, tag pública ou instalador; deploy; mudar configuração do repositório no GitHub (proteções, segredos, Actions com segredos); abrir PR nos repositórios originais do Dyad ou do Parallax.
- Criar contas, comprar qualquer coisa (inclusive o certificado de assinatura da DP-09), usar credenciais de produção, gastar acima do teto acima.
- Produzir ou simular parecer jurídico, aprovação, evidência ou assinatura do dono; marcar como APROVADO algo não executado.
- Enviar ao exterior qualquer conteúdo com segredo ou dado pessoal.

## Condição de parada

O Codex só encerra a execução quando:
- **10/10 atingido**, conforme a seção 1 do `GOAL_COMPLETO.md`; ou
- **só restarem itens que dependem de uma pessoa** (parecer jurídico, compra do certificado, teto de gasto esgotado, rotas por assinatura, assinaturas finais do dono). Nesse caso, entrega `docs/goal/pendencias-dono.md` completo, com o que falta, por que só o dono resolve e o que fica destravado com cada item.
