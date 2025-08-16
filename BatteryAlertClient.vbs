Set objShell = CreateObject("WScript.Shell")
Set objWMI = GetObject("winmgmts:\\.\root\cimv2")

' Notify that the app is running
MsgBox "Battery Monitor is now running.", 64, "Battery Monitor" '64 = Info icon

Do
    Set colItems = objWMI.ExecQuery("Select * from Win32_Battery")
    For Each objItem in colItems
        If objItem.EstimatedChargeRemaining = 100 Then
            ' Play Windows error sound manually
            objShell.Run "powershell -c (New-Object Media.SoundPlayer 'C:\Windows\Media\Windows Hardware Fail.wav').PlaySync()", 0, True
            ' Show info icon message box
            MsgBox "Your battery is full. Please unplug the charger.", 64, "Battery Monitor"
        End If
    Next
    WScript.Sleep 60000 ' Wait 1 minute before checking again
Loop
 