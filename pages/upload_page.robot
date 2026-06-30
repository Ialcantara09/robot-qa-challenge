*** Settings ***
Documentation    Page Object for the File Upload page.
Library          SeleniumLibrary

*** Variables ***
${UPLOAD_INPUT}         id=file-upload
${UPLOAD_BUTTON}        id=file-submit
${UPLOAD_TITLE}         css=h3
${UPLOADED_FILES}       id=uploaded-files

*** Keywords ***
Open Upload Page
    [Arguments]    ${url}
    Go To    ${url}
    Wait Until Element Is Visible    ${UPLOAD_INPUT}    timeout=15s

Upload File
    [Arguments]    ${file_path}
    Choose File    ${UPLOAD_INPUT}    ${file_path}
    Click Button   ${UPLOAD_BUTTON}

Validate Upload Success
    [Arguments]    ${expected_filename}
    Wait Until Element Is Visible    ${UPLOAD_TITLE}    timeout=15s
    Element Text Should Be           ${UPLOAD_TITLE}    File Uploaded!
    Element Should Contain           ${UPLOADED_FILES}  ${expected_filename}
