# Script de Auditoria Simplificado - Gilded Rose
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  AUDITORIA GILDED ROSE - DEEPSEEK     " -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

$timestamp = Get-Date -Format "yyyy-MM-dd_HH-mm-ss"
$reportDir = "audit-reports"

# Criar diretório
if (-not (Test-Path $reportDir)) {
    New-Item -ItemType Directory -Path $reportDir -Force | Out-Null
}

Write-Host "[1/3] Executando testes..." -ForegroundColor Yellow
npm test 2>&1 | Tee-Object -FilePath "$reportDir\tests_$timestamp.txt"
Write-Host ""

Write-Host "[2/3] Gerando cobertura..." -ForegroundColor Yellow
npm run test:coverage 2>&1 | Tee-Object -FilePath "$reportDir\coverage_$timestamp.txt"
Write-Host ""

Write-Host "[3/3] Executando ESLint..." -ForegroundColor Yellow
npm run lint 2>&1 | Tee-Object -FilePath "$reportDir\eslint_$timestamp.txt"
Write-Host ""

Write-Host "========================================" -ForegroundColor Green
Write-Host "  AUDITORIA CONCLUÍDA!                  " -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""
Write-Host "Relatórios salvos em: $reportDir" -ForegroundColor Cyan
Write-Host ""

# Abrir relatórios
$open = Read-Host "Abrir relatórios HTML? (S/N)"
if ($open -eq "S" -or $open -eq "s") {
    if (Test-Path "coverage\lcov-report\index.html") {
        Start-Process "coverage\lcov-report\index.html"
    }
}
