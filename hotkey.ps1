# Hotkey — Ctrl+Alt+$vk execute un script, Ctrl+Alt+Q quitte
# Usage : definir $vk et $url avant iex
# Ex: $vk=0x48;$url='https://...hidecursor.ps1';iex(irm https://...hotkey.ps1)

if (-not $vk) { $vk = 0x48 }
if (-not $url) { $url = "https://raw.github.com/IziPop/scripts/main/hidecursor.ps1" }

Add-Type @"
using System;
using System.Runtime.InteropServices;
public class HK {
    [DllImport("user32.dll")] public static extern bool RegisterHotKey(IntPtr h, int id, uint mod, uint vk);
    [DllImport("user32.dll")] public static extern bool UnregisterHotKey(IntPtr h, int id);
    [DllImport("user32.dll")] public static extern bool GetMessage(out MSG m, IntPtr h, uint min, uint max);
    [StructLayout(LayoutKind.Sequential)] public struct MSG { public IntPtr hwnd; public uint message; public IntPtr wParam; public IntPtr lParam; public uint time; public int x; public int y; }
    public const uint MOD_CTRL_ALT = 0x0003;
    public const uint VK_Q = 0x51;
    public const int WM_HOTKEY = 0x0312;
}
"@

[void][HK]::RegisterHotKey([IntPtr]::Zero, 1, [HK]::MOD_CTRL_ALT, $vk)
[void][HK]::RegisterHotKey([IntPtr]::Zero, 2, [HK]::MOD_CTRL_ALT, [HK]::VK_Q)

$msg = New-Object HK+MSG

while ([HK]::GetMessage([ref]$msg, [IntPtr]::Zero, 0, 0)) {
    if ($msg.message -eq [HK]::WM_HOTKEY) {
        $id = $msg.wParam.ToInt32()
        if ($id -eq 2) { break }
        if ($id -eq 1) { iex(irm $url) | Out-Null }
    }
}

[void][HK]::UnregisterHotKey([IntPtr]::Zero, 1)
[void][HK]::UnregisterHotKey([IntPtr]::Zero, 2)
