# Script de Auditoria Automatizada - Gilded Rose
# Execute este script para rodar TODAS as análises de uma vez

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  AUDITORIA DE QUALIDADE - GILDED ROSE  " -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Configuração
$projectPath = "c:\Users\Estêvão\Documents\Faculdade\Semestre 6\estudos\cleiton\TP Final\Refatoracao-de-codigo-legado\src\js-refactored"
$reportDir = "$projectPath\audit-reports"
$timestamp = Get-Date -Format "yyyy-MM-dd_HH-mm-ss"

# Criar diretório de relatórios
Write-Host "[1/6] Criando diretório de relatórios..." -ForegroundColor Yellow
if (-not (Test-Path $reportDir)) {
    New-Item -ItemType Directory -Path $reportDir -Force | Out-Null
}

# Navegar para o projeto
Set-Location $projectPath

Write-Host "[INFO] Projeto: $projectPath" -ForegroundColor Gray
Write-Host "[INFO] Relatórios em: $reportDir" -ForegroundColor Gray
Write-Host ""

# 1. Instalar dependências (se necessário)
Write-Host "[2/6] Verificando dependências..." -ForegroundColor Yellow
if (-not (Test-Path "node_modules")) {
    Write-Host "      Instalando dependências (isso pode demorar)..." -ForegroundColor Gray
    npm install --silent
    if ($LASTEXITCODE -ne 0) {
        Write-Host "[ERRO] Falha ao instalar dependências!" -ForegroundColor Red
        exit 1
    }
} else {
    Write-Host "      Dependências já instaladas ✓" -ForegroundColor Green
}
Write-Host ""

# 2. Executar testes unitários
Write-Host "[3/6] Executando testes unitários..." -ForegroundColor Yellow
npm test -- --silent 2>&1 | Tee-Object -FilePath "$reportDir\test-results_$timestamp.log"
$testExitCode = $LASTEXITCODE
if ($testExitCode -eq 0) {
    Write-Host "      Testes passaram ✓" -ForegroundColor Green
} else {
    Write-Host "      ATENÇÃO: Alguns testes falharam ⚠" -ForegroundColor Red
}
Write-Host ""

# 3. Cobertura de código
Write-Host "[4/6] Analisando cobertura de código..." -ForegroundColor Yellow
npm run test:coverage -- --silent 2>&1 | Tee-Object -FilePath "$reportDir\coverage-summary_$timestamp.log"
if ($LASTEXITCODE -eq 0) {
    Write-Host "      Relatório de cobertura gerado ✓" -ForegroundColor Green
    
    # Extrair métricas principais
    $coverageFile = "coverage\coverage-summary.json"
    if (Test-Path $coverageFile) {
        $coverage = Get-Content $coverageFile | ConvertFrom-Json
        $total = $coverage.total
        
        Write-Host ""
        Write-Host "      MÉTRICAS DE COBERTURA:" -ForegroundColor Cyan
        Write-Host "      ┌─────────────┬──────────┐" -ForegroundColor Gray
        Write-Host "      │ Statements  │ $($total.statements.pct)%  │" -ForegroundColor Gray
        Write-Host "      │ Branches    │ $($total.branches.pct)%  │" -ForegroundColor Gray
        Write-Host "      │ Functions   │ $($total.functions.pct)%  │" -ForegroundColor Gray
        Write-Host "      │ Lines       │ $($total.lines.pct)%  │" -ForegroundColor Gray
        Write-Host "      └─────────────┴──────────┘" -ForegroundColor Gray
        
        # Copiar relatório HTML para pasta de auditoria
        Copy-Item -Path "coverage" -Destination "$reportDir\coverage-html-report_$timestamp" -Recurse -Force
        Write-Host ""
        Write-Host "      📊 Relatório HTML: $reportDir\coverage-html-report_$timestamp\index.html" -ForegroundColor Magenta
    }
} else {
    Write-Host "      ERRO ao gerar cobertura ✗" -ForegroundColor Red
}
Write-Host ""

# 4. Análise estática (ESLint)
Write-Host "[5/6] Executando análise estática (ESLint)..." -ForegroundColor Yellow
npm run lint 2>&1 | Tee-Object -FilePath "$reportDir\eslint-report_$timestamp.log"
$lintExitCode = $LASTEXITCODE
if ($lintExitCode -eq 0) {
    Write-Host "      ESLint passou sem problemas ✓" -ForegroundColor Green
} else {
    Write-Host "      ATENÇÃO: ESLint encontrou problemas ⚠" -ForegroundColor Yellow
    Write-Host "      Verifique: $reportDir\eslint-report_$timestamp.log" -ForegroundColor Gray
}
Write-Host ""

# 5. Teste de Mutação (Stryker) - OPCIONAL (demora muito)
Write-Host "[6/6] Teste de Mutação (Stryker)..." -ForegroundColor Yellow
Write-Host "      AVISO: Isso pode demorar 5-15 minutos!" -ForegroundColor Red
Write-Host ""
$response = Read-Host "      Executar Stryker agora? (S/N)"
if ($response -eq "S" -or $response -eq "s") {
    Write-Host "      Executando Stryker Mutator..." -ForegroundColor Yellow
    npm run test:mutation 2>&1 | Tee-Object -FilePath "$reportDir\mutation-report_$timestamp.log"
    
    if ($LASTEXITCODE -eq 0) {
        Write-Host "      Teste de mutação concluído ✓" -ForegroundColor Green
        
        # Copiar relatório de mutação
        if (Test-Path "reports\mutation") {
            Copy-Item -Path "reports\mutation" -Destination "$reportDir\mutation-html-report_$timestamp" -Recurse -Force
            Write-Host "      📊 Relatório HTML: $reportDir\mutation-html-report_$timestamp\html\index.html" -ForegroundColor Magenta
        }
    } else {
        Write-Host "      ERRO ao executar teste de mutação ✗" -ForegroundColor Red
    }
} else {
    Write-Host "      Teste de mutação PULADO (execute manualmente: npm run test:mutation)" -ForegroundColor Gray
}
Write-Host ""

# 6. Gerar relatório consolidado
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  GERANDO RELATÓRIO CONSOLIDADO...     " -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

$reportFile = "$reportDir\RELATORIO-FINAL_$timestamp.md"

$reportContent = @"
# 📊 Relatório de Auditoria - Gilded Rose
**Data:** $(Get-Date -Format "dd/MM/yyyy HH:mm:ss")  
**Projeto:** Gilded Rose Refactored  
**Stack:** JavaScript + Jest  

---

## 📋 Sumário Executivo

### Testes Unitários
- **Status:** $(if ($testExitCode -eq 0) { "✅ PASSOU" } else { "❌ FALHOU" })
- **Log:** test-results_$timestamp.log

### Cobertura de Código
"@

if (Test-Path "coverage\coverage-summary.json") {
    $coverage = Get-Content "coverage\coverage-summary.json" | ConvertFrom-Json
    $total = $coverage.total
    $reportContent += @"

- **Statements:** $($total.statements.pct)% ($($total.statements.covered)/$($total.statements.total))
- **Branches:** $($total.branches.pct)% ($($total.branches.covered)/$($total.branches.total))
- **Functions:** $($total.functions.pct)% ($($total.functions.covered)/$($total.functions.total))
- **Lines:** $($total.lines.pct)% ($($total.lines.covered)/$($total.lines.total))
- **Relatório HTML:** coverage-html-report_$timestamp\index.html

### Avaliação de Cobertura
$(if ($total.statements.pct -eq 100 -and $total.branches.pct -eq 100) { 
    "✅ **EXCELENTE** - 100% de cobertura alcançada!" 
} elseif ($total.statements.pct -ge 90) { 
    "⚠️ **BOM** - Cobertura acima de 90%, mas não completa" 
} else { 
    "❌ **INSUFICIENTE** - Cobertura abaixo de 90%" 
})
"@
}

$reportContent += @"


### Análise Estática (ESLint)
- **Status:** $(if ($lintExitCode -eq 0) { "✅ SEM PROBLEMAS" } else { "⚠️ PROBLEMAS ENCONTRADOS" })
- **Log:** eslint-report_$timestamp.log

### Teste de Mutação (Stryker)
- **Status:** $(if ($response -eq "S" -or $response -eq "s") { "Executado - verifique relatório HTML" } else { "Não executado" })
- **Relatório HTML:** mutation-html-report_$timestamp\html\index.html

---

## 🎯 Próximos Passos

1. **Revisar Cobertura:**
   - Abrir: ``$reportDir\coverage-html-report_$timestamp\index.html``
   - Identificar linhas não cobertas (se houver)

2. **Analisar Mutantes:**
   - Abrir: ``$reportDir\mutation-html-report_$timestamp\html\index.html``
   - Identificar mutantes sobreviventes
   - Avaliar fragilidade dos testes

3. **Corrigir Problemas ESLint:**
   - Revisar: ``$reportDir\eslint-report_$timestamp.log``
   - Executar: ``npm run lint:fix`` para correções automáticas

4. **Documentar Achados:**
   - Preencher: ``docs\ANALISE-TEST-SMELLS.md``
   - Preencher: ``docs\DOCUMENTACAO-PROMPTS.md``

5. **Preparar Vídeo:**
   - Seguir: ``docs\ROTEIRO-VIDEO.md``
   - Gravar demonstrações práticas
   - Explicar achados técnicos

---

## 📁 Arquivos Gerados

\`\`\`
$reportDir\
├── test-results_$timestamp.log
├── coverage-summary_$timestamp.log
├── coverage-html-report_$timestamp\
│   └── index.html
├── eslint-report_$timestamp.log
$(if ($response -eq "S" -or $response -eq "s") { "├── mutation-report_$timestamp.log`n├── mutation-html-report_$timestamp\`n│   └── html\index.html" })
└── RELATORIO-FINAL_$timestamp.md (este arquivo)
\`\`\`

---

**Gerado automaticamente por:** audit.ps1  
**Comando executado:** ``.\audit.ps1``
"@

$reportContent | Out-File -FilePath $reportFile -Encoding UTF8

Write-Host "✅ Relatório consolidado gerado!" -ForegroundColor Green
Write-Host "   📄 $reportFile" -ForegroundColor Magenta
Write-Host ""

# Resumo final
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  AUDITORIA CONCLUÍDA!                  " -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "📊 Todos os relatórios estão em:" -ForegroundColor Yellow
Write-Host "   $reportDir" -ForegroundColor White
Write-Host ""
Write-Host "📌 PRÓXIMOS PASSOS:" -ForegroundColor Yellow
Write-Host "   1. Abrir relatório de cobertura (HTML)" -ForegroundColor Gray
Write-Host "   2. Abrir relatório de mutação (HTML)" -ForegroundColor Gray
Write-Host "   3. Revisar logs de ESLint" -ForegroundColor Gray
Write-Host "   4. Documentar achados em docs\" -ForegroundColor Gray
Write-Host "   5. Preparar vídeo seguindo ROTEIRO-VIDEO.md" -ForegroundColor Gray
Write-Host ""
Write-Host "🎥 PARA O VÍDEO:" -ForegroundColor Magenta
Write-Host "   - Execute os comandos MANUALMENTE durante a gravação" -ForegroundColor Gray
Write-Host "   - Abra os relatórios HTML e dê ZOOM" -ForegroundColor Gray
Write-Host "   - Explique os números e achados" -ForegroundColor Gray
Write-Host ""

# Abrir relatórios automaticamente (opcional)
$openReports = Read-Host "Deseja abrir os relatórios HTML agora? (S/N)"
if ($openReports -eq "S" -or $openReports -eq "s") {
    if (Test-Path "$reportDir\coverage-html-report_$timestamp\index.html") {
        Start-Process "$reportDir\coverage-html-report_$timestamp\index.html"
    }
    if (Test-Path "$reportDir\mutation-html-report_$timestamp\html\index.html") {
        Start-Process "$reportDir\mutation-html-report_$timestamp\html\index.html"
    }
}

Write-Host ""
Write-Host "Pressione qualquer tecla para sair..." -ForegroundColor Gray
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
