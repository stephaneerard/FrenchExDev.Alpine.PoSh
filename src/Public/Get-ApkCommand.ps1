enum ApkAction {
    Update
    Upgrade
    Add
    Remove
}

function Get-ApkCommand {
    [CmdletBinding()]
    param(
        [ApkAction[]] $Action,
        [string[]] $Package,
        [switch] $NoCache,
        [string] $Repository,
        [switch] $Upgrade,
        [switch] $Available
    )

    $availableArg = if ($Available) { "--available" }
    $upgradeArg = if ($Upgrade) { "--upgrade" }
    $repositoryArg = if (![string]::IsNullOrEmpty($Repository)) { "--repository $Repository" }
    $noCacheArg = if ($NoCache) { "--no-cache" }

    foreach ($currentAction in $Action) {
        switch ([ApkAction] $currentAction) {
            ([ApkAction]::Upgrade) {
                $command = @("apk", "upgrade")
                if ($Available) {
                    $command += @($availableArg)
                }
                if ($NoCache) {
                    $command += @($noCacheArg)
                }
                if (![string]::IsNullOrEmpty($Repository)) {
                    $command += @($repositoryArg)
                }
                $command -join " "
            }
            ([ApkAction]::Update) {
                $command = @("apk", "update")
                if ($NoCache) {
                    $command += @($noCacheArg)
                }
                if (![string]::IsNullOrEmpty($Repository)) {
                    $command += @($repositoryArg)
                }
                $command -join " "
            }
            ([ApkAction]::Add) {
                $command = @("apk", "add")
                if ($NoCache) {
                    $command += @($noCacheArg)
                }
                if ($Upgrade) {
                    $command += @($upgradeArg)
                }
                if (![string]::IsNullOrEmpty($Repository)) {
                    $command += @($repositoryArg)
                }
                $command += $($package -join " ")
                $command -join " "
            }
            ([ApkAction]::Remove) {
                $command = @("apk", "remove")
                $command += $($package -join " ")
                $command -join " "
            }
            default {
                throw "Get-ApkCommand > Action '$currentAction' is not yet implemented."
            }
        }
    }
}