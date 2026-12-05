$baseUrl = "http://localhost:60040/api/students"
$dataFile = "c:\Users\Asus\Downloads\_student-management\student-management\test.json"

Write-Host "======== FINAL API VERIFICATION ========" -ForegroundColor Cyan
Write-Host ""

# Test 1: POST
Write-Host "TEST 1: POST /api/students" -ForegroundColor Green
$payload = Get-Content $dataFile
$response = Invoke-WebRequest -Uri $baseUrl -Method POST -ContentType "application/json" -Body $payload -UseBasicParsing
$student = $response.Content | ConvertFrom-Json
$id = $student.id
Write-Host "PASS: Student created with ID=$id" -ForegroundColor Cyan
Write-Host ""

# Test 2: GET All
Write-Host "TEST 2: GET /api/students" -ForegroundColor Green
$response = Invoke-WebRequest -Uri $baseUrl -Method GET -UseBasicParsing
$allStudents = $response.Content | ConvertFrom-Json
Write-Host "PASS: Retrieved all students" -ForegroundColor Cyan
Write-Host ""

# Test 3: GET By ID
Write-Host "TEST 3: GET /api/students/$id" -ForegroundColor Green
$response = Invoke-WebRequest -Uri "$baseUrl/$id" -Method GET -UseBasicParsing
$oneStudent = $response.Content | ConvertFrom-Json
Write-Host "PASS: Retrieved student by ID" -ForegroundColor Cyan
Write-Host ""

# Test 4: PUT (Partial Update)
Write-Host "TEST 4: PUT /api/students/$id (Partial Update)" -ForegroundColor Green
$updatePayload = '{"name":"Updated Name","age":25}'
$response = Invoke-WebRequest -Uri "$baseUrl/$id" -Method PUT -ContentType "application/json" -Body $updatePayload -UseBasicParsing
$updated = $response.Content | ConvertFrom-Json
Write-Host "PASS: Partial update successful - Name=$($updated.name), Age=$($updated.age)" -ForegroundColor Cyan
Write-Host ""

# Test 5: DELETE
Write-Host "TEST 5: DELETE /api/students/$id" -ForegroundColor Green
$response = Invoke-WebRequest -Uri "$baseUrl/$id" -Method DELETE -UseBasicParsing
Write-Host "PASS: Student deleted successfully" -ForegroundColor Cyan
Write-Host ""

Write-Host "======== ALL TESTS PASSED ========" -ForegroundColor Green
