# Arquitetura de dados

```
BigQuery  →  Google Sheets  →  Apps Script (web app)  →  Interface HTML
(SQL)        (camada           (endpoint JSON)            (cache + diagnóstico)
             intermediária)
```

## Camadas
| Camada | Papel |
|---|---|
| BigQuery | Armazenamento, processamento e transformação em SQL (GoogleSQL). Bases corporativas e tabelas de referência. |
| Google Sheets | Disponibiliza o resultado de cada consulta agregada em uma aba. Também guarda a base de referência e os logs. |
| Google Apps Script | Publica endpoints web que leem as abas e devolvem JSON. Também consolida relatórios individuais. |
| Interface HTML | Consome os endpoints, mantém cache durante a navegação e oferece diagnóstico de erros. |

## Por que assim
Não havia acesso direto a uma API corporativa. A cadeia usa só ferramentas disponíveis e mantém o cálculo no BigQuery.

## Desempenho
1. Primeira versão: uma consulta detalhada alimentava o dashboard inteiro. Lento e instável.
2. Investigação: o problema não estava no Apps Script, e sim no volume de registros transferidos.
3. Solução: 3 a 4 consultas agregadas por dashboard, uma por conjunto de indicadores.
4. Cache na navegação: dados já carregados são reaproveitados ao voltar para a visualização.
5. Diagnóstico: recurso na interface para consultar erros de leitura e carregamento, útil quando a falha só acontece no ambiente de um usuário.

## Consolidação de relatórios
Relatórios individuais, com nomes e colunas diferentes, eram consolidados por script em uma estrutura única e enviados ao BigQuery. Um log registra quais arquivos foram processados, falhas e a data da última atualização de cada um.
