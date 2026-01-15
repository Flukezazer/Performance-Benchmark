*** Settings ***
Library    RequestsLibrary
Library    Collections

*** Variables ***
${PYTHON_URL}    http://localhost:8001
${CPP_URL}       http://localhost:8002
${N_VALUE}       5000

*** Test Cases ***
Verify Python and Cpp Results Are Identical
    [Documentation]    ตรวจสอบว่าทั้งสองภาษาให้ค่าจำนวนเฉพาะ (count) เท่ากันหรือไม่
    
    # 1. เรียก API ของ Python
    ${python_resp}=    GET    ${PYTHON_URL}/calculate-prime/${N_VALUE}
    Status Should Be    200    ${python_resp}
    ${python_data}=    Set Variable    ${python_resp.json()}
    
    # 2. เรียก API ของ C++
    ${cpp_resp}=       GET    ${CPP_URL}/calculate-prime/${N_VALUE}
    Status Should Be    200    ${cpp_resp}
    ${cpp_data}=       Set Variable    ${cpp_resp.json()}
    
    # 3. เปรียบเทียบผลลัพธ์ (Count ต้องเท่ากัน)
    Log To Console    \nPython Count: ${python_data['count']}
    Log To Console    C++ Count: ${cpp_data['count']}
    
    Should Be Equal As Integers    ${python_data['count']}    ${cpp_data['count']}
    
    # 4. แสดงเวลาที่ใช้เปรียบเทียบกัน
    Log To Console    Python Time: ${python_data['execution_time_sec']}s
    Log To Console    C++ Time: ${cpp_data['execution_time_sec']}s