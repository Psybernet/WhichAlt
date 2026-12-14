# Copies WhichAlt into the Retail AddOns folder (only the files the TOC loads, plus Media).
# Run from this folder:  .\deploy.ps1          then /reload in game.
#                        .\deploy.ps1 -Clean   also removes files the game doesn't need (.git, screenshots...).
param([switch]$Clean)
$tool = "C:\Dev\wow-tools\wow.py"
$args = @("-I", $tool, "deploy", "WhichAlt")
if ($Clean) { $args += "--clean" }
python @args
