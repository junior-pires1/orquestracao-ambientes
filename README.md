# Orquestração de contêineres por ambiente — tarefas-api

Trabalho AV2 da disciplina **DevOps Tools**: a mesma aplicação em contêiner,
orquestrada no Kubernetes em **4 ambientes** (desenvolvimento, homologação,
pré-produção e produção), cada um com o **seu próprio pipeline de CI/CD**.

| Ambiente | Branch | Pipeline | Namespace | Réplicas | Autoscaling | PDB |
|---|---|---|---|---|---|---|
| Desenvolvimento | `dev` | `ci-cd-1-desenvolvimento.yml` | `tarefas-dev` | 1 | — | — |
| Homologação | `homolog` | `ci-cd-2-homologacao.yml` | `tarefas-homolog` | 2 | — | — |
| Pré-produção | `pre-prod` | `ci-cd-3-pre-producao.yml` | `tarefas-preprod` | 2 | 2–4 | mín. 1 |
| Produção | `main` | `ci-cd-4-producao.yml` | `tarefas-prod` | 3 | 3–6 | mín. 2 |

- `Dockerfile` — imagem multi-stage, usuário não-root
- `docker-compose.yml` — os 4 ambientes como contêineres locais (portas 3001–3004)
- `helm/tarefas-api/` — chart único; cada ambiente tem o seu `values-<ambiente>.yaml`
- `.github/workflows/` — 4 pipelines individuais + o processo comum reutilizável

Veja `GUIA_EXECUCAO.md` para rodar passo a passo.
