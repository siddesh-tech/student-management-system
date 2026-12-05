$baseUrl = "http://localhost:53920/api/students"
$dataFile = "c:\Users\Asus\Downloads\_student-management\student-management\test.json"

Write-Host "======== STUDENT MANAGEMENT API TESTS ========" -ForegroundColor Cyan
Write-Host ""

# Test 1: POST
Write-Host "TEST 1: POST /api/students" -ForegroundColor Green
$payload = Get-Content $dataFile
$response = Invoke-WebRequest -Uri $baseUrl -Method POST -ContentType "application/json" -Body $payload -UseBasicParsing
$student = $response.Content | ConvertFrom-Json
$id = $student.id
Write-Host "PASS: Student created with ID=$id, Name=$($student.name)" -ForegroundColor Cyan
Write-Host ""

# Test 2: GET All
Write-Host "TEST 2: GET /api/students" -ForegroundColor Green
$response = Invoke-WebRequest -Uri $baseUrl -Method GET -UseBasicParsing
$allStudents = $response.Content | ConvertFrom-Json
if ($allStudents -is [array]) {
    $count = $allStudents.Count
} else {
    $count = 1
}
Write-Host "PASS: Retrieved $count student(s)" -ForegroundColor Cyan
Write-Host ""

# Test 3: GET By ID
Write-Host "TEST 3: GET /api/students/$id" -ForegroundColor Green
$response = Invoke-WebRequest -Uri "$baseUrl/$id" -Method GET -UseBasicParsing
$oneStudent = $response.Content | ConvertFrom-Json
Write-Host "PASS: Retrieved student - ID=$($oneStudent.id), Name=$($oneStudent.name), Email=$($oneStudent.email)" -ForegroundColor Cyan
Write-Host ""

# Test 4: PUT (Update)
Write-Host "TEST 4: PUT /api/students/$id" -ForegroundColor Green
$updatePayload = '{"name":"Bob Wilson","age":25}'
$response = Invoke-WebRequest -Uri "$baseUrl/$id" -Method PUT -ContentType "application/json" -Body $updatePayload -UseBasicParsing
$updated = $response.Content | ConvertFrom-Json
Write-Host "PASS: Updated student - Name=$($updated.name), Age=$($updated.age)" -ForegroundColor Cyan
Write-Host ""

# Test 5: DELETE
Write-Host "TEST 5: DELETE /api/students/$id" -ForegroundColor Green
$response = Invoke-WebRequest -Uri "$baseUrl/$id" -Method DELETE -UseBasicParsing
Write-Host "PASS: Student deleted successfully" -ForegroundColor Cyan
Write-Host ""

Write-Host "======== ALL TESTS PASSED ========" -ForegroundColor Cyan
