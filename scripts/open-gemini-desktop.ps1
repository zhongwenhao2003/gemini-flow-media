param(
    [string]$Prompt,
    [switch]$CheckOnly
)

$exePath = Join-Path $env:LOCALAPPDATA "Google\Gemini\Gemini.exe"

if (-not (Test-Path $exePath)) {
    Write-Error "Gemini Desktop not found at $exePath"
    exit 1
}

if ($CheckOnly) {
    [PSCustomObject]@{
        installed = $true
        path      = $exePath
    } | ConvertTo-Json
    exit 0
}

if ($Prompt) {
    Set-Clipboard -Value $Prompt
}

Start-Process -FilePath $exePath
