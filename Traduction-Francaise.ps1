# Installateur / desinstallateur de la traduction francaise de Here Comes Niko! (Windows).
# Usage : Traduction-Francaise.bat [install|uninstall|status] [--path DOSSIER_AA]
# Sans argument : menu interactif.
# DOSSIER_AA = ...\Here Comes Niko!_Data\StreamingAssets\aa
$ErrorActionPreference = 'Stop'

$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$ModDir    = Join-Path $ScriptDir 'mod'
$BundleFiles = @(
    '03643a7590b5e5d24f7286ab93571f42.bundle',
    '1ebd1bfc2cf2ee11e05e34646eeaae24.bundle',
    '47fd85a3711cc918b9391297118d79a1.bundle',
    '4905b544ea8643a95f63893877c89d79.bundle',
    '54e0eb42cb06f0808be450e22ffe472e.bundle',
    '57e9523e19cf1a89cdc9e22b2a40aeae.bundle',
    '7c0c7f4a4151a211dafd5ab26b1a26d4.bundle',
    '7e1a6ed7244a96f59ff930022c491c65.bundle',
    'a5095773b90b017868b45691d27b235d.bundle',
    'd8b95ac8328e2ebb27daa09891c37640.bundle'
)
$GameRel    = 'steamapps\common\Here Comes Niko\Here Comes Niko!_Data\StreamingAssets\aa'
$BackupName = '_Backup_FR_Orig'

function Say([string]$Text) { Write-Host $Text }
function Err([string]$Text) { [Console]::Error.WriteLine($Text) }

function Find-Game {
    $roots = New-Object System.Collections.Generic.List[string]
    foreach ($key in @('HKCU:\Software\Valve\Steam', 'HKLM:\SOFTWARE\WOW6432Node\Valve\Steam', 'HKLM:\SOFTWARE\Valve\Steam')) {
        if (Test-Path $key) {
            $props = Get-ItemProperty $key
            if ($props.SteamPath)   { $roots.Add($props.SteamPath) }
            if ($props.InstallPath) { $roots.Add($props.InstallPath) }
        }
    }
    foreach ($var in @('ProgramFiles(x86)', 'ProgramFiles')) {
        $base = [Environment]::GetEnvironmentVariable($var)
        if ($base) { $roots.Add((Join-Path $base 'Steam')) }
    }

    $libraries = New-Object System.Collections.Generic.List[string]
    foreach ($root in $roots) {
        if ($libraries -notcontains $root) { $libraries.Add($root) }
        $vdf = Join-Path $root 'steamapps\libraryfolders.vdf'
        if (Test-Path $vdf) {
            foreach ($line in Get-Content -LiteralPath $vdf) {
                if ($line -match '"path"\s+"([^"]+)"') {
                    $lib = $Matches[1].Replace('\\', '\')
                    if ($libraries -notcontains $lib) { $libraries.Add($lib) }
                }
            }
        }
    }

    foreach ($lib in $libraries) {
        $candidate = Join-Path $lib $GameRel
        if (Test-Path -LiteralPath $candidate -PathType Container) { return $candidate }
    }
    return $null
}

function Resolve-AA([string]$Custom) {
    if ($Custom) { return $Custom }
    return (Find-Game)
}

function Test-Payload {
    foreach ($f in $BundleFiles) {
        if (-not (Test-Path -LiteralPath (Join-Path $ModDir ('StandaloneWindows64\' + $f)) -PathType Leaf)) {
            Err "Fichier du mod manquant : $(Join-Path $ModDir ('StandaloneWindows64\' + $f))"
            return $false
        }
    }
    if (-not (Test-Path -LiteralPath (Join-Path $ModDir 'catalog.json') -PathType Leaf)) {
        Err "Fichier du mod manquant : $(Join-Path $ModDir 'catalog.json')"
        return $false
    }
    return $true
}

function Test-GameRunning {
    $proc = Get-Process -Name 'Here Comes Niko!' -ErrorAction SilentlyContinue
    return ($null -ne $proc)
}

function Test-SameFile([string]$A, [string]$B) {
    $ha = (Get-FileHash -LiteralPath $A -Algorithm SHA256).Hash
    $hb = (Get-FileHash -LiteralPath $B -Algorithm SHA256).Hash
    return ($ha -eq $hb)
}

function Install-One([string]$Src, [string]$Dst, [string]$Bak) {
    if ((Test-Path -LiteralPath $Dst -PathType Leaf) -and -not (Test-Path -LiteralPath $Bak -PathType Leaf)) {
        $bakDir = Split-Path -Parent $Bak
        if (-not (Test-Path -LiteralPath $bakDir -PathType Container)) {
            New-Item -ItemType Directory -Path $bakDir -Force | Out-Null
        }
        try {
            Copy-Item -LiteralPath $Dst -Destination $Bak -Force
        } catch {
            Err "Sauvegarde impossible : $Dst ($($_.Exception.Message))"
            return $false
        }
    }
    $dstDir = Split-Path -Parent $Dst
    if (-not (Test-Path -LiteralPath $dstDir -PathType Container)) {
        New-Item -ItemType Directory -Path $dstDir -Force | Out-Null
    }
    try {
        Copy-Item -LiteralPath $Src -Destination $Dst -Force
    } catch {
        Err "Copie impossible : $Dst ($($_.Exception.Message))"
        return $false
    }
    if (-not (Test-SameFile $Src $Dst)) {
        Err "Verification echouee apres copie : $Dst"
        return $false
    }
    return $true
}

function Do-Install([string]$AA) {
    if (-not (Test-Payload)) { return $false }
    if (Test-GameRunning) {
        Err "Le jeu est lance. Ferme Here Comes Niko! puis relance l'installation."
        return $false
    }
    if (-not (Test-Path -LiteralPath (Join-Path $AA 'StandaloneWindows64') -PathType Container)) {
        Err "Dossier introuvable : $(Join-Path $AA 'StandaloneWindows64')"
        return $false
    }
    foreach ($f in $BundleFiles) {
        $src = Join-Path $ModDir ('StandaloneWindows64\' + $f)
        $dst = Join-Path $AA ('StandaloneWindows64\' + $f)
        $bak = Join-Path $AA ($BackupName + '\StandaloneWindows64\' + $f)
        if (-not (Install-One $src $dst $bak)) { return $false }
    }
    if (-not (Install-One (Join-Path $ModDir 'catalog.json') (Join-Path $AA 'catalog.json') (Join-Path $AA ($BackupName + '\catalog.json')))) { return $false }
    Say "Traduction francaise installee dans : $AA"
    Say "Sauvegarde des fichiers d'origine : $(Join-Path $AA $BackupName)"
    Say "Lance le jeu : le menu et les dialogues sont en francais."
    return $true
}

function Do-Uninstall([string]$AA) {
    if (Test-GameRunning) {
        Err "Le jeu est lance. Ferme Here Comes Niko! puis relance la desinstallation."
        return $false
    }
    if (-not (Test-Path -LiteralPath (Join-Path $AA 'StandaloneWindows64') -PathType Container)) {
        Err "Dossier introuvable : $(Join-Path $AA 'StandaloneWindows64')"
        return $false
    }
    $bakRoot = Join-Path $AA $BackupName
    if (-not (Test-Path -LiteralPath $bakRoot -PathType Container)) {
        Err "Sauvegarde introuvable : $bakRoot"
        Err "Restaure les fichiers du jeu avec Steam (Proprietes > Fichiers installes > Verifier)."
        return $false
    }
    $restored = 0
    $failed = $false
    foreach ($f in $BundleFiles) {
        $dst = Join-Path $AA ('StandaloneWindows64\' + $f)
        $bak = Join-Path $bakRoot ('StandaloneWindows64\' + $f)
        if (Test-Path -LiteralPath $bak -PathType Leaf) {
            try {
                Copy-Item -LiteralPath $bak -Destination $dst -Force
                Remove-Item -LiteralPath $bak -Force
                $restored++
            } catch {
                Err "Restauration impossible : $f ($($_.Exception.Message))"
                $failed = $true
            }
        }
    }
    $catBak = Join-Path $bakRoot 'catalog.json'
    if (Test-Path -LiteralPath $catBak -PathType Leaf) {
        try {
            Copy-Item -LiteralPath $catBak -Destination (Join-Path $AA 'catalog.json') -Force
            Remove-Item -LiteralPath $catBak -Force
            $restored++
        } catch {
            Err "Restauration impossible : catalog.json ($($_.Exception.Message))"
            $failed = $true
        }
    }
    Get-ChildItem -LiteralPath $bakRoot -Recurse -Force -ErrorAction SilentlyContinue | Sort-Object { $_.FullName.Length } -Descending | Remove-Item -Force -ErrorAction SilentlyContinue
    Remove-Item -LiteralPath $bakRoot -Force -ErrorAction SilentlyContinue
    if ($failed) { return $false }
    Say "Traduction francaise desinstallee ($restored fichier(s) restaure(s))."
    Say "Le jeu est revenu a l'anglais."
    return $true
}

function Do-Status([string]$AA) {
    if (-not (Test-Path -LiteralPath (Join-Path $AA 'StandaloneWindows64') -PathType Container)) {
        Err "Dossier introuvable : $(Join-Path $AA 'StandaloneWindows64')"
        return $false
    }
    Say "Dossier : $AA"
    $entries = @(@{ Src = (Join-Path $ModDir 'catalog.json'); Name = 'catalog.json' })
    foreach ($f in $BundleFiles) {
        $entries += @{ Src = (Join-Path $ModDir ('StandaloneWindows64\' + $f)); Name = ('StandaloneWindows64\' + $f) }
    }
    foreach ($e in $entries) {
        $target = Join-Path $AA $e.Name
        if (-not (Test-Path -LiteralPath $target -PathType Leaf)) {
            $state = 'absent'
        } elseif (Test-SameFile $e.Src $target) {
            $state = 'installe (identique au mod)'
        } else {
            $state = 'present mais different du mod (jeu mis a jour ?)'
        }
        Say ("  {0,-52} {1}" -f $e.Name, $state)
    }
    if (Test-Path -LiteralPath (Join-Path $AA $BackupName) -PathType Container) {
        Say "Sauvegarde des originaux presente : $(Join-Path $AA $BackupName)"
    } else {
        Say "Aucune sauvegarde des originaux."
    }
    return $true
}

function Show-Usage {
    Say "Usage : Traduction-Francaise.bat [install|uninstall|status] [--path DOSSIER_AA]"
    Say "Sans argument : menu interactif."
    Say "DOSSIER_AA = ...\Here Comes Niko!_Data\StreamingAssets\aa (detecte automatiquement sinon)."
}

$action = ''
$customPath = ''
$i = 0
while ($i -lt $args.Count) {
    $a = [string]$args[$i]
    switch ($a) {
        'install'   { $action = $a }
        'uninstall' { $action = $a }
        'status'    { $action = $a }
        '--path' {
            $i++
            if ($i -ge $args.Count) { Err "--path attend un dossier"; exit 2 }
            $customPath = [string]$args[$i]
        }
        default { Err "Option inconnue : $a"; Show-Usage; exit 2 }
    }
    $i++
}

$aa = Resolve-AA $customPath
if (-not $aa) {
    if ($action) {
        Err "Jeu introuvable automatiquement. Relance avec --path DOSSIER_AA."
        exit 1
    }
    Err "Jeu introuvable automatiquement."
    $customPath = Read-Host "Chemin du dossier aa"
    $aa = Resolve-AA $customPath
    if (-not $aa -or -not (Test-Path -LiteralPath (Join-Path $aa 'StandaloneWindows64') -PathType Container)) {
        Err "Dossier invalide."
        exit 1
    }
}

if (-not $action) {
    Say "=== Here Comes Niko! - traduction francaise ==="
    Say "Dossier : $aa"
    Say "  1) Installer"
    Say "  2) Desinstaller"
    Say "  3) Etat"
    $choice = Read-Host "Choix [1-3]"
    switch ($choice) {
        '1' { $action = 'install' }
        '2' { $action = 'uninstall' }
        '3' { $action = 'status' }
        default { Err "Choix invalide."; exit 2 }
    }
}

switch ($action) {
    'install'   { if (-not (Do-Install $aa))   { exit 1 } }
    'uninstall' { if (-not (Do-Uninstall $aa)) { exit 1 } }
    'status'    { if (-not (Do-Status $aa))    { exit 1 } }
}
exit 0
