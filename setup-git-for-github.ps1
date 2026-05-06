# One-time Git fixes for publishing Smart2076 to GitHub from Windows.
# Run in PowerShell:  .\setup-git-for-github.ps1

Write-Host "Setting Git to use Windows certificate store (fixes many SSL errors to github.com)..."
git config --global http.sslBackend schannel

Write-Host ""
Write-Host "Done. Next steps (must do on github.com):"
Write-Host "  1. Create an EMPTY repo named exactly:  smarthome2076"
Write-Host "     https://github.com/new"
Write-Host "     Owner: Slimdavy81  —  do NOT add README / .gitignore / license on create."
Write-Host ""
Write-Host "  2. Push from this folder:"
Write-Host "     git push -u origin main"
Write-Host ""
Write-Host "When Git asks for credentials:"
Write-Host "  Username: Slimdavy81"
Write-Host "  Password: use a Personal Access Token (NOT your GitHub password)"
Write-Host "  Create token: https://github.com/settings/tokens  (enable 'repo' scope)"
Write-Host ""
Write-Host "If Cursor still says 'repository does not exist':"
Write-Host "  - Confirm step 1 — the repo URL must be https://github.com/Slimdavy81/smarthome2076"
Write-Host "  - Or remove old GitHub entries: Windows Search -> Credential Manager -> Windows Credentials -> remove github.com"
Write-Host ""
