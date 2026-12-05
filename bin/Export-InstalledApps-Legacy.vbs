' Export-InstalledApps-Legacy.vbs: writes a list of every installed program to a CSV file on the desktop.
'
' For Windows XP to 11, without PowerShell: reads the Uninstall keys of the registry through WMI (StdRegProv),
' machine-wide in the 64-bit and 32-bit views and for the current user, the same list as Add or Remove
' Programs, plus a first row with Windows' edition, version, service pack and architecture. System components and updates that the list hides are left out; pass /all to include them.
' Output: Installed-Apps-<computer>-<yyyy-mm-dd>.csv on the desktop, separator ';', UTF-8 with BOM (Excel
' reads it as Unicode, Cyrillic included). It only reads; nothing is changed.
'
' Run it with Export-InstalledApps-Legacy.cmd, or: cscript //nologo Export-InstalledApps-Legacy.vbs [/all]
' Part of the gesu Scoop bucket: https://github.com/Gesugao-san/scoop-bucket (docs/export-apps.md).
' On Windows 10 and later, bin\Export-InstalledApps.ps1 also lists Store apps and Scoop, Chocolatey and
' winget packages.
Option Explicit

Const HKEY_CURRENT_USER = &H80000001
Const HKEY_LOCAL_MACHINE = &H80000002
Const UNINSTALL = "SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall"

Dim includeHidden, shell, fso, network, osArch, rows, outPath, stream, count, i
includeHidden = False
For i = 0 To WScript.Arguments.Count - 1
  If LCase(WScript.Arguments(i)) = "/all" Then includeHidden = True
Next

Set shell = CreateObject("WScript.Shell")
Set fso = CreateObject("Scripting.FileSystemObject")
Set network = CreateObject("WScript.Network")

' PROCESSOR_ARCHITEW6432 is set when a 32-bit process runs on 64-bit Windows.
osArch = "32-bit"
If UCase(shell.ExpandEnvironmentStrings("%PROCESSOR_ARCHITECTURE%")) <> "X86" Then osArch = "64-bit"
If shell.ExpandEnvironmentStrings("%PROCESSOR_ARCHITEW6432%") <> "%PROCESSOR_ARCHITEW6432%" Then osArch = "64-bit"

rows = "Source;Name;Version;Publisher;InstallDate;Scope;Arch;InstallLocation;UninstallString;Id;Hidden" & vbCrLf
count = 0

' The first row describes Windows itself, so a list can be matched with its machine later.
Dim osLine
rows = rows & ReadOs() & vbCrLf

If osArch = "64-bit" Then
  ReadUninstall HKEY_LOCAL_MACHINE, 64, "Machine", "64-bit"
  ReadUninstall HKEY_LOCAL_MACHINE, 32, "Machine", "32-bit"
Else
  ReadUninstall HKEY_LOCAL_MACHINE, 32, "Machine", "32-bit"
End If
ReadUninstall HKEY_CURRENT_USER, 0, "User", ""

outPath = shell.SpecialFolders("Desktop") & "\Installed-Apps-" & network.ComputerName & "-" & IsoDate(Now) & ".csv"
' UTF-8 with BOM through ADODB.Stream (there since Windows 2000): Excel then splits by ';' and keeps
' Cyrillic. A UTF-16 file would make Excel expect tabs.
Set stream = CreateObject("ADODB.Stream")
stream.Type = 2
stream.Charset = "utf-8"
stream.Open
stream.WriteText rows
stream.SaveToFile outPath, 2
stream.Close

WScript.Echo osLine
WScript.Echo count & " programs (" & osArch & " Windows, " & network.ComputerName & ")."
WScript.Echo "Saved to " & outPath

''
' Reads one Uninstall key in one registry view (64, 32 or 0 for the default) and adds its programs to rows.
Sub ReadUninstall(hive, view, scope, arch)
  Dim context, locator, services, registry, names, name, key, displayName, hidden, parent, release, sysComp
  Set context = CreateObject("WbemScripting.SWbemNamedValueSet")
  If view <> 0 Then
    context.Add "__ProviderArchitecture", view
    context.Add "__RequiredArchitecture", True
  End If
  Set locator = CreateObject("WbemScripting.SWbemLocator")
  On Error Resume Next
  Set services = locator.ConnectServer(".", "root\default", "", "", , , , context)
  If Err.Number <> 0 Then
    ' Old WMI without architecture selection (32-bit XP): the default view is the only one.
    Err.Clear
    Set services = locator.ConnectServer(".", "root\default")
  End If
  On Error GoTo 0
  Set registry = services.Get("StdRegProv")

  If CallMethod(registry, "EnumKey", Array(hive, UNINSTALL), context, "sNames", names) <> 0 Then Exit Sub
  If Not IsArray(names) Then Exit Sub
  For Each name In names
    key = UNINSTALL & "\" & name
    displayName = ReadString(registry, context, hive, key, "DisplayName")
    If displayName <> "" Then
      sysComp = ReadDword(registry, context, hive, key, "SystemComponent")
      parent = ReadString(registry, context, hive, key, "ParentKeyName")
      release = ReadString(registry, context, hive, key, "ReleaseType")
      hidden = (sysComp = 1) Or (parent <> "") Or (release <> "")
      If includeHidden Or Not hidden Then
        rows = rows & Join(Array("Registry", Csv(displayName), _
          Csv(ReadString(registry, context, hive, key, "DisplayVersion")), _
          Csv(ReadString(registry, context, hive, key, "Publisher")), _
          Csv(ReadString(registry, context, hive, key, "InstallDate")), scope, arch, _
          Csv(ReadString(registry, context, hive, key, "InstallLocation")), _
          Csv(ReadString(registry, context, hive, key, "UninstallString")), Csv(name), CStr(hidden)), ";") & vbCrLf
        count = count + 1
      End If
    End If
  Next
End Sub

''
' Calls a StdRegProv method with the architecture context and returns its result; outName is the output value.
Function CallMethod(registry, method, args, context, outName, ByRef outValue)
  Dim inParams, outParams
  Set inParams = registry.Methods_(method).InParameters.SpawnInstance_()
  inParams.hDefKey = args(0)
  inParams.sSubKeyName = args(1)
  If UBound(args) >= 2 Then inParams.sValueName = args(2)
  On Error Resume Next
  Set outParams = registry.ExecMethod_(method, inParams, , context)
  If Err.Number <> 0 Then
    Err.Clear
    CallMethod = -1
    Exit Function
  End If
  On Error GoTo 0
  CallMethod = outParams.ReturnValue
  If CallMethod = 0 Then outValue = outParams.Properties_(outName).Value
End Function

Function ReadString(registry, context, hive, key, value)
  Dim result
  ReadString = ""
  If CallMethod(registry, "GetStringValue", Array(hive, key, value), context, "sValue", result) = 0 Then
    If Not IsNull(result) Then ReadString = CStr(result)
  ElseIf CallMethod(registry, "GetExpandedStringValue", Array(hive, key, value), context, "sValue", result) = 0 Then
    If Not IsNull(result) Then ReadString = CStr(result)
  End If
End Function

Function ReadDword(registry, context, hive, key, value)
  Dim result
  ReadDword = 0
  If CallMethod(registry, "GetDWORDValue", Array(hive, key, value), context, "uValue", result) = 0 Then
    If Not IsNull(result) Then ReadDword = CLng(result)
  End If
End Function

''
' Reads Windows' edition, version, service pack, architecture and install date through WMI (Win32_OperatingSystem,
' there since Windows 2000; OSArchitecture only since Vista) and returns them as a CSV row; osLine gets a summary.
Function ReadOs()
  Dim wmi, os, caption, version, sp, arch, installed, lang
  arch = osArch
  On Error Resume Next
  Set wmi = GetObject("winmgmts:{impersonationLevel=impersonate}!\\.\root\cimv2")
  For Each os In wmi.ExecQuery("SELECT * FROM Win32_OperatingSystem")
    caption = Trim(os.Caption)
    version = os.Version
    sp = os.CSDVersion
    lang = os.OSLanguage
    installed = Left(os.InstallDate, 8)
    ' XP and Server 2003 have no OSArchitecture: the error leaves arch as found from the environment.
    If os.OSArchitecture <> "" Then arch = os.OSArchitecture
  Next
  Err.Clear
  On Error GoTo 0
  If IsNull(sp) Then sp = ""
  ReadOs = Join(Array("OS", Csv(caption), Csv(version), "Microsoft Corporation", installed, "Machine", Csv(arch), _
    Csv(shell.ExpandEnvironmentStrings("%SystemRoot%")), "", Csv(Trim(sp & " language " & lang)), "False"), ";")
  osLine = caption & " " & version
  If sp <> "" Then osLine = osLine & " " & sp
  osLine = osLine & ", " & arch
End Function

' Quotes a CSV field when it holds the separator, a quote or a line break.
Function Csv(text)
  Csv = CStr(text)
  If InStr(Csv, ";") > 0 Or InStr(Csv, """") > 0 Or InStr(Csv, vbLf) > 0 Or InStr(Csv, vbCr) > 0 Then
    Csv = """" & Replace(Csv, """", """""") & """"
  End If
End Function

Function IsoDate(d)
  IsoDate = Year(d) & "-" & Right("0" & Month(d), 2) & "-" & Right("0" & Day(d), 2)
End Function
