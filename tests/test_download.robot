*** Settings ***
Documentation     Test 2 – File Download
...               Downloads a file and validates it exists locally and is not empty.
Resource          ../resources/variables.robot
Resource          ../resources/browser_setup.robot
Resource          ../pages/download_page.robot

Suite Setup       Open Browser With Config
Suite Teardown    Close Browser Session

*** Test Cases ***
Download File And Validate Locally
    [Documentation]    Opens the download page, clicks the first available file, and validates:
    ...                - The file is downloaded to the configured folder.
    ...                - The file exists on disk.
    ...                - The file is not empty.
    [Tags]    download    smoke

    Open Download Page    ${DOWNLOAD_URL}
    ${filename}=          Get First File Name
    Click First File
    Validate File Downloaded    ${DOWNLOAD_DIR}    ${filename}
