/**
 * Exemplo ilustrativo: expõe uma aba de planilha como JSON, com cache de curta duração.
 * Nomes de abas e parâmetros são fictícios. Não contém URLs nem IDs reais.
 */
function doGet(e) {
  const aba = (e && e.parameter && e.parameter.aba) || 'kpis';
  const cache = CacheService.getScriptCache();
  const chave = 'aba_' + aba;

  const emCache = cache.get(chave);
  if (emCache) return saidaJson(emCache);

  const planilha = SpreadsheetApp.getActiveSpreadsheet();
  const sheet = planilha.getSheetByName(aba);
  if (!sheet) return saidaJson(JSON.stringify({ erro: 'aba não encontrada: ' + aba }));

  const [cabecalho, ...linhas] = sheet.getDataRange().getValues();
  const dados = linhas.map(l => Object.fromEntries(cabecalho.map((c, i) => [c, l[i]])));
  const json = JSON.stringify({ atualizadoEm: new Date().toISOString(), dados });

  if (json.length < 100000) cache.put(chave, json, 600); // 10 minutos
  return saidaJson(json);
}

function saidaJson(texto) {
  return ContentService.createTextOutput(texto).setMimeType(ContentService.MimeType.JSON);
}
