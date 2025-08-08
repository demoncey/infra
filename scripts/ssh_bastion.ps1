param (
    [Parameter(Mandatory=$true)]
    [string]$KeyPath
)

# Dane dostępowe – dostosuj do swojego przypadku
$User = "ec2-user"
$HostName = "ec2-34-246-134-72.eu-west-1.compute.amazonaws.com"

# Buduj komendę SSH
$sshCommand = "ssh -i `"$KeyPath`" $User@$HostName"

# Wypisz komendę
Write-Host "Executing: $sshCommand"

# Uruchomienie komendy SSH
Invoke-Expression $sshCommand