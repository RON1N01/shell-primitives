<#

.SYNOPSIS

Grants one user delegated access to multiple Exchange Online mailboxes.

.DESCRIPTION

This script assigns Full Access, Send As, and Send on Behalf permissions

to a specified delegate across multiple shared or user mailboxes.

Run Connect-ExchangeOnline before executing this script.

.NOTES

File: Grant-DelegateMailboxPermissions.ps1

Requires: ExchangeOnlineManagement PowerShell module

#>

$Delegate = "person@company.com"

$Mailboxes = @(
    "mailbox1@company.com",
    "mailbox2@company.com",
    "mailbox3@company.com"
    # Add the remaining mailbox addresses
)

foreach ($Mailbox in $Mailboxes) {
    Write-Host "Configuring permissions for $Mailbox..."

    Add-MailboxPermission `
        -Identity $Mailbox `
        -User $Delegate `
        -AccessRights FullAccess `
        -InheritanceType All `
        -AutoMapping $false `
        -Confirm:$false

    Add-RecipientPermission `
        -Identity $Mailbox `
        -Trustee $Delegate `
        -AccessRights SendAs `
        -Confirm:$false

    Set-Mailbox `
        -Identity $Mailbox `
        -GrantSendOnBehalfTo @{Add=$Delegate}
}

Write-Host "Finished configuring mailbox permissions."
