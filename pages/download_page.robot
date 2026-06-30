*** Settings ***
Documentation    Page Object for the File Download page.
Library          SeleniumLibrary
Library          OperatingSystem

*** Variables ***
${DOWNLOAD_LINK}    xpath=//div[@class="example"]/a[1]

*** Keywords ***
Open Download Page
    [Arguments]    ${url}
    Go To    ${url}
    Wait Until Page Contains Element    ${DOWNLOAD_LINK}    timeout=15s

Get First File Name
    ${filename}=    Get Text    ${DOWNLOAD_LINK}
    RETURN    ${filename}

Click First File
    Click Element    ${DOWNLOAD_LINK}

Validate File Downloaded
    [Arguments]    ${download_dir}    ${filename}
    ${file_path}=    Set Variable    ${download_dir}/${filename}
    Sleep    3s    # wait for download to complete
    File Should Exist       ${file_path}
    ${size}=    Get File Size    ${file_path}
    Should Be True    ${size} > 0    File is empty: ${file_path}
