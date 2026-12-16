# Modelo: documentação de um indicador

Uma página por indicador. Exemplo preenchido com dados fictícios.

## Churn
| Campo | Conteúdo |
|---|---|
| **O que mede** | A parcela da base ativa no início do período que não estava ativa no fim. |
| **Como interpretar** | Quanto menor, melhor. Compare períodos de mesma duração e acompanhe o motivo do cancelamento. |
| **Fórmula conceitual** | Churn = clientes que saíram da base no período ÷ clientes ativos no início do período |
| **Exemplo** | Base de 10.000 clientes no início do mês e 250 saídas: churn de 2,5%. |
| **Fonte de dados** | Tabela `base_clientes` (fictícia), atualizada semanalmente |
| **Consulta** | `sql/…` (link para o arquivo) |
| **Responsável pela regra** | Área de Dados |
| **Última revisão** | AAAA-MM-DD |
| **Limitações** | O que o indicador não captura, e casos de borda tratados à parte. |

## Checklist de revisão (inclusive quando a IA ajuda a escrever)
- [ ] A fórmula descrita é a mesma da consulta em produção
- [ ] O exemplo numérico foi recalculado à mão
- [ ] As fontes e a frequência de atualização estão corretas
- [ ] A regra foi validada com a área responsável
- [ ] Termos novos entraram no glossário
