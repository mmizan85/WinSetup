<#
    Project: WinSetup Pro (Ultimate Edition)
    Features: 200+ Apps, Multi-Category Memory, Dark UI, Silent Install
    Authorize : Mohammod Mizanur Rahman
#>

# 1. Setup UI Framework
Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing
[System.Windows.Forms.Application]::EnableVisualStyles()

# ---------------------------------------------------------
# GLOBAL MEMORY 
# ---------------------------------------------------------
$GlobalSelections = @{} # Stores "DisplayName" = $True/$False

# ---------------------------------------------------------
# SOFTWARE CATALOG (200+ Tools)
# ---------------------------------------------------------
$SoftwareCatalog = [ordered]@{
    
    "🔥 Must Have Essentials" = [ordered]@{
        "Google Chrome" = "Google.Chrome"
        "Mozilla Firefox" = "Mozilla.Firefox"
        "VLC Media Player" = "VideoLAN.VLC"
        "WinRAR" = "WinRAR.WinRAR"
        "7-Zip" = "7zip.7zip"
        "Internet Download Manager" = "Tonec.IDM"
        "Zoom Meeting" = "Zoom.Zoom"
        "Discord" = "Discord.Discord"
        "WhatsApp Desktop" = "WhatsApp.WhatsApp"
        "Adobe Acrobat Reader" = "Adobe.Acrobat.Reader.64-bit"
        "Microsoft PowerToys" = "Microsoft.PowerToys"
        "Everything Search" = "voidtools.Everything"
    }

    "🌐 Browsers" = [ordered]@{
        "Microsoft Edge" = "Microsoft.Edge"
        "Brave Browser" = "Brave.Brave"
        "Opera" = "Opera.Opera"
        "Opera GX" = "Opera.OperaGX"
        "Vivaldi" = "Vivaldi.Vivaldi"
        "Tor Browser" = "TorProject.TorBrowser"
        "LibreWolf" = "LibreWolf.LibreWolf"
        "Waterfox" = "Waterfox.Waterfox"
    }

    "👨‍💻 Development Tools" = [ordered]@{
        "Visual Studio Code" = "Microsoft.VisualStudioCode"
        "Sublime Text 4" = "SublimeHQ.SublimeText.4"
        "Notepad++" = "Notepad++.Notepad++"
        "Git" = "Git.Git"
        "GitHub Desktop" = "GitHub.GitHubDesktop"
        "Python 3.12" = "Python.Python.3.12"
        "Node.js (LTS)" = "OpenJS.NodeJS.LTS"
        "Golang" = "GoLang.Go"
        "Rust" = "Rustlang.Rustup"
        "Java JDK 17" = "Oracle.JDK.17"
        "Docker Desktop" = "Docker.DockerDesktop"
        "Postman" = "Postman.Postman"
        "Android Studio" = "Google.AndroidStudio"
        "IntelliJ IDEA Community" = "JetBrains.IntelliJIDEA.Community"
        "PyCharm Community" = "JetBrains.PyCharm.Community"
        "Cmake" = "Kitware.CMake"
    }

    "🎬 Media & Streaming" = [ordered]@{
        "PotPlayer" = "Daum.PotPlayer"
        "KMPlayer" = "Pandora.KMPlayer"
        "GOM Player" = "GOMLab.GOMPlayer"
        "Spotify" = "Spotify.Spotify"
        "iTunes" = "Apple.iTunes"
        "Audacity" = "Audacity.Audacity"
        "K-Lite Codec Pack Full" = "CodecGuide.K-LiteCodecPack.Full"
        "HandBrake" = "HandBrake.HandBrake"
        "Foobar2000" = "PeterPawlowski.Foobar2000"
        "SoundCloud" = "SoundCloud.SoundCloud"
    }

    "🎨 Graphics & Design" = [ordered]@{
        "Blender 3D" = "BlenderFoundation.Blender"
        "GIMP" = "GIMP.GIMP"
        "Inkscape" = "Inkscape.Inkscape"
        "Krita" = "Krita.Krita"
        "Paint.NET" = "dotPDN.PaintDotNet"
        "Figma" = "Figma.Figma"
        "Canva" = "Canva.Canva"
        "ShareX" = "ShareX.ShareX"
        "Lightshot" = "Skillbrains.Lightshot"
        "OBS Studio" = "OBSProject.OBSStudio"
        "DaVinci Resolve" = "BlackmagicDesign.DaVinciResolve"
        "Shotcut" = "Meltytech.Shotcut"
    }

    "💬 Communication" = [ordered]@{
        "Telegram Desktop" = "Telegram.TelegramDesktop"
        "Signal" = "Signal.Signal"
        "Skype" = "Microsoft.Skype"
        "Microsoft Teams" = "Microsoft.Teams"
        "Slack" = "SlackTechnologies.Slack"
        "Viber" = "Viber.Viber"
        "Messenger" = "Facebook.Messenger"
        "Thunderbird" = "Mozilla.Thunderbird"
    }

    "🎮 Gaming Clients" = [ordered]@{
        "Steam" = "Valve.Steam"
        "Epic Games Launcher" = "EpicGames.EpicGamesLauncher"
        "Ubisoft Connect" = "Ubisoft.Connect"
        "EA App" = "ElectronicArts.EADesktop"
        "GOG Galaxy" = "GOG.Galaxy"
        "Battle.net" = "Blizzard.BattleNet"
        "Roblox" = "Roblox.Roblox"
        "GeForce Experience" = "Nvidia.GeForceExperience"
        "MSI Afterburner" = "Guru3D.Afterburner"
        "Logitech G Hub" = "Logitech.GHub"
        "Razer Synapse" = "Razer.Synapse"
    }

    "🛠️ System Utilities" = [ordered]@{
        "CCleaner" = "Piriform.CCleaner"
        "BleachBit" = "BleachBit.BleachBit"
        "Rufus" = "Rufus.Rufus"
        "CPU-Z" = "CPUID.CPU-Z"
        "GPU-Z" = "TechPowerUp.GPU-Z"
        "HWMonitor" = "CPUID.HWMonitor"
        "CrystalDiskInfo" = "CrystalDewWorld.CrystalDiskInfo"
        "TreeSize Free" = "JAMSoftware.TreeSize.Free"
        "Process Hacker" = "ProcessHacker.ProcessHacker"
        "Revo Uninstaller" = "RevoUninstaller.RevoUninstaller"
        "Speccy" = "Piriform.Speccy"
    }

    "📁 Office & Productivity" = [ordered]@{
        "LibreOffice" = "TheDocumentFoundation.LibreOffice"
        "WPS Office" = "Kingsoft.WPSOffice"
        "OpenOffice" = "Apache.OpenOffice"
        "Foxit PDF Reader" = "Foxit.FoxitReader"
        "PDF24 Creator" = "GeekSoftware.PDF24Creator"
        "Evernote" = "Evernote.Evernote"
        "Notion" = "Notion.Notion"
        "Obsidian" = "Obsidian.Obsidian"
        "Microsoft To Do" = "Microsoft.ToDo"
        "Google Drive" = "Google.Drive"
        "Dropbox" = "Dropbox.Dropbox"
    }

    "🛡️ Security" = [ordered]@{
        "Malwarebytes" = "Malwarebytes.Malwarebytes"
        "Bitwarden" = "Bitwarden.Bitwarden"
        "KeePassXC" = "KeePassXCTeam.KeePassXC"
        "LastPass" = "LogMeIn.LastPass"
        "NordVPN" = "NordSecurity.NordVPN"
        "ProtonVPN" = "Proton.ProtonVPN"
        "WireGuard" = "WireGuard.WireGuard"
    }

    "☁️ Network & Remote" = [ordered]@{
        "TeamViewer" = "TeamViewer.TeamViewer"
        "AnyDesk" = "AnyDesk.AnyDeskClient"
        "FileZilla" = "FileZilla.FileZilla"
        "PuTTY" = "PuTTY.PuTTY"
        "WinSCP" = "WinSCP.WinSCP"
        "Wireshark" = "WiresharkFoundation.Wireshark"
        "Nmap" = "Insecure.Nmap"
        "qBittorrent" = "qBittorrent.qBittorrent"
    }

    "🖥️ Virtualization & Runtimes" = [ordered]@{
        "Oracle VirtualBox" = "Oracle.VirtualBox"
        "VMware Workstation Player" = "VMware.WorkstationPlayer"
        ".NET Desktop Runtime 6" = "Microsoft.DotNet.DesktopRuntime.6"
        ".NET Desktop Runtime 7" = "Microsoft.DotNet.DesktopRuntime.7"
        ".NET Desktop Runtime 8" = "Microsoft.DotNet.DesktopRuntime.8"
        "DirectX Runtime" = "Microsoft.DirectX"
        "VC++ Redistributable 2015-2022" = "Microsoft.VCRedist.2015+.x64"
        "Java Runtime (JRE)" = "Oracle.JavaRuntimeEnvironment"
    }
}

# ---------------------------------------------------------
# UI SETUP (Dark Modern Theme)
# ---------------------------------------------------------
$Form = New-Object System.Windows.Forms.Form
$Form.Text = "WinSetup Automattic Software Installer Tools"
$Form.Size = New-Object System.Drawing.Size(700, 800)
$Form.StartPosition = "CenterScreen"
$Form.BackColor = "#1e1e1e"
$Form.ForeColor = "#ffffff"
$Form.FormBorderStyle = "FixedSingle"
$Form.MaximizeBox = $false

# Colors & Fonts
$ColorAccent = "#007acc"
$ColorDark = "#252526"
# $ColorLightText = "#f1f1f1"
$FontHeader = New-Object System.Drawing.Font("Segoe UI", 16, [System.Drawing.FontStyle]::Bold)
$FontNormal = New-Object System.Drawing.Font("Segoe UI", 11)
$FontList = New-Object System.Drawing.Font("Segoe UI", 12) # বড় ফন্ট প্যাডিংয়ের জন্য

# Header Panel
$HeaderPanel = New-Object System.Windows.Forms.Panel
$HeaderPanel.Size = New-Object System.Drawing.Size(700, 80)
$HeaderPanel.BackColor = $ColorDark
$HeaderPanel.Location = New-Object System.Drawing.Point(0,0)
$Form.Controls.Add($HeaderPanel)

# Title
$lblTitle = New-Object System.Windows.Forms.Label
$lblTitle.Text = "WinSetup Free and Open Source Tools"
$lblTitle.Location = New-Object System.Drawing.Point(20, 20)
$lblTitle.Size = New-Object System.Drawing.Size(500, 40)
$lblTitle.Font = $FontHeader
$lblTitle.ForeColor = $ColorAccent
$lblTitle.BackColor = "Transparent"
$HeaderPanel.Controls.Add($lblTitle)

# Subtitle
$lblSub = New-Object System.Windows.Forms.Label
$lblSub.Text = "Select multiple apps from different categories"
$lblSub.Location = New-Object System.Drawing.Point(25, 55)
$lblSub.Size = New-Object System.Drawing.Size(400, 20)
$lblSub.Font = New-Object System.Drawing.Font("Segoe UI", 10)
$lblSub.ForeColor = "#aaaaaa"
$lblSub.BackColor = "Transparent"
$HeaderPanel.Controls.Add($lblSub)

# Category Label
$lblCat = New-Object System.Windows.Forms.Label
$lblCat.Text = "Select Category:"
$lblCat.Location = New-Object System.Drawing.Point(25, 100)
$lblCat.Size = New-Object System.Drawing.Size(200, 25)
$lblCat.Font = $FontNormal
$lblCat.ForeColor = $ColorAccent
$Form.Controls.Add($lblCat)

# Category Dropdown
$cmbCategory = New-Object System.Windows.Forms.ComboBox
$cmbCategory.Location = New-Object System.Drawing.Point(25, 130)
$cmbCategory.Size = New-Object System.Drawing.Size(300, 35)
$cmbCategory.Font = $FontNormal
$cmbCategory.DropDownStyle = "DropDownList"
$cmbCategory.BackColor = $ColorDark
$cmbCategory.ForeColor = "#c5bcbc"
$cmbCategory.FlatStyle = "Flat"
$Form.Controls.Add($cmbCategory)

# Software List Box (With Padding Effect via Font & Spacing)
$chkList = New-Object System.Windows.Forms.CheckedListBox
$chkList.Location = New-Object System.Drawing.Point(25, 180)
$chkList.Size = New-Object System.Drawing.Size(635, 320)
$chkList.Font = $FontList
$chkList.BackColor = "#242222"
$chkList.ForeColor = "#f5f4ef"
$chkList.BorderStyle = "None"
$chkList.CheckOnClick = $true
$Form.Controls.Add($chkList)



# Selected Count Label
$lblCount = New-Object System.Windows.Forms.Label
$lblCount.Text = "Total Selected: 0"
$lblCount.Location = New-Object System.Drawing.Point(450, 140)
$lblCount.Size = New-Object System.Drawing.Size(200, 25)
$lblCount.Font = $FontNormal
$lblCount.ForeColor = "#00ff00"
$lblCount.TextAlign = "MiddleRight"
$Form.Controls.Add($lblCount)

# Progress Bar
$progressBar = New-Object System.Windows.Forms.ProgressBar
$progressBar.Location = New-Object System.Drawing.Point(25, 515)
$progressBar.Size = New-Object System.Drawing.Size(635, 12)
$progressBar.Style = "Continuous"
$Form.Controls.Add($progressBar)

# Log Window
$txtLog = New-Object System.Windows.Forms.RichTextBox
$txtLog.Location = New-Object System.Drawing.Point(25, 540)
$txtLog.Size = New-Object System.Drawing.Size(635, 130)
$txtLog.Font = New-Object System.Drawing.Font("Consolas", 10)
$txtLog.BackColor = "Black"
$txtLog.ForeColor = "#00FF00"
$txtLog.ReadOnly = $true
$txtLog.BorderStyle = "None"
$txtLog.Text = "Welcome to WinSetup . Ready to install...`n"
$Form.Controls.Add($txtLog)

# Install Button
$btnInstall = New-Object System.Windows.Forms.Button
$btnInstall.Text = "INSTALL SELECTED APPS"
$btnInstall.Location = New-Object System.Drawing.Point(25, 690)
$btnInstall.Size = New-Object System.Drawing.Size(635, 50)
$btnInstall.Font = New-Object System.Drawing.Font("Segoe UI", 14, [System.Drawing.FontStyle]::Bold)
$btnInstall.BackColor = $ColorAccent
$btnInstall.ForeColor = "#f6dcdc"
$btnInstall.FlatStyle = "Flat"
$btnInstall.Cursor = [System.Windows.Forms.Cursors]::Hand
$Form.Controls.Add($btnInstall)

# ---------------------------------------------------------
# LOGIC & EVENTS
# ---------------------------------------------------------

# Helper: Update Total Count
function Update-Count {
    $count = 0
    foreach ($k in $GlobalSelections.Keys) {
        if ($GlobalSelections[$k] -eq $true) { $count++ }
    }
    $lblCount.Text = "Total Selected: $count"
}

# Helper: Log Message
function Add-Log ($msg) {
    $txtLog.AppendText("[$((Get-Date).ToString('HH:mm:ss'))] $msg`n")
    $txtLog.ScrollToCaret()
    [System.Windows.Forms.Application]::DoEvents()
}

# 1. Load Categories
foreach ($cat in $SoftwareCatalog.Keys) { [void]$cmbCategory.Items.Add($cat) }

# 2. Category Change Event (LOAD LIST)
$cmbCategory.Add_SelectedIndexChanged({
    $chkList.Items.Clear()
    $selectedCat = $cmbCategory.SelectedItem
    $apps = $SoftwareCatalog[$selectedCat]
    
    foreach ($appName in $apps.Keys) {
        # Add Space for Padding Effect
        [void]$chkList.Items.Add($appName)
        
        # Restore selection from Memory
        if ($GlobalSelections.ContainsKey($appName) -and $GlobalSelections[$appName] -eq $true) {
            $idx = $chkList.Items.IndexOf($appName)
            $chkList.SetItemChecked($idx, $true)
        }
    }
})

# 3. Checkbox Click Event (SAVE TO MEMORY)
$chkList.Add_ItemCheck({
    param($sender, $e)
    $itemName = $chkList.Items[$e.Index]
    $isChecked = if ($e.NewValue -eq 'Checked') { $true } else { $false }
    
    # Save to Global Memory
    $GlobalSelections[$itemName] = $isChecked
    
    # Update Counter (Small delay to sync)
    Start-Sleep -Milliseconds 50
    Update-Count
})

# Initial Select
$cmbCategory.SelectedIndex = 0

# 4. Install Button Logic
$btnInstall.Add_Click({
    
    # Filter only selected items
    $finalList = @()
    foreach ($key in $GlobalSelections.Keys) {
        if ($GlobalSelections[$key] -eq $true) { $finalList += $key }
    }

    if ($finalList.Count -eq 0) {
        [System.Windows.Forms.MessageBox]::Show("No apps selected! Please check some boxes.", "Opps!")
        return
    }

    # Confirmation
    $confirm = [System.Windows.Forms.MessageBox]::Show("You are about to install $($finalList.Count) applications.`nAre you sure?", "Confirm Install", [System.Windows.Forms.MessageBoxButtons]::YesNo, [System.Windows.Forms.MessageBoxIcon]::Question)
    if ($confirm -eq 'No') { return }

    # Start Installation
    $btnInstall.Enabled = $false
    $btnInstall.Text = "Installing... Please do not close."
    $progressBar.Value = 0
    $step = 100 / $finalList.Count
    $current = 0

    Add-Log "----------------------------------------"
    Add-Log "Installation Started for $($finalList.Count) apps."

    foreach ($appName in $finalList) {
        # Find ID from Catalog
        $appID = $null
        foreach ($cat in $SoftwareCatalog.Values) {
            if ($cat.Contains($appName)) {
                $appID = $cat[$appName]
                break
            }
        }

        if ($appID) {
            Add-Log "Downloading: $appName ($appID)..."
            
            # Run Winget
            $proc = Start-Process winget -ArgumentList "install --id $appID -e --silent --accept-source-agreements --accept-package-agreements" -NoNewWindow -Wait -PassThru
            
            if ($proc.ExitCode -eq 0) {
                Add-Log "SUCCESS: $appName installed."
            } else {
                Add-Log "ERROR: Could not install $appName."
            }
        } else {
            Add-Log "Error: ID not found for $appName"
        }

        $current += $step
        if ($current -gt 100) { $current = 100 }
        $progressBar.Value = [int]$current
    }

    $progressBar.Value = 100
    Add-Log "----------------------------------------"
    Add-Log "ALL TASKS COMPLETED!"
    [System.Windows.Forms.MessageBox]::Show("Installation Finished Successfully!", "Done")
    $btnInstall.Text = "INSTALL SELECTED APPS"
    $btnInstall.Enabled = $true
})

# Run Form
[void]$Form.ShowDialog()
