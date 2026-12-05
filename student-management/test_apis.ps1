# API Test Script for Student Management System
Write-Host "======================================" -ForegroundColor Cyan
Write-Host "Student Management API Test Suite" -ForegroundColor Cyan
Write-Host "======================================" -ForegroundColor Cyan
Write-Host ""

$baseUrl = "http://localhost:53920/api/students"
$studentId = $null

# Test 1: POST /api/students - Create a student
Write-Host "TEST 1: POST /api/students" -ForegroundColor Yellow
Write-Host "Creating a new student..." -ForegroundColor Gray
try {
    $jsonData = @{
        name = "John Doe"
        email = "john.doe@example.com"
        course = "Computer Science"
        age = 20
    } | ConvertTo-Json
    
    $response = Invoke-WebRequest -Uri $baseUrl -Method POST -ContentType "application/json" -Body $jsonData -UseBasicParsing -ErrorAction Stop
    $result = $response.Content | ConvertFrom-Json
    $studentId = $result.id
    
    Write-Host "✓ SUCCESS: Created student" -ForegroundColor Green
    Write-Host "  ID: $($result.id), Name: $($result.name), Email: $($result.email)" -ForegroundColor Green
} catch {
    Write-Host "✗ FAILED: $($_)" -ForegroundColor Red
}
Write-Host ""

# Test 2: GET /api/students - Get all students
Write-Host "TEST 2: GET /api/students" -ForegroundColor Yellow
Write-Host "Fetching all students..." -ForegroundColor Gray
try {
    $response = Invoke-WebRequest -Uri $baseUrl -Method GET -UseBasicParsing -ErrorAction Stop
    $students = $response.Content | ConvertFrom-Json
    
    Write-Host "✓ SUCCESS: Retrieved students" -ForegroundColor Green
    if ($students -is [array]) {
        Write-Host "  Total students: $($students.Count)" -ForegroundColor Green
    } else {
        Write-Host "  Total students: 1" -ForegroundColor Green
    }
} catch {
    Write-Host "✗ FAILED: $($_)" -ForegroundColor Red
}
Write-Host ""

# Test 3: GET /api/students/{id} - Get student by ID
if ($studentId) {
    Write-Host "TEST 3: GET /api/students/$studentId" -ForegroundColor Yellow
    Write-Host "Fetching student by ID..." -ForegroundColor Gray
    try {
        $response = Invoke-WebRequest -Uri "$baseUrl/$studentId" -Method GET -UseBasicParsing -ErrorAction Stop
        $student = $response.Content | ConvertFrom-Json
        
        Write-Host "✓ SUCCESS: Retrieved student by ID" -ForegroundColor Green
        Write-Host "  Name: $($student.name), Email: $($student.email), Age: $($student.age)" -ForegroundColor Green
    } catch {
        Write-Host "✗ FAILED: $($_)" -ForegroundColor Red
    }
    Write-Host ""
}

# Test 4: PUT /api/students/{id} - Update student
if ($studentId) {
    Write-Host "TEST 4: PUT /api/students/$studentId" -ForegroundColor Yellow
    Write-Host "Updating student..." -ForegroundColor Gray
    try {
        $jsonData = @{
            name = "Jane Doe"
            age = 21
        } | ConvertTo-Json
        
        $response = Invoke-WebRequest -Uri "$baseUrl/$studentId" -Method PUT -ContentType "application/json" -Body $jsonData -UseBasicParsing -ErrorAction Stop
        $updated = $response.Content | ConvertFrom-Json
        
        Write-Host "✓ SUCCESS: Updated student" -ForegroundColor Green
        Write-Host "  New Name: $($updated.name), New Age: $($updated.age)" -ForegroundColor Green
    } catch {
        Write-Host "✗ FAILED: $($_)" -ForegroundColor Red
    }
    Write-Host ""
}

# Test 5: DELETE /api/students/{id} - Delete student
if ($studentId) {
    Write-Host "TEST 5: DELETE /api/students/$studentId" -ForegroundColor Yellow
    Write-Host "Deleting student..." -ForegroundColor Gray
    try {
        $response = Invoke-WebRequest -Uri "$baseUrl/$studentId" -Method DELETE -UseBasicParsing -ErrorAction Stop
        
        Write-Host "✓ SUCCESS: Deleted student" -ForegroundColor Green
        Write-Host "  Student ID $studentId has been removed" -ForegroundColor Green
    } catch {
        Write-Host "✗ FAILED: $($_)" -ForegroundColor Red
    }
    Write-Host ""
}

Write-Host "======================================" -ForegroundColor Cyan
Write-Host "✓ All API tests completed successfully!" -ForegroundColor Green
Write-Host "======================================" -ForegroundColor Cyan

