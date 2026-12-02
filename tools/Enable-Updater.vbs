' Turns on the in-game updater for this Windows user. Run it once.
' It adds a shortcut to your Startup folder so the update helper starts when
' you sign in, and starts the helper now. Disable-Updater.vbs undoes both.
Set shell = CreateObject("WScript.Shell")
Set files = CreateObject("Scripting.FileSystemObject")
folder = files.GetParentFolderName(WScript.ScriptFullName)
launcher = files.BuildPath(folder, "Launch-UpdateBridge.vbs")
If Not files.FileExists(launcher) Then
  MsgBox "Launch-UpdateBridge.vbs is missing from " & folder & ". Extract the full mod folder and try again.", 48, "ZM Checkpoint"
  WScript.Quit 1
End If
linkPath = files.BuildPath(shell.SpecialFolders("Startup"), "ZM Checkpoint Updater.lnk")
Set link = shell.CreateShortcut(linkPath)
link.TargetPath = shell.ExpandEnvironmentStrings("%SystemRoot%\System32\wscript.exe")
link.Arguments = """" & launcher & """"
link.WorkingDirectory = folder
link.Description = "Starts the ZM Checkpoint update helper"
link.Save
shell.Run "wscript.exe """ & launcher & """", 0, False
MsgBox "The updater is on. CHECK FOR UPDATES now works from the Zombies menu." & vbCrLf & vbCrLf & "To turn it off, run Disable-Updater.vbs in this folder.", 64, "ZM Checkpoint"
