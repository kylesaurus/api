# Full API endpoint including the 'jsonplaceholder.' subdomain and '/users' path
$uri = "https://jsonplaceholder.typicode.com/users"

# Pull and parse the JSON response
$users = Invoke-RestMethod -Uri $uri -Method Get

# Display specific fields in a clean table
$users | Select-Object id, name, username, email | Format-Table -AutoSize

# Example: Access nested properties from the first user
Write-Output "First user's city: $($users[0].address.city)"
