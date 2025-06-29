function New-AlpineMotd {
    [CmdletBinding()]
    param(

    )

    @"
set -ux
echo "Environment is:-"
env
source /etc/os-release

cat <<EOT> /etc/motd
$($(write-ascii "Alpine Linux") -Join [System.Environment]::NewLine)

Alpine `${VERSION_ID}
EOT

exit 0
"@
}
