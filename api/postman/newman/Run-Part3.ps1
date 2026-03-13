param(
  [ValidateSet('run')]
  [string]$Action = 'run',
  [string]$Collection = 'api/postman/Mars-Part3-A2-A9.postman_collection.json',
  [string]$Environment = 'api/postman/Mars-Part3.local.postman_environment.json',
  [string]$DataFile = 'api/postman/data/part3-users.csv',
  [string]$OutDir = 'api/postman/newman/reports',
  [string]$RunName = 'part3_api'
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

if (-not (Get-Command newman -ErrorAction SilentlyContinue)) {
  throw 'Newman is not installed. Install with: npm i -g newman newman-reporter-htmlextra'
}

New-Item -ItemType Directory -Force $OutDir | Out-Null

$jsonOut = Join-Path $OutDir "$RunName-report.json"
$junitOut = Join-Path $OutDir "$RunName-junit.xml"
$htmlOut = Join-Path $OutDir "$RunName-htmlextra.html"

$hasHtmlExtra = $false
try {
  $check = newman run $Collection --environment $Environment --iteration-data $DataFile --folder '__no_such_folder__' --reporters htmlextra 2>&1
  if ($check -notmatch 'could not find "htmlextra" reporter') { $hasHtmlExtra = $true }
} catch {
  $hasHtmlExtra = $false
}

$reporters = 'cli,json,junit'

$args = @(
  'run', $Collection,
  '--environment', $Environment,
  '--iteration-data', $DataFile,
  '--timeout-request', '15000',
  '--reporters', $reporters,
  '--reporter-json-export', $jsonOut,
  '--reporter-junit-export', $junitOut
)

Write-Host 'Running Newman (cli,json,junit)...'
newman @args

if ($hasHtmlExtra) {
  try {
    Write-Host 'Attempting optional htmlextra report...'
    newman run $Collection --environment $Environment --iteration-data $DataFile --reporters cli,htmlextra --reporter-htmlextra-export $htmlOut 2>$null | Out-Null
    Write-Host "htmlextra report: $htmlOut"
  } catch {
    Write-Host 'htmlextra reporter not available; skipped HTML extra report.'
  }
}

Write-Host "JSON report:  $jsonOut"
Write-Host "JUnit report: $junitOut"
