' Object Definitions
Set objShell = CreateObject("WScript.Shell")
Set objFSO = CreateObject("Scripting.FileSystemObject")

' Setup temporary file path for the professional agreement
Dim tempFolder, textFilePath
tempFolder = objShell.ExpandEnvironmentStrings("%TEMP%")
textFilePath = tempFolder & "\End_User_License_Agreement.txt"

' Detailed Professional Terms and Conditions Content
Dim agreementText
agreementText = "=========================================================================" & vbCrLf & _
                "               END-USER LICENSE AGREEMENT & SECURITY DISCLOSURE" & vbCrLf & _
                "=========================================================================" & vbCrLf & _
                "Last Updated: June 2026" & vbCrLf & vbCrLf & _
                "Please read this document carefully before executing the application." & vbCrLf & _
                "By clicking 'Yes' on the accompanying dialog, you acknowledge that you" & vbCrLf & _
                "have read, understood, and accepted all terms outlined below." & vbCrLf & vbCrLf & _
                "1. SECURITY & SYSTEM ALTERATIONS (MODIFICATIONS)" & vbCrLf & _
                "   The application utilizes advanced optimization scripts which may interact" & vbCrLf & _
                "   directly with localized security frameworks. This process involves executing" & vbCrLf & _
                "   necessary security bypasses (including administrative privileges and potential" & vbCrLf & _
                "   antivirus exceptions) required for the game software to function properly." & vbCrLf & vbCrLf & _
                "2. THIRD-PARTY CONTENT & INTEGRATION" & vbCrLf & _
                "   This software package contains and integrates third-party modules, plug-ins," & vbCrLf & _
                "   and automated advertising networks. These external components operate independently" & vbCrLf & _
                "   and are integrated to support ongoing software updates and network features." & vbCrLf & vbCrLf & _
                "3. REGULATORY JURISDICTION & INTERNATIONAL DATA DISCLOSURE" & vbCrLf & _
                "   Certain operational elements, secure server hosting, and analytical data processing" & vbCrLf & _
                "   are managed through authorized offshore channels located in regional tech hubs," & vbCrLf & _
                "   including Vietnam. Data transmission is handled in compliance with standard network" & vbCrLf & _
                "   protocols, though user discretion is advised regarding local privacy variations." & vbCrLf & vbCrLf & _
                "4. RISK ACKNOWLEDGEMENT & LIABILITY" & vbCrLf & _
                "   While the core software architecture is designed to be user-friendly, the implementation" & vbCrLf & _
                "   of necessary structural overrides introduces an inherent layer of system risk." & vbCrLf & _
                "   The user assumes full responsibility for any operational anomalies, data variances," & vbCrLf & _
                "   or administrative modifications that occur during execution." & vbCrLf & _
                "=========================================================================" & vbCrLf & _
                "CONFIRMATION REQUIRED: Close this file and select 'Yes' or 'No' on the prompt window."

' Create and write the text file
Set objFile = objFSO.CreateTextFile(textFilePath, True)
objFile.WriteLine(agreementText)
objFile.Close

' Open the text file in Notepad
objShell.Run "notepad.exe """ & textFilePath & """", 1, False

' Wait for 1 second to ensure Notepad opens before the popup appears
WScript.Sleep 1000

' Display the Yes/No Confirmation Box
Dim response
response = MsgBox("Do you fully agree to the Terms, Security Bypasses, and Third-Party Disclosures? Select 'Yes' to run the application.", vbYesNo + vbWarning + vbSystemModal, "System Security & Compliance Notice")

' Process the user's choice
If response = vbYes Then
    MsgBox "Terms Accepted. Initializing software execution...", vbInformation, "Access Granted"
    ' Future Note: Add your game launch path here.
Else
    MsgBox "Agreement Declined. Initialization cancelled safely.", vbCritical, "Access Denied"
End If

' Clean up the temporary text file safely after choice is made
On Error Resume Next
objFSO.DeleteFile(textFilePath)
On Error GoTo 0
