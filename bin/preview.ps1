# Local site preview on Windows.
# For this process only, puts on PATH:
#   - bin\windows, whose "convert" shim forwards to ImageMagick 7's "magick"
#     (otherwise "convert" resolves to the System32 disk utility), and
#   - the per-user Python Scripts folder, where "pip install --user nbconvert"
#     puts the "jupyter" command used to render assets/jupyter notebooks.
# Then serves the site at http://localhost:4000 (IPv4 and IPv6, so Firefox
# works too) with live reload.
# Extra arguments are passed to jekyll, e.g. .\bin\preview.ps1 --incremental
$userScripts = python -c "import os, sysconfig; print(sysconfig.get_path('scripts', os.name + '_user'))"
$env:PATH = (Join-Path $PSScriptRoot 'windows') + ';' + $userScripts + ';' + $env:PATH
Set-Location (Split-Path $PSScriptRoot -Parent)
bundle exec jekyll serve --host localhost --livereload @args
