# Build script for the Pedrosas Informatica static site.
# Assembles src/template.html + src/partials/* + src/pages/*.content.html into the
# final static HTML files at the project root, then compiles Tailwind CSS with the
# standalone CLI (tools/tailwindcss.exe). No Node/npm required.

$ErrorActionPreference = "Stop"
$root = $PSScriptRoot
$utf8NoBom = New-Object System.Text.UTF8Encoding($false)

function Read-Text($relPath) {
    return [System.IO.File]::ReadAllText((Join-Path $root $relPath), $utf8NoBom)
}

function Write-Text($relPath, $content) {
    [System.IO.File]::WriteAllText((Join-Path $root $relPath), $content, $utf8NoBom)
}

$template       = Read-Text "src/template.html"
$navbarPartial  = Read-Text "src/partials/navbar.html"
$footerPartial  = Read-Text "src/partials/footer.html"
$whatsapp       = Read-Text "src/partials/whatsapp.html"
$jsonld         = Read-Text "src/partials/jsonld.html"
$scriptsPartial = Read-Text "src/partials/scripts.html"
$navScriptDynamic = Read-Text "src/partials/navbar-script-dynamic.html"
$navScriptStatic  = Read-Text "src/partials/navbar-script-static.html"
$formScript       = Read-Text "src/partials/form-script.html"

# Page manifest: content file, navbar behaviour, whether the page has a form.
# NOTE: title/description text lives in src/pages/meta.json, NOT as literals in this
# file. Windows PowerShell 5.1 reads a BOM-less .ps1 source file using the system
# ANSI codepage, not UTF-8 - any accented character typed directly into this script
# gets silently corrupted at parse time (mojibake) even though everything else in the
# build (which reads content via Read-Text/.NET UTF8) is unaffected. Keep this file
# ASCII-only and put all real copy in the UTF-8 data/partial/content files instead.
$pages = @(
    @{ Output = "index.html";      Content = "src/pages/index.content.html";      NavbarSolidByDefault = $false; HasForm = $true },
    @{ Output = "servicos.html";   Content = "src/pages/servicos.content.html";   NavbarSolidByDefault = $true;  HasForm = $false },
    @{ Output = "empresas.html";   Content = "src/pages/empresas.content.html";   NavbarSolidByDefault = $true;  HasForm = $false },
    @{ Output = "sobre-nos.html";  Content = "src/pages/sobre-nos.content.html";  NavbarSolidByDefault = $true;  HasForm = $false },
    @{ Output = "contactos.html";  Content = "src/pages/contactos.content.html";  NavbarSolidByDefault = $true;  HasForm = $true }
)

$meta = (Read-Text "src/pages/meta.json") | ConvertFrom-Json

foreach ($page in $pages) {
    $navbar = $navbarPartial.Replace("{{NAVBAR_CLASS}}", $(if ($page.NavbarSolidByDefault) { " navbar-solid" } else { "" }))

    $scripts = $scriptsPartial.Replace("{{NAVBAR_SCRIPT}}", $(if ($page.NavbarSolidByDefault) { $navScriptStatic } else { $navScriptDynamic }))
    $scripts = $scripts.Replace("{{FORM_SCRIPT}}", $(if ($page.HasForm) { $formScript } else { "" }))

    $main = Read-Text $page.Content
    $pageMeta = $meta.($page.Output)

    $out = $template
    $out = $out.Replace("{{TITLE}}", $pageMeta.title)
    $out = $out.Replace("{{DESCRIPTION}}", $pageMeta.description)
    $out = $out.Replace("{{JSONLD}}", $jsonld)
    $out = $out.Replace("{{NAVBAR}}", $navbar)
    $out = $out.Replace("{{MAIN}}", $main)
    $out = $out.Replace("{{FOOTER}}", $footerPartial)
    $out = $out.Replace("{{WHATSAPP}}", $whatsapp)
    $out = $out.Replace("{{SCRIPTS}}", $scripts)

    Write-Text $page.Output $out
    Write-Host "Built $($page.Output)"
}

# Compile Tailwind CSS (standalone CLI, no Node) after the pages exist so class scanning sees final markup.
$tailwindExe = Join-Path $root "tools/tailwindcss.exe"
if (Test-Path $tailwindExe) {
    & $tailwindExe -i (Join-Path $root "src/input.css") -o (Join-Path $root "assets/css/site.css") --minify
    Write-Host "Compiled assets/css/site.css"
} else {
    Write-Warning "tools/tailwindcss.exe not found - CSS not compiled. Download the standalone CLI into tools/ and re-run."
}
