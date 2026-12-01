$page = Get-Content -Raw (Join-Path $PSScriptRoot '..\index.html')

$requiredIds = @(
  'legal-details',
  'legal-offer',
  'legal-payment',
  'legal-delivery',
  'legal-return',
  'legal-warranty',
  'legal-privacy'
)

foreach ($id in $requiredIds) {
  if ($page -notmatch "id=`"$id`"") {
    throw "Missing prelaunch legal section: $id"
  }
}

if ($page -notmatch 'albel\.1@mail\.ru') {
  throw 'The authorised customer email is missing.'
}


if ($page -match 'href=`"tel:|wa\.me|t\.me/|max\.ru/') {
  throw 'A prohibited phone or messenger channel is present.'
}
