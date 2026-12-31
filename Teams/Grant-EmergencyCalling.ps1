# Grant emergency calling for a list of users, set their emergency call policy and validate

# Start a log file
Start-Transcript -Path "C:\scriptsOutput\grantemergencycalling.log"

# Import Microsoft Teams module to accept Teams cmdlets
Import-Module MicrosoftTeams

# Prompt the user for input
Write-Output "Waiting for authentication. See browser popup window..." | Out-Host

# Authenticate to Teams
Connect-MicrosoftTeams

# Measure the time taken to run the script
$runtime = Measure-Command {

    # Import the list of email addresses
    $addresses = Get-Content "C:\scripts\addresses.txt"

    # Iterate through the list of email addresses
    foreach ($address in $addresses) {

        # Activate the emergency call policy and set the policy name
        Grant-CsTeamsEmergencyCallingPolicy -Identity $address -PolicyName "<YOUR-POLICY>" | Out-Host

        # Validate the emergency call policy setting
        Get-CsOnlineUser -Identity $address | Select-Object TeamsEmergencyCallingPolicy, SipProxyAddress | Out-Host

    }

    Stop-Transcript
}
# Format the total time with labels
$timeformat = "{0:00} Day(s) {1:00} Hour(s) {2:00} Minute(s) {3:00} Second(s) {4:000} Millisecond(s)" -f $runtime.Days, $runtime.Hours, $runtime.Minutes, $runtime.Seconds, $runtime.Milliseconds

# Display the formatted time
Write-Output "Total run time: $timeformat" | Out-Host

# Remove all variables that are not read-only or constant
(Get-Variable).where({ $_.Options -ne "ReadOnly" -and $_.Options -ne "Constant" }) | Remove-Variable -ErrorAction SilentlyContinue
