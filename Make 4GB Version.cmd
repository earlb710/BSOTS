@echo off
rem  Makes "Sword of the Stars 4GB.exe", a copy of your own game program that
rem  Windows allows to use up to 4 GB of memory instead of 2 GB.
rem
rem  How to use: put this file in your Sword of the Stars folder, next to
rem  "Sword of the Stars.exe", and double-click it.
rem
rem  The original program is only read, never changed. The copy differs from it
rem  by one setting (the "large address aware" flag). To undo, delete the copy.

setlocal
title Make the 4 GB version of Sword of the Stars
set "SOTS_DIR=%~dp0"
set "SOTS_SELF=%~f0"
"%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -ExecutionPolicy Bypass -Command "$t = [IO.File]::ReadAllText($env:SOTS_SELF); Invoke-Expression $t.Substring($t.IndexOf('#PS' + 'START'))"
set "RESULT=%ERRORLEVEL%"
echo.
if /i not "%~1"=="/nopause" pause
exit /b %RESULT%

#PSSTART
$ErrorActionPreference = 'Stop'
$source = Join-Path $env:SOTS_DIR 'Sword of the Stars.exe'
$target = Join-Path $env:SOTS_DIR 'Sword of the Stars 4GB.exe'
# The version of the game this was tested with.
$testedHash = '970B7DE729956A53094C7EB98ABA4270AEE98E2FED5DAF0D39E290013C90C841'

function Stop-Patch([string]$message) {
    Write-Host ''
    Write-Host $message -ForegroundColor Yellow
    exit 1
}

function Get-Sha256([byte[]]$bytes) {
    $sha = [Security.Cryptography.SHA256]::Create()
    try { return [BitConverter]::ToString($sha.ComputeHash($bytes)).Replace('-', '') }
    finally { $sha.Dispose() }
}

$created = $false
try {
    if (-not [IO.File]::Exists($source)) {
        Stop-Patch "Could not find ""Sword of the Stars.exe"" here. Put this file in your Sword of the Stars folder and run it again."
    }

    $bytes = [IO.File]::ReadAllBytes($source)

    # Check that this is a normal 32-bit Windows program before touching anything.
    $pe = -1
    if ($bytes.Length -ge 1024 -and $bytes[0] -eq 0x4D -and $bytes[1] -eq 0x5A) {
        $pe = [BitConverter]::ToInt32($bytes, 0x3C)
    }
    if ($pe -lt 0x40 -or $pe -gt ($bytes.Length - 256) -or [BitConverter]::ToUInt32($bytes, $pe) -ne 0x4550) {
        Stop-Patch '"Sword of the Stars.exe" is not a valid Windows program, so nothing was changed.'
    }
    if ([BitConverter]::ToUInt16($bytes, $pe + 4) -ne 0x14C) {
        Stop-Patch '"Sword of the Stars.exe" is not a 32-bit program, so it does not need this. Nothing was changed.'
    }

    # The setting is bit 0x20 of the "characteristics" field.
    $flagAt = $pe + 22
    if ($bytes[$flagAt] -band 0x20) {
        Stop-Patch 'Your "Sword of the Stars.exe" can already use 4 GB. There is nothing to do.'
    }

    $tested = (Get-Sha256 $bytes) -eq $testedHash
    $bytes[$flagAt] = [byte]($bytes[$flagAt] -bor 0x20)
    $wanted = Get-Sha256 $bytes

    if ([IO.File]::Exists($target)) {
        if ((Get-Sha256 ([IO.File]::ReadAllBytes($target))) -eq $wanted) {
            Write-Host 'You already have a correct "Sword of the Stars 4GB.exe". There is nothing to do.' -ForegroundColor Green
            exit 0
        }
        Stop-Patch 'There is already a different "Sword of the Stars 4GB.exe" here, and it was left alone. Delete or rename it, then run this again.'
    }

    # CreateNew never overwrites an existing file.
    $stream = New-Object IO.FileStream($target, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write)
    $created = $true
    try { $stream.Write($bytes, 0, $bytes.Length) } finally { $stream.Dispose() }

    if ((Get-Sha256 ([IO.File]::ReadAllBytes($target))) -ne $wanted) {
        throw 'The new file did not save correctly.'
    }

    Write-Host 'Done. Made "Sword of the Stars 4GB.exe".' -ForegroundColor Green
    Write-Host 'Start that program instead of the original to play with up to 4 GB of memory.'
    if (-not $tested) {
        Write-Host ''
        Write-Host 'Note: your game is a different version from the one this was tested with.' -ForegroundColor Yellow
        Write-Host 'If the 4 GB copy does not start, delete it and keep using the original.' -ForegroundColor Yellow
    }
    exit 0
}
catch {
    if ($created) { try { [IO.File]::Delete($target) } catch { } }
    $reason = $_.Exception
    while ($reason.InnerException) { $reason = $reason.InnerException }
    if ($reason -is [UnauthorizedAccessException]) {
        Stop-Patch 'Windows did not allow a new file in this folder. Right-click this file, choose "Run as administrator", and try again.'
    }
    Stop-Patch ('Something went wrong, and no 4 GB version was made: ' + $reason.Message)
}
