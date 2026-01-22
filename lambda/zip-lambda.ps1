# zip-lambda.ps1
# This script zips index.js into lambda.zip for Terraform deployment

$sourceFile = "index.js"
$destinationZip = "lambda.zip"

# Remove old zip if it exists
if (Test-Path $destinationZip) {
    Remove-Item $destinationZip
}

# Create new zip
Compress-Archive -Path $sourceFile -DestinationPath $destinationZip

Write-Host "Lambda zip updated: $destinationZip"
# This scrip can be run with the command: .\zip-lambda.ps1
