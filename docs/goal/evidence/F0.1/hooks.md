# Evidência dos hooks de proteção F0.1

EVIDENCE: `pwsh -File scripts/enable-dz23-hooks.ps1` -> exit 0
Resultado: `core.hooksPath` aponta para o caminho absoluto `<checkout>/.githooks`;
é necessário reexecutar a ativação se o checkout for movido.

EVIDENCE: hook com remote `https://github.com/dyad-sh/dyad.git` -> exit 1
Resultado: push para o upstream original bloqueado.

EVIDENCE: hook com remote `https://github.com/DZ23-LTDA/dyad.git` e destino
`refs/heads/dz23/test` -> exit 0
Resultado: URL HTTPS real do fork autorizado e branch `dz23/*` permitidos.

EVIDENCE: hook com remote `git@github.com:DZ23-LTDA/dyad.git` e destino
`refs/heads/dz23/test` -> exit 0
Resultado: URL SSH real do fork autorizado e branch `dz23/*` permitidos.

EVIDENCE: hook com remote `https://github.com/Dyad-Sh/dyad/` -> exit 1
Resultado: URL normalizada e push para o upstream original bloqueado.

EVIDENCE: hook com remote `git@github.com:dyad-sh/dyad.git` -> exit 1
Resultado: URL SSH do upstream original bloqueada.

EVIDENCE: hook com remote `https://github.com:443/dyad-sh/dyad.git` -> exit 1
Resultado: URL com porta do upstream original bloqueada.

EVIDENCE: hook com destino `refs/tags/v0.0.0` -> exit 1
Resultado: publicação de tags bloqueada.

EVIDENCE: hook com `local_sha` zero -> exit 1
Resultado: deleção de refs por push bloqueada.

EVIDENCE: hook com remote `origin` e destino `refs/heads/dz23/main` -> exit 1
Resultado: integração direta em `dz23/main` bloqueada.

EVIDENCE: hook com remote `origin`, destino `refs/heads/master` e
`remote_sha` zero -> exit 1
Resultado: refs fora de `dz23/*` bloqueadas.

EVIDENCE: hook com remote `origin`, destino `refs/heads/dz23/test` e
`remote_sha` não ancestral -> exit 1
Resultado: atualização não fast-forward bloqueada.

EVIDENCE: hook com remote `origin`, destino `refs/heads/dz23/test` e
`remote_sha` zero -> exit 0
Resultado: branch própria nova permitida.

O hook é versionado em `.githooks/pre-push`; cada checkout deve executar o
script de ativação local. A configuração não altera o PATH nem o Git global;
ela também configura `remote.upstream.pushurl=no_push`. O hook é um
guardrail local: `--no-verify` e configurações do servidor não são controlados
por ele e ficam registrados como pendência de proteção do repositório.

Teste reproduzível: `sh scripts/test-dz23-hooks.sh` cobre HTTPS/SSH do fork,
upstream, bypass por `@` no caminho, esquema HTTP, namespace externo e
deleção.
