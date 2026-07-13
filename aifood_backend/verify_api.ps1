$base = 'http://127.0.0.1:8000'
$ts = [int](Get-Date -UFormat %s)
$email = "testuser-$ts@example.com"
$registerBody = @{ name='Test User'; email=$email; password='Password123!'; usia=25; jenis_kelamin='L'; berat_badan=70.5; tinggi_badan=175; tingkat_aktivitas='sedentary' }

function Send-Json($method, $url, $body, $token) {
    $headers = @{ 'Content-Type' = 'application/json' }
    if ($token) { $headers['Authorization'] = "Bearer $token" }
    try {
        $response = Invoke-RestMethod -Uri $url -Method $method -Headers $headers -Body ($body | ConvertTo-Json -Compress) -ErrorAction Stop
        return @{ status = 200; body = $response }
    } catch [System.Net.WebException] {
        $res = $_.Exception.Response
        if ($res -ne $null) {
            $reader = New-Object System.IO.StreamReader($res.GetResponseStream())
            $bodyText = $reader.ReadToEnd()
            $reader.Close()
            return @{ status = $res.StatusCode.value__; body = $bodyText }
        }
        throw
    }
}

Write-Output 'STEP 2: REGISTER'
$regResponse = Send-Json 'POST' "$base/api/auth/register" $registerBody $null
Write-Output "REQUEST: POST $base/api/auth/register"
Write-Output "BODY: $(ConvertTo-Json $registerBody -Compress)"
Write-Output "STATUS: $($regResponse.status)"
Write-Output "RESPONSE BODY: $($regResponse.body | ConvertTo-Json -Compress)"
if ($regResponse.status -lt 200 -or $regResponse.status -ge 300) { exit 1 }

$token = $null
if ($regResponse.body.data -and $regResponse.body.data.token) { $token = $regResponse.body.data.token }
elseif ($regResponse.body.token) { $token = $regResponse.body.token }
if (-not $token) { Write-Error 'No token found in register response'; exit 1 }

Write-Output 'STEP 3: LOGIN'
$loginBody = @{ email=$email; password='Password123!' }
$loginResponse = Send-Json 'POST' "$base/api/auth/login" $loginBody $null
Write-Output "REQUEST: POST $base/api/auth/login"
Write-Output "BODY: $(ConvertTo-Json $loginBody -Compress)"
Write-Output "STATUS: $($loginResponse.status)"
Write-Output "RESPONSE BODY: $($loginResponse.body | ConvertTo-Json -Compress)"
if ($loginResponse.status -lt 200 -or $loginResponse.status -ge 300) { exit 1 }

$loginToken = $null
if ($loginResponse.body.data -and $loginResponse.body.data.token) { $loginToken = $loginResponse.body.data.token }
elseif ($loginResponse.body.token) { $loginToken = $loginResponse.body.token }
if (-not $loginToken) { Write-Error 'No token found in login response'; exit 1 }

Write-Output 'STEP 4: PROFILE'
$profileResponse = Send-Json 'GET' "$base/api/user/profile" $null $loginToken
Write-Output "REQUEST: GET $base/api/user/profile"
Write-Output "HEADER: Authorization: Bearer $loginToken"
Write-Output "STATUS: $($profileResponse.status)"
Write-Output "RESPONSE BODY: $($profileResponse.body | ConvertTo-Json -Compress)"
if ($profileResponse.status -lt 200 -or $profileResponse.status -ge 300) { exit 1 }

Write-Output 'STEP 5: FOOD'
$foodResponse = Send-Json 'GET' "$base/api/food" $null $loginToken
Write-Output "REQUEST: GET $base/api/food"
Write-Output "STATUS: $($foodResponse.status)"
Write-Output "RESPONSE BODY: $($foodResponse.body | ConvertTo-Json -Compress)"
if ($foodResponse.status -lt 200 -or $foodResponse.status -ge 300) { exit 1 }
$foodArray = $null
if ($foodResponse.body.data -and ($foodResponse.body.data -is [System.Collections.IEnumerable])) { $foodArray = $foodResponse.body.data }
elseif ($foodResponse.body -is [System.Collections.IEnumerable]) { $foodArray = $foodResponse.body }
if (-not $foodArray -or $foodArray.Count -eq 0) { Write-Output 'food_data kosong, butuh seeder'; exit 1 }
$firstFoodId = $foodArray[0].id
if (-not $firstFoodId) { Write-Error 'No first food id found'; exit 1 }

Write-Output 'STEP 6: AKG'
$akgResponse = Send-Json 'GET' "$base/api/akg?jenis_kelamin=L&usia=25" $null $loginToken
Write-Output "REQUEST: GET $base/api/akg?jenis_kelamin=L&usia=25"
Write-Output "STATUS: $($akgResponse.status)"
Write-Output "RESPONSE BODY: $($akgResponse.body | ConvertTo-Json -Compress)"
if ($akgResponse.status -ne 200) {
    Write-Output 'AKG failed, checking database rows for matching user profile...'
    $dbCheck = php artisan tinker --execute "dump(DB::select('select id,usia_min,usia_max,jenis_kelamin,akg_kalori,akg_protein,akg_lemak,akg_karbohidrat from akg_standards where jenis_kelamin = ? and usia_min <= ? and usia_max >= ?', ['L', 25, 25]));"
    Write-Output "DB ROWS: $dbCheck"
    exit 1
}
$akgData = $akgResponse.body.data
if (-not $akgData) { Write-Output 'AKG response body missing data'; exit 1 }
$nullFields = @()
foreach ($f in @('akg_kalori','akg_protein','akg_lemak','akg_karbohidrat')) { if ($akgData.$f -eq $null) { $nullFields += $f } }
if ($nullFields.Count -gt 0) {
    Write-Output "AKG response has null fields: $($nullFields -join ', ')"
    $dbCheck = php artisan tinker --execute "dump(DB::select('select id,usia_min,usia_max,jenis_kelamin,akg_kalori,akg_protein,akg_lemak,akg_karbohidrat from akg_standards where jenis_kelamin = ? and usia_min <= ? and usia_max >= ?', ['L', 25, 25]));"
    Write-Output "DB ROWS: $dbCheck"
    exit 1
}

Write-Output 'STEP 7: HISTORY CREATE'
$historyBody = @{ food_id=$firstFoodId; porsi_gram=100; confidence_score=0.95 }
$historyResponse = Send-Json 'POST' "$base/api/history" $historyBody $loginToken
Write-Output "REQUEST: POST $base/api/history"
Write-Output "BODY: $(ConvertTo-Json $historyBody -Compress)"
Write-Output "STATUS: $($historyResponse.status)"
Write-Output "RESPONSE BODY: $($historyResponse.body | ConvertTo-Json -Compress)"
if ($historyResponse.status -lt 200 -or $historyResponse.status -ge 300) { exit 1 }
$historyId = $historyResponse.body.data.id
if (-not $historyId) { Write-Error 'No history id found'; exit 1 }

Write-Output 'STEP 8: HISTORY LIST'
$historyListResponse = Send-Json 'GET' "$base/api/history" $null $loginToken
Write-Output "REQUEST: GET $base/api/history"
Write-Output "STATUS: $($historyListResponse.status)"
Write-Output "RESPONSE BODY: $($historyListResponse.body | ConvertTo-Json -Compress)"
if ($historyListResponse.status -lt 200 -or $historyListResponse.status -ge 300) { exit 1 }

Write-Output 'STEP 9: STATISTICS'
$statsResponse = Send-Json 'GET' "$base/api/statistics" $null $loginToken
Write-Output "REQUEST: GET $base/api/statistics"
Write-Output "STATUS: $($statsResponse.status)"
Write-Output "RESPONSE BODY: $($statsResponse.body | ConvertTo-Json -Compress)"
if ($statsResponse.status -lt 200 -or $statsResponse.status -ge 300) { exit 1 }

Write-Output 'STEP 10: DELETE HISTORY'
$deleteResponse = Send-Json 'DELETE' "$base/api/history/$historyId" $null $loginToken
Write-Output "REQUEST: DELETE $base/api/history/$historyId"
Write-Output "STATUS: $($deleteResponse.status)"
Write-Output "RESPONSE BODY: $($deleteResponse.body | ConvertTo-Json -Compress)"
if ($deleteResponse.status -lt 200 -or $deleteResponse.status -ge 300) { exit 1 }

Write-Output 'STEP 10B: HISTORY LIST AFTER DELETE'
$historyAfterResponse = Send-Json 'GET' "$base/api/history" $null $loginToken
Write-Output "REQUEST: GET $base/api/history"
Write-Output "STATUS: $($historyAfterResponse.status)"
Write-Output "RESPONSE BODY: $($historyAfterResponse.body | ConvertTo-Json -Compress)"
if ($historyAfterResponse.status -lt 200 -or $historyAfterResponse.status -ge 300) { exit 1 }

exit 0