' ================================
' Professional Agreement Popup
' ================================

Option Explicit

' Object Definitions
Dim objShell, objFSO
Set objShell = CreateObject("WScript.Shell")
Set objFSO = CreateObject("Scripting.FileSystemObject")

' Setup temporary file path
Dim tempFolder, textFilePath
tempFolder = objShell.ExpandEnvironmentStrings("%TEMP%")
textFilePath = tempFolder & "\End_User_License_Agreement.txt"

' Agreement Content
Dim agreementText

agreementText = _
"=========================================================================" & vbCrLf & _
"        END-USER LICENSE AGREEMENT & SECURITY DISCLOSURE" & vbCrLf & _
"=========================================================================" & vbCrLf & _
"Last Updated: June 2026" & vbCrLf & vbCrLf & _
"Please read this document carefully before executing the application." & vbCrLf & _
"By clicking 'Yes', you acknowledge that you have read and accepted" & vbCrLf & _
"all terms outlined below." & vbCrLf & vbCrLf & _
"1. SECURITY & SYSTEM ALTERATIONS" & vbCrLf & _
"   The application may request administrative permissions and" & vbCrLf & _
"   modify certain local configuration settings." & vbCrLf & vbCrLf & _
"2. THIRD-PARTY CONTENT & INTEGRATION" & vbCrLf & _
"   This package may include external modules and update services." & vbCrLf & vbCrLf & _
"3. DATA & NETWORK OPERATIONS" & vbCrLf & _
"   Certain features may communicate with remote servers for" & vbCrLf & _
"   software functionality and analytics." & vbCrLf & vbCrLf & _
"4. LIABILITY NOTICE" & vbCrLf & _
"   The user accepts responsibility for any changes performed" & vbCrLf & _
"   during software execution." & vbCrLf & _
"=========================================================================" & vbCrLf & _
"Close this file and choose Yes or No on the popup window."

' Create text file
Dim objFile
Set objFile = objFSO.CreateTextFile(textFilePath, True)

objFile.WriteLine agreementText
objFile.Close

' Open in Notepad
objShell.Run "notepad.exe """ & textFilePath & """", 1, False

' Small delay
WScript.Sleep 1000

' Confirmation popup
Dim response

response = MsgBox( _
    "Do you agree to the Terms and Conditions?" & vbCrLf & vbCrLf & _
    "Select YES to continue.", _
    vbYesNo + vbQuestion + vbSystemModal, _
    "Security & Compliance Notice" _
)

' User choice
If response = vbYes Then

    MsgBox _
    "Terms Accepted." & vbCrLf & _
    "Initializing software execution...", _
    vbInformation, _
    "Access Granted"

    ' Add your application launch path here

Else

    MsgBox _
    "Agreement Declined." & vbCrLf & _
    "Initialization cancelled safely.", _
    vbCritical, _
    "Access Denied"

End If

' Cleanup
On Error Resume Next

If objFSO.FileExists(textFilePath) Then
    objFSO.DeleteFile textFilePath, True
End If

On Error GoTo 0

' Release Objects
Set objFile = Nothing
Set objFSO = Nothing
Set objShell = Nothing
