' Turns the in-game updater off: removes the Startup shortcut (and the older
' scheduled task, if this PC has one) and stops the update helper.
Set shell = CreateObject("WScript.Shell")
Set files = CreateObject("Scripting.FileSystemObject")
linkPath = files.BuildPath(shell.SpecialFolders("Startup"), "ZM Checkpoint Updater.lnk")
If files.FileExists(linkPath) Then files.DeleteFile linkPath, True
shell.Run "schtasks /delete /tn ""ZM Checkpoint Update Bridge"" /f", 0, True
On Error Resume Next
Set processes = GetObject("winmgmts:").ExecQuery("Select * from Win32_Process Where Name = 'powershell.exe'")
For Each process In processes
  If InStr(1, process.CommandLine & "", "Watch-ZMCheckpointUpdates.ps1", 1) > 0 Then process.Terminate
Next
On Error GoTo 0
MsgBox "The updater is off. The mod still works; update it by downloading the new zip.", 64, "ZM Checkpoint"
