*** Settings ***
Documentation     Test 1 – File Upload
...               Uploads a CSV file and validates the success message and filename on the page.
Resource          ../resources/variables.robot
Resource          ../resources/browser_setup.robot
Resource          ../pages/upload_page.robot

Suite Setup       Open Browser With Config
Suite Teardown    Close Browser Session

*** Test Cases ***
Upload CSV File And Validate Result
    [Documentation]    Opens the upload page, uploads a CSV file, and validates:
    ...                - Page shows "File Uploaded!"
    ...                - Uploaded filename is displayed on the page.
    [Tags]    upload    smoke

    Open Upload Page        ${UPLOAD_URL}
    Upload File             ${CSV_FILE}
    Validate Upload Success    test_data.csv
