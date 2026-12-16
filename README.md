# Business Analytics Hub

**Ferramentas:** ![SQL](https://img.shields.io/badge/SQL-336791?style=flat&logo=postgresql&logoColor=white) ![BigQuery](https://img.shields.io/badge/BigQuery-4285F4?style=flat&logo=googlebigquery&logoColor=white) ![Apps Script](https://img.shields.io/badge/Apps%20Script-4285F4?style=flat&logo=google&logoColor=white) ![Google Sheets](https://img.shields.io/badge/Google%20Sheets-34A853?style=flat&logo=googlesheets&logoColor=white) ![HTML/JavaScript](https://img.shields.io/badge/HTML%2FJavaScript-F7DF1E?style=flat&logo=javascript&logoColor=white) ![IA: Claude](https://img.shields.io/badge/IA:%20Claude-D97757?style=flat&logo=anthropic&logoColor=white)

Plataforma interna de analytics criada para centralizar dashboards, regras de negócio, glossário e documentação de uma área operacional. Este repositório **não contém a plataforma, código nem dados reais**: reúne a linha de raciocínio, a arquitetura e imagens de um layout equivalente com **dados fictícios (valores em R$)**.

> Todas as imagens foram geradas a partir de uma réplica com conteúdo inventado. Nomes de empresa, parceiros, pessoas, links internos e regras de negócio reais foram removidos.

## Contexto
A área não tinha um roadmap de Business Analytics. Os processos eram manuais, em planilhas, com indicadores atualizados uma vez por mês e algumas análises defasadas por causa do ciclo de faturamento do setor. Os problemas, porém, iam além da falta de dashboards: informações, regras de negócio e definições de indicadores estavam fragmentadas. O churn, por exemplo, era calculado de formas diferentes por áreas diferentes.

## O que foi feito
1. **Discovery** com a coordenação para mapear necessidades e processos.
2. **Roadmap** priorizado por uma matriz de impacto e esforço.
3. **Hub centralizado**, com seção institucional da área, dashboards, regras de negócio, glossário e documentação de indicadores.
4. **Base de referência** compartilhada (planilha disponibilizada no BigQuery) para eliminar de-paras repetidos em cada consulta.
5. **Automação** da consolidação de relatórios individuais em uma estrutura única, com logs de validação.
6. **Dashboards** em HTML, CSS e JavaScript, publicados pelo processo corporativo de pull request.
7. **Otimização de desempenho**: consultas agregadas por visualização, cache na navegação e recurso de diagnóstico de erros.

## Imagens
### Layout do hub
| Seção institucional | Regras de negócio |
|---|---|
| ![Parcerias](docs/imagens/hub-parcerias.png) | ![Regras](docs/imagens/hub-regras.png) |

| Central de dashboards | Glossário |
|---|---|
| ![Dashboards](docs/imagens/hub-dashboards.png) | ![Glossário](docs/imagens/hub-glossario.png) |

### Dashboard com tooltip explicativo
![Tooltip](docs/imagens/dash-tooltip.png)

O painel de exemplo está publicado em [cac-payback-dashboard](https://github.com/juliaxrubim-max/cac-payback-dashboard).

### Arquitetura, priorização e desempenho
![Arquitetura](docs/imagens/arquitetura-dados-hub.png)
![Roadmap](docs/imagens/roadmap-impacto-esforco.png)
![Desempenho](docs/imagens/desempenho-consultas-agregadas.png)

## Decisões de design
- **Layout:** identidade visual da empresa como referência, com cores e elementos familiares aos usuários.
- **Clareza primeiro:** gráficos escolhidos pelo tipo de pergunta (evolução no tempo em barras e linhas, composição em barras empilhadas, comparação entre parceiros em tabela).
- **Tooltips:** trazem detalhes (quantidades, valores em R$) sem poluir o painel.
- **Regras no próprio painel:** cada indicador explica como é calculado, para os usuários não dependerem de um analista.
- **Acesso:** liberado por permissão individual, inicialmente para públicos estratégicos, para validar a solução antes de expandir.

## Arquitetura de dados
BigQuery (transformação em SQL) → Google Sheets (camada intermediária) → Google Apps Script (endpoints web) → interface HTML. Não havia acesso a uma API corporativa, então essa foi a solução com as ferramentas disponíveis. Detalhes em [docs/arquitetura.md](docs/arquitetura.md).

## Documentação
O repositório traz um [modelo de documentação de indicador](docs/modelos/documentacao-de-indicador.md), com checklist de revisão, e a descrição da [arquitetura](docs/arquitetura.md). Não há código da plataforma: o foco é a linha de raciocínio, as decisões e o resultado.

## Resultados
- 4 dashboards disponibilizados, substituindo atualizações manuais de planilhas.
- Economia estimada de mais de 20 horas mensais de trabalho operacional.
- Gestão com acesso direto aos indicadores, sem depender de reportes manuais.
- Definições de indicadores e regras de negócio centralizadas e documentadas.

## Limitações e próximos passos
- A plataforma estava em fase inicial e não permitia cache persistente. A necessidade foi registrada como melhoria. A ideia era armazenar os dados por um período compatível com a frequência de atualização das fontes (uma ou duas vezes por semana).
- Python não estava disponível no ambiente. Toda a transformação foi feita em SQL.
- Apoio de IA (Claude) na construção do código e na documentação. A definição das necessidades, a validação dos dados e a homologação das regras de negócio ficaram sob responsabilidade da autora.
