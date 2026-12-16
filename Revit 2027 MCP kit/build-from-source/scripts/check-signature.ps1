param([Parameter(Mandatory = $true)][string]$Path)
# Checks that a downloaded installer is signed by Microsoft before it is run.
$ErrorActionPreference = 'Stop'
$item = Get-Item -LiteralPath $Path
$sig = Get-AuthenticodeSignature -LiteralPath $Path
"Installer: $($item.Name), $($item.Length) bytes ($([math]::Round($item.Length / 1MB, 1)) MB)"
"Signature: $($sig.Status), signer: $($sig.SignerCertificate.Subject)"
if ($sig.Status -ne 'Valid') { exit 1 }
if ($sig.SignerCertificate.Subject -notmatch 'O=Microsoft Corporation') { exit 1 }
exit 0
