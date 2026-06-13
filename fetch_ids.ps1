$terms = @('dead crop', 'rich soil', 'plant roots', 'healthy leaf', 'pink hydrangea', 'green grass', 'cracked earth', 'plant disease')
foreach ($t in $terms) {
    $url = 'https://unsplash.com/s/photos/' + ($t -replace ' ','-')
    $html = (Invoke-WebRequest -Uri $url -UseBasicParsing).Content
    if ($html -match 'images\.unsplash\.com/photo-([a-zA-Z0-9\-]+)\?') {
        Write-Output "$t : $($matches[1])"
    } else {
        Write-Output "$t : NOT FOUND"
    }
}
