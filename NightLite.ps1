<#
.SYNOPSIS
    Turns the display off while the PC keeps running.
.DESCRIPTION
    Sends the standard Windows "monitor off" message. Moving the mouse or pressing a key
    turns the display back on. No settings are changed and nothing stays running.
#>

Add-Type -Namespace NightLite -Name Display -MemberDefinition @'
[DllImport("user32.dll")]
public static extern bool PostMessage(System.IntPtr hWnd, uint Msg, System.IntPtr wParam, System.IntPtr lParam);
'@

$HWND_BROADCAST  = [IntPtr]0xFFFF
$WM_SYSCOMMAND   = 0x0112
$SC_MONITORPOWER = [IntPtr]0xF170
$MONITOR_OFF     = [IntPtr]2

# Give the mouse a moment to settle after the click, so it doesn't wake the display again.
Start-Sleep -Milliseconds 1500

[NightLite.Display]::PostMessage($HWND_BROADCAST, $WM_SYSCOMMAND, $SC_MONITORPOWER, $MONITOR_OFF) | Out-Null
