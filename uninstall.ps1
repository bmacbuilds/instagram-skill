# Removes Instagram on Windows: only the skill folders our installer marked as ours. Nothing you made with it is ever touched.
$ErrorActionPreference = "Stop"
$Commands = @("today", "reel", "viral", "caption", "carousel", "story", "profile", "plan", "cleanup", "comment", "reply", "dm", "repurpose", "audit")   # written by scripts/sync.py from skill.json
$removed = 0
foreach ($base in "instagram", "bmac-instagram") {
  foreach ($name in @($base) + @($Commands | ForEach-Object { "$base-$_" })) {
    $dir = Join-Path $HOME ".claude\skills\$name"
    if (-not (Test-Path -LiteralPath $dir)) { continue }
    if (Test-Path -LiteralPath (Join-Path $dir ".instagram-install")) {
      Remove-Item -Recurse -Force -LiteralPath $dir; $removed++
    } else {
      Write-Output "Left $dir alone: Instagram did not install it."
    }
  }
}
if ($removed -gt 0) { Write-Output "Removed Instagram ($removed skill folders)." } else { Write-Output "Instagram was not installed." }
