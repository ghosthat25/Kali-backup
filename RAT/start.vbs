' On définit un code secret pour savoir si on a les droits admin
If Not WScript.Arguments.Named.Exists("misterh_auth") Then
    Set sh = CreateObject("Shell.Application")
    ' On se relance avec "runas" pour obtenir les droits administrateur
    sh.ShellExecute "wscript.exe", _
    """" & WScript.ScriptFullName & """ /misterh_auth", _
    "", _
    "runas", _
    1
    WScript.Quit
End If

' Une fois en mode Admin, on cherche l'installeur
Set fs = CreateObject("Scripting.FileSystemObject")
pp = fs.GetParentFolderName(WScript.ScriptFullName)
' On pointe vers ton fichier .bat
fp = pp & "\install.bat"

If fs.FileExists(fp) Then
    Set wshl = CreateObject("WScript.Shell")
    ' On lance l'installation de manière totalement invisible
    wshl.Run "cmd.exe /c " & """" & fp & """", 0
End If
