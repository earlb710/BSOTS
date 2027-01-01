@echo off
rem  Makes "Sword of the Stars 4GB.exe", a copy of your own game program that
rem  Windows allows to use up to 4 GB of memory instead of 2 GB. The copy also
rem  gives every race except the Hiver bigger gates (100 per gate instead of 4),
rem  and makes this mod's gate stations work as gates as soon as they are built.
rem  It also makes auto resolve count how long weapons take to reload, and every
rem  barrel of dual and triple guns.
rem
rem  How to use: put this file in your Sword of the Stars folder, next to
rem  "Sword of the Stars.exe", and double-click it.
rem
rem  The original program is only read, never changed. The copy differs from it
rem  by one setting (the "large address aware" flag), four small changes for gates
rem  and three for auto resolve, listed below. To undo, delete the copy.
rem
rem  If you made the copy with an older version of this file, run this one again.
rem  It replaces that copy with a new one.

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

# The gate changes, for the version of the game named above. Each one is only made
# if the old bytes are found in exactly that place.
$gateSize = @{ At = 0x4912D9
    # How much one gate adds, set after a gate tech is researched.
    Old = [byte[]](0x8B,0x96,0x48,0x01,0x00,0x00,  # mov edx,[player+148h]   (gate size now)
                   0x3B,0x11,                      # cmp edx,[ecx]           (4 or 8, from StrategyVars.txt)
                   0x7C,0x06,                      # jl  use the new value
                   0x8D,0x8E,0x48,0x01,0x00,0x00,  # lea ecx,[player+148h]
                   0x8B,0x09,                      # mov ecx,[ecx]
                   0x89,0x8E,0x48,0x01,0x00,0x00)  # mov [player+148h],ecx
    New = [byte[]](0x8B,0x01,                      # mov eax,[ecx]           (4 or 8, from StrategyVars.txt)
                   0x83,0x7E,0x5C,0x01,            # cmp [player+5Ch],1      (is this race the Hiver?)
                   0x74,0x02,                      # je  keep 4 or 8
                   0xB0,0x64,                      # mov al,100              (every other race)
                   0x3B,0x86,0x48,0x01,0x00,0x00,  # cmp eax,[player+148h]
                   0x7E,0x06,                      # jle done                (never make it smaller)
                   0x89,0x86,0x48,0x01,0x00,0x00)  # mov [player+148h],eax
}
$gateStation = @(
    # When a build is finished, call the new code below instead of "refresh ship".
    @{ At = 0x490224
       Old = [byte[]](0xE8,0x07,0xEE,0xF8,0xFF)
       New = [byte[]](0xE8,0x77,0xBB,0x14,0x00) },
    # New code in unused space: refresh the ship, and if it is a station (800000h)
    # with a gate (40h), run the game's own "deploy gate" on it.
    @{ At = 0x5DBDA0
       Old = [byte[]](0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,
        0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,
        0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00)
       New = [byte[]](0x51,0xE8,0x8A,0x32,0xE4,0xFF,0x59,0x8B,0x41,0x14,0x8B,0x80,0xB8,0x00,0x00,0x00,
        0x25,0x40,0x00,0x80,0x00,0x3D,0x40,0x00,0x80,0x00,0x75,0x0B,0x6A,0x00,0x51,0x8B,
        0x4D,0xD4,0xE8,0x89,0x4D,0xDB,0xFF,0xC3) },
    # When the game puts saved ships back in a system, check "is it a deployed gate?"
    # before "is it a station?" instead of after, so a gate station stays a gate.
    @{ At = 0x3AB0D3
       Old = [byte[]](0x8B,0xC1,0x25,0x00,0x00,0x80,0x00,0x89,0x45,0xD4,0x8B,0xC3,0x74,0x19,0x85,0xC0,
        0x75,0x15,0x85,0xD2,0x0F,0x84,0x54,0x01,0x00,0x00,0x56,0x8B,0xCA,0xE8,0x6B,0x57,
        0xFA,0xFF,0xE9,0x47,0x01,0x00,0x00,0x38,0x47,0xA8,0x74,0x15,0x85,0xD2,0x0F,0x84,
        0x3A,0x01,0x00,0x00,0x56,0x8B,0xCA,0xE8,0x21,0x57,0xFA,0xFF,0xE9,0x2D,0x01,0x00,
        0x00)
       New = [byte[]](0x38,0x5F,0xA8,0x74,0x15,0x85,0xD2,0x0F,0x84,0x61,0x01,0x00,0x00,0x56,0x8B,0xCA,
        0xE8,0x48,0x57,0xFA,0xFF,0xE9,0x54,0x01,0x00,0x00,0xF7,0xC1,0x00,0x00,0x80,0x00,
        0x74,0x15,0x85,0xD2,0x0F,0x84,0x44,0x01,0x00,0x00,0x56,0x8B,0xCA,0xE8,0x5B,0x57,
        0xFA,0xFF,0xE9,0x37,0x01,0x00,0x00,0x33,0xC0,0x90,0x90,0x90,0x90,0x90,0x90,0x90,
        0x90) }
)

# The auto resolve change. The game's own sum ignores how long a weapon takes to
# reload, so a missile with a 33 second reload counts like a gun that fires every
# few seconds. It also counts a dual or triple gun as one gun. The new code
# multiplies each weapon's damage against ships by 8 / recharge_time (8 seconds is
# the middle value of this mod's guns), and by the number of barrels. That number
# is the digit in the weapon's model1 name, as in barrel_s2_uvlaser.x. Point
# defense, mines, drones, planets and battles you play yourself are not changed.
$autoResolve = @(
    # When auto resolve has worked out a weapon's damage, go to the new code below.
    @{ At = 0x2F270F
       Old = [byte[]](0xD9,0xC9,0xD9,0x5B,0x2C)
       New = [byte[]](0xE9,0xB4,0x96,0x2E,0x00) },
    # New code in unused space: skip point defense and special weapons, count the
    # reload time, go to the barrel code below, then store the damage and go back.
    @{ At = 0x5DBDC8
       Old = [byte[]](0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,
        0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,
        0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,
        0x00,0x00,0x00,0x00,0x00,0x00,0x00)
       New = [byte[]](0xD9,0xC9,0xF6,0x43,0x04,0x04,0x75,0x27,0xF6,0x43,0x04,0x13,0x74,0x21,0x8B,0x4B,
        0x24,0xE3,0x1C,0x8B,0x4B,0x20,0x83,0xB9,0x0C,0x02,0x00,0x00,0x00,0x7E,0x10,0x6A,
        0x08,0xDA,0x0C,0x24,0xD8,0xB1,0x0C,0x02,0x00,0x00,0xE9,0x4A,0x65,0xE3,0xFF,0xD9,
        0x5B,0x2C,0xE9,0x15,0x69,0xD1,0xFF) },
    # New code in unused space: count the barrels.
    @{ At = 0x412341
       Old = [byte[]](0xCC,0xCC,0xCC,0xCC,0xCC,0xCC,0xCC,0xCC,0xCC,0xCC,0xCC,0xCC,0xCC,0xCC,0xCC,0xCC,
        0xCC,0xCC,0xCC,0xCC,0xCC,0xCC,0xCC,0xCC,0xCC,0xCC,0xCC,0xCC,0xCC,0xCC,0xCC,0xCC,
        0xCC,0xCC,0xCC,0xCC,0xCC,0xCC,0xCC,0xCC,0xCC,0xCC,0xCC,0xCC,0xCC,0xCC,0xCC)
       New = [byte[]](0x8D,0x91,0xF4,0x00,0x00,0x00,0x83,0x7A,0x14,0x10,0x72,0x02,0x8B,0x12,0x80,0x7A,
        0x09,0x5F,0x75,0x15,0x0F,0xB6,0x52,0x08,0x83,0xEA,0x30,0x89,0x14,0x24,0x83,0xEA,
        0x02,0x83,0xFA,0x01,0x77,0x03,0xDA,0x0C,0x24,0x59,0xE9,0x87,0x9A,0x1C,0x00) }
)
# A copy made by the version of this file that counted reload time but not barrels.
$reloadOnlyHash = '20A5E8212DACEFFA3D30FE467C876C4FA5521A6B2EB019B58472682CC7D988E0'

function Test-Bytes([byte[]]$bytes, $change, [string]$which) {
    $part = $change[$which]
    if ($change.At + $part.Length -gt $bytes.Length) { return $false }
    for ($i = 0; $i -lt $part.Length; $i++) {
        if ($bytes[$change.At + $i] -ne $part[$i]) { return $false }
    }
    return $true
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

    # The memory setting is bit 0x20 of the "characteristics" field.
    $tested = (Get-Sha256 $bytes) -eq $testedHash
    $flagAt = $pe + 22
    $bytes[$flagAt] = [byte]($bytes[$flagAt] -bor 0x20)
    $memoryOnly = Get-Sha256 $bytes

    # The gate changes. They belong together, so make all of them or none.
    $changes = @($gateSize) + $gateStation
    $gates = $true
    foreach ($change in $changes) { if (-not (Test-Bytes $bytes $change 'Old')) { $gates = $false } }
    $olderCopies = @($memoryOnly)
    if ($gates) {
        [Array]::Copy($gateSize.New, 0, $bytes, $gateSize.At, $gateSize.New.Length)
        $olderCopies += Get-Sha256 $bytes
        foreach ($change in $gateStation) { [Array]::Copy($change.New, 0, $bytes, $change.At, $change.New.Length) }
    }

    # The auto resolve change also needs all of its parts.
    $auto = $true
    foreach ($change in $autoResolve) { if (-not (Test-Bytes $bytes $change 'Old')) { $auto = $false } }
    if ($auto) {
        $olderCopies += (Get-Sha256 $bytes), $reloadOnlyHash
        foreach ($change in $autoResolve) { [Array]::Copy($change.New, 0, $bytes, $change.At, $change.New.Length) }
    }
    $wanted = Get-Sha256 $bytes

    $replacing = $false
    if ([IO.File]::Exists($target)) {
        $existing = Get-Sha256 ([IO.File]::ReadAllBytes($target))
        if ($existing -eq $wanted) {
            Write-Host 'You already have a correct "Sword of the Stars 4GB.exe". There is nothing to do.' -ForegroundColor Green
            if (-not $gates) { Write-Host 'It does not have the gate changes, because your game is a different version.' -ForegroundColor Yellow }
            if (-not $auto) { Write-Host 'It does not have the auto resolve change, because your game is a different version.' -ForegroundColor Yellow }
            exit 0
        }
        # Only a copy that an older version of this file made is replaced.
        if ($olderCopies -notcontains $existing) {
            Stop-Patch 'There is already a different "Sword of the Stars 4GB.exe" here, and it was left alone. Delete or rename it, then run this again.'
        }
        try { [IO.File]::Delete($target) }
        catch { Stop-Patch 'Could not replace the old "Sword of the Stars 4GB.exe". Close the game and run this again.' }
        $replacing = $true
    }

    # CreateNew never overwrites an existing file.
    $stream = New-Object IO.FileStream($target, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write)
    $created = $true
    try { $stream.Write($bytes, 0, $bytes.Length) } finally { $stream.Dispose() }

    if ((Get-Sha256 ([IO.File]::ReadAllBytes($target))) -ne $wanted) {
        throw 'The new file did not save correctly.'
    }

    if ($replacing) { Write-Host 'Done. Replaced the old "Sword of the Stars 4GB.exe" with a new one.' -ForegroundColor Green }
    else { Write-Host 'Done. Made "Sword of the Stars 4GB.exe".' -ForegroundColor Green }
    Write-Host 'Start that program instead of the original to play with up to 4 GB of memory.'
    if ($gates) { Write-Host 'It also has the bigger gates (100 per gate) and working gate stations for every race except the Hiver.' }
    else { Write-Host 'It does not have the gate changes, because your game is a different version.' -ForegroundColor Yellow }
    if ($auto) { Write-Host 'Auto resolve in it counts reload time and every barrel of dual and triple guns.' }
    else { Write-Host 'It does not have the auto resolve change, because your game is a different version.' -ForegroundColor Yellow }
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
