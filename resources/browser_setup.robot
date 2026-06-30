*** Settings ***
Documentation    Browser setup and teardown keywords.
Library          SeleniumLibrary
Library          OperatingSystem
Resource         variables.robot

*** Keywords ***
Open Browser With Config
    [Documentation]    Opens Chrome with download directory configured.
    Create Directory    ${DOWNLOAD_DIR}
    ${abs_download_dir}=    Normalize Path    ${DOWNLOAD_DIR}
    ${prefs}=    Create Dictionary
    ...    download.default_directory=${abs_download_dir}
    ...    download.prompt_for_download=${False}
    ...    download.directory_upgrade=${True}
    ...    safebrowsing.enabled=${True}
    ${options}=    Evaluate
    ...    selenium.webdriver.ChromeOptions()    selenium.webdriver
    Call Method    ${options}    add_experimental_option    prefs    ${prefs}
    Create WebDriver    Chrome    options=${options}
    Set Selenium Timeout    ${TIMEOUT}
    Maximize Browser Window

Close Browser Session
    Close Browser
