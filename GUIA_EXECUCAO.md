# Guia de execução — AV2

## 1. Criar o repositório
GitHub → **New repository** → nome `orquestracao-ambientes` → **Public** →
**não** marque README → **Create repository**.

## 2. Criar os ambientes (Settings → Environments → New environment)
Crie os 4 nomes abaixo (exatamente assim):

| Environment | Proteção |
|---|---|
| `desenvolvimento` | nenhuma |
| `homologacao` | nenhuma |
| `pre-producao` | nenhuma |
| `producao` | **Required reviewers** → seu usuário → Save |

## 3. Enviar o projeto (Git Bash, dentro da pasta do projeto)
```bash
git config core.fileMode false
git remote add origin https://github.com/SEU-USUARIO/orquestracao-ambientes.git
git push -u origin main dev homolog pre-prod
```
Os 4 pipelines começam juntos na aba **Actions**. O de produção para
esperando a sua aprovação: **Review deployments → producao → Approve and deploy**.

## 4. Prints para o relatório
Para cada ambiente, abra a execução e capture:
1. O grafo com os 3 jobs (1. CI · 2. Contêiner · 3. Orquestração).
2. Job 2 → passo **Teste do contêiner (docker run...)**.
3. Job 3 → passos **Validar e renderizar**, **Estado da orquestração**,
   **Smoke test** e **Balanceamento entre as réplicas**.
4. O **Summary** (tabela "Ambiente implantado").

Extras: lista da aba Actions (4 pipelines na barra lateral), a tela
"Review deployments" da produção, a página de Environments e, no pipeline
de desenvolvimento, o passo **Demonstração - 4 ambientes com Docker Compose**.

## Rodar localmente (opcional, precisa de Docker)
```bash
docker compose up -d --build
curl localhost:3001/info   # dev
curl localhost:3004/info   # prod
docker compose down
```
