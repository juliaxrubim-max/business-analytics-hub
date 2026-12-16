# Business Analytics Hub

Plataforma interna de analytics criada para centralizar dashboards, regras de negócio, glossário e documentação de uma área operacional. Este repositório **não contém a plataforma nem dados reais**: reúne a arquitetura, imagens de um layout equivalente com **dados fictícios (valores em R$)** e exemplos genéricos de código e documentação.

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

## Exemplos de código e documentação
| Arquivo | O que mostra |
|---|---|
| `sql/01_de_para_referencia.sql` | Uso de uma tabela de referência no lugar de de-paras repetidos |
| `sql/02_consulta_detalhada_vs_agregada.sql` | Consulta detalhada x consultas agregadas por visualização |
| `apps-script/endpoint_exemplo.gs` | Endpoint web que expõe uma aba como JSON, com cache |
| `docs/modelos/documentacao-de-indicador.md` | Modelo de documentação de um indicador |

## Resultados
- 4 dashboards disponibilizados, substituindo atualizações manuais de planilhas.
- Economia estimada de mais de 20 horas mensais de trabalho operacional.
- Gestão com acesso direto aos indicadores, sem depender de reportes manuais.
- Definições de indicadores e regras de negócio centralizadas e documentadas.

## Limitações e próximos passos
- A plataforma estava em fase inicial e não permitia cache persistente. A necessidade foi registrada como melhoria. A ideia era armazenar os dados por um período compatível com a frequência de atualização das fontes (uma ou duas vezes por semana).
- Python não estava disponível no ambiente. Toda a transformação foi feita em SQL.
- Apoio de IA (Claude) na construção do código e na documentação. A definição das necessidades, a validação dos dados e a homologação das regras de negócio ficaram sob responsabilidade da autora.
