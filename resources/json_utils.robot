*** Settings ***
Documentation    Keywords for reading and comparing JSON files.
Library          OperatingSystem
Library          Collections
Library          String
Library          json    # built-in Python json via Evaluate

*** Keywords ***
Read JSON File
    [Arguments]    ${file_path}
    [Documentation]    Reads a JSON file and returns its content as a Python dict.
    ${raw}=         Get File    ${file_path}
    ${data}=        Evaluate    json.loads($raw)    json
    [Return]        ${data}

Compare JSON Files Fully
    [Arguments]    ${json1}    ${json2}
    [Documentation]    Asserts that two JSON dicts are exactly equal.
    Dictionaries Should Be Equal    ${json1}    ${json2}

Compare JSON Key Values
    [Arguments]    ${json1}    ${json2}    @{keys}
    [Documentation]    Asserts that specific keys match between two JSON dicts.
    FOR    ${key}    IN    @{keys}
        ${val1}=    Get From Dictionary    ${json1}    ${key}
        ${val2}=    Get From Dictionary    ${json2}    ${key}
        Should Be Equal    ${val1}    ${val2}
        ...    Values for key '${key}' differ: '${val1}' != '${val2}'
    END
