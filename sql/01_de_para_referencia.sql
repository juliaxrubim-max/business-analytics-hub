-- Exemplo ilustrativo (GoogleSQL/BigQuery), nomes fictícios. Não executado contra dados reais.
-- Antes: o de-para era repetido em cada consulta, com CASE WHEN.
-- Depois: uma tabela de referência compartilhada, mantida em planilha e disponível no BigQuery.

-- Tabela de referência (origem: planilha)
-- referencia.parceiros(id_parceiro STRING, modelo STRING, vigencia_inicio DATE, vigencia_fim DATE)

SELECT
  f.id_parceiro,
  r.modelo,
  SUM(f.valor_reais) AS receita_reais
FROM operacao.faturas AS f
LEFT JOIN referencia.parceiros AS r
  ON  f.id_parceiro = r.id_parceiro
  AND f.data_fatura BETWEEN r.vigencia_inicio AND COALESCE(r.vigencia_fim, DATE '9999-12-31')
GROUP BY 1, 2;
