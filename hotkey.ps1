# Hotkey — Ctrl+Alt+$vk execute un script, Ctrl+Alt+Q quitte
# Usage : definir $vk et $url avant iex

if (-not $vk) { $vk = 0x48 }
if (-not $url) { $url = "https://raw.github.com/IziPop/scripts/main/hidecursor.ps1" }

$src = 'using System; using System.Runtime.InteropServices; public class HK { [DllImport("user32.dll")] public static extern bool RegisterHotKey(IntPtr h, int id, uint mod, uint vk); [DllImport("user32.dll")] public static extern bool UnregisterHotKey(IntPtr h, int id); [DllImport("user32.dll")] public static extern bool GetMessage(out MSG m, IntPtr h, uint min, uint max); [StructLayout(LayoutKind.Sequential)] public struct MSG { public IntPtr hwnd; public uint message; public IntPtr wParam; public IntPtr lParam; public uint time; public int x; public int y; } }'
Add-Type -TypeDefinition $src

[void][HK]::RegisterHotKey([IntPtr]::Zero, 1, 0x0003, $vk)
[void][HK]::RegisterHotKey([IntPtr]::Zero, 2, 0x0003, 0x51)

$msg = New-Object HK+MSG

while ([HK]::GetMessage([ref]$msg, [IntPtr]::Zero, 0, 0)) {
    if ($msg.message -eq 0x0312) {
        $id = $msg.wParam.ToInt32()
        if ($id -eq 2) { break }
        if ($id -eq 1) { iex(irm $url) | Out-Null }
    }
}

[void][HK]::UnregisterHotKey([IntPtr]::Zero, 1)
[void][HK]::UnregisterHotKey([IntPtr]::Zero, 2)
