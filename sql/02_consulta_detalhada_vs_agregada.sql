-- Exemplo ilustrativo (GoogleSQL/BigQuery), nomes fictícios.

-- ANTES: uma consulta detalhada alimentava o dashboard inteiro (muitas linhas para o navegador).
SELECT * FROM analytics.detalhe_clientes;

-- DEPOIS: uma consulta agregada por visualização.

-- 1) KPIs do topo
SELECT
  COUNT(*)                               AS clientes,
  COUNTIF(ativo)                         AS clientes_ativos,
  SAFE_DIVIDE(COUNTIF(ativo), COUNT(*))  AS pct_ativos,
  SUM(valor_reais)                       AS receita_reais
FROM analytics.detalhe_clientes;

-- 2) Evolução mensal
SELECT DATE_TRUNC(data_alocacao, MONTH) AS mes, COUNT(*) AS clientes, SUM(valor_reais) AS receita_reais
FROM analytics.detalhe_clientes
GROUP BY 1 ORDER BY 1;

-- 3) Por canal
SELECT canal, COUNT(*) AS clientes, SAFE_DIVIDE(COUNTIF(ativo), COUNT(*)) AS pct_ativos
FROM analytics.detalhe_clientes
GROUP BY 1 ORDER BY 2 DESC;
