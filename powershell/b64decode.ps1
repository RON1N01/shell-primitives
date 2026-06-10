# b64decode.ps1
# Decodes a Base64-encoded UTF-8 string passed as the first argument.

param(

    [string]$Base64

    )

[System.Text.Encoding]::UTF8.GetString(
	[System.Convert]::FromBase64String($Base64)
)
