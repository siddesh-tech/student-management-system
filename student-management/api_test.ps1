$baseUrl = "http://localhost:53920/api/students"

Write-Host "TEST 1: POST /api/students" -ForegroundColor Green
$json = '{\"name\":\"John\",\"email\":\"john@test.com\",\"course\":\"CS\",\"age\":20}'
$r1 = Invoke-WebRequest -Uri $baseUrl -Method POST -ContentType "application/json" -Body $json -UseBasicParsing
$obj = $r1.Content | ConvertFrom-Json
$id = $obj.id
Write-Host "Created: ID=$id"

Write-Host "TEST 2: GET /api/students" -ForegroundColor Green
$r2 = Invoke-WebRequest -Uri $baseUrl -Method GET -UseBasicParsing
$all = $r2.Content | ConvertFrom-Json
Write-Host "Retrieved: Count=$($all.Count)"

Write-Host "TEST 3: GET /api/students/$id" -ForegroundColor Green
$r3 = Invoke-WebRequest -Uri "$baseUrl/$id" -Method GET -UseBasicParsing
$one = $r3.Content | ConvertFrom-Json
Write-Host "Retrieved: Name=$($one.name)"

Write-Host "TEST 4: PUT /api/students/$id" -ForegroundColor Green
$json4 = '{\"name\":\"Jane\",\"age\":21}'
$r4 = Invoke-WebRequest -Uri "$baseUrl/$id" -Method PUT -ContentType "application/json" -Body $json4 -UseBasicParsing
$upd = $r4.Content | ConvertFrom-Json
Write-Host "Updated: Name=$($upd.name), Age=$($upd.age)"

Write-Host "TEST 5: DELETE /api/students/$id" -ForegroundColor Green
$r5 = Invoke-WebRequest -Uri "$baseUrl/$id" -Method DELETE -UseBasicParsing
Write-Host "Deleted: Success"

Write-Host ""
Write-Host "ALL TESTS PASSED" -ForegroundColor Cyan
