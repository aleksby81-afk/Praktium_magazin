$page = Get-Content -Raw (Join-Path $PSScriptRoot '..\index.html')

if ($page -match 'id="fName"|id="fPhone"|id="fCity"|id="fNote"') {
  throw 'Personal-data input controls must not be present before launch.'
}

if ($page -notmatch 'id="prelaunch-notice"') {
  throw 'Pre-launch checkout notice is missing.'
}

if ($page -match 'fetch\s*\(|XMLHttpRequest|\.submit\s*\(') {
  throw 'The storefront must not transmit order data before launch.'
}
