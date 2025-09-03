Add-Type -AssemblyName System.Windows.Forms

# Folder select dialog
$folderBrowser = New-Object System.Windows.Forms.FolderBrowserDialog
$folderBrowser.Description = "Select a folder for batch rename"

if ($folderBrowser.ShowDialog() -eq "OK") {
    $folderPath = $folderBrowser.SelectedPath

    # User input
    $oldText = Read-Host "Enter text to replace"
    $newText = Read-Host "Enter new text"

    # Regex pattern with case-insensitive flag
    $pattern = "(?i)" + [regex]::Escape($oldText)

    # Files loop
    Get-ChildItem -Path $folderPath -File | ForEach-Object {
        if ($_.Name -match $pattern) {
            $newName = $_.Name -replace $pattern, $newText
            Rename-Item -Path $_.FullName -NewName $newName
            Write-Host "Renamed: $($_.Name) → $newName"
        }
    }

    Write-Host "`n✅ Rename Completed!"
}
