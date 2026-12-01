# 创建桌面快捷方式：工作四象限任务板
# 由 一键启动.bat 调用；使用系统自带 WScript.Shell，零依赖。
$ErrorActionPreference = 'SilentlyContinue'

$root   = Split-Path -Parent $MyInvocation.MyCommand.Path
$page   = Join-Path $root 'index.html'
$name   = '工作四象限任务板'
$link   = Join-Path ([Environment]::GetFolderPath('Desktop')) ($name + '.lnk')

$ws = New-Object -ComObject WScript.Shell
$sc = $ws.CreateShortcut($link)
$sc.TargetPath       = $page
$sc.WorkingDirectory = $root
$sc.Description      = '工作四象限任务板 - 本地任务管理'
$sc.IconLocation     = "$env:SystemRoot\System32\imageres.dll,13"
$sc.Save()

if (Test-Path $link) {
    Write-Host ('桌面快捷方式已创建：' + $name)
} else {
    Write-Host '快捷方式创建失败，可直接双击 index.html 使用。'
}
