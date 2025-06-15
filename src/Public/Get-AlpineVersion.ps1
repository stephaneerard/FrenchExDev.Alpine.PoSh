function Get-AlpineVersion {
    [CmdletBinding()]
    param(
        [ValidateNotNullOrWhiteSpace()] [string] $Url = "https://dl-cdn.alpinelinux.org"
    )

    (Invoke-WebRequest "$Url/alpine/").Links 
    | Where-Object { $_.href -match "v(.*)/" } 
    | ForEach-Object { $Matches[1] -as [version] } 
    | Sort-Object

}