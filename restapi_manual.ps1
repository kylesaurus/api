# Prompt the user to enter the API URL
$uri = Read-Host "Enter the API URI (e.g., https://typicode.com)"

# Basic validation to ensure the input isn't empty
if ([string]::IsNullOrWhiteSpace($uri)) {
    Write-Warning "No URI entered. Exiting script."
    exit
}

try {
    Write-Host "Pulling data from $uri..." -ForegroundColor Cyan
    
    # Pull and parse the JSON response
    $response = Invoke-RestMethod -Uri $uri -Method Get
    
    # Display the raw parsed objects (works dynamically with any API structure)
    $response | Format-List
}
catch {
    Write-Error "Failed to pull data from '$uri'. Error: $_"
}
