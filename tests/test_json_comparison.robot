*** Settings ***
Documentation     Test 3 – JSON Comparison
...               Reads two JSON files and validates their content.
Resource          ../resources/variables.robot
Resource          ../resources/json_utils.robot

*** Test Cases ***
Full JSON Comparison
    [Documentation]    Reads json1.json and json2.json and asserts they are fully equal.
    [Tags]    json    comparison    full

    ${json1}=    Read JSON File    ${JSON1_FILE}
    ${json2}=    Read JSON File    ${JSON2_FILE}
    Compare JSON Files Fully    ${json1}    ${json2}

Partial JSON Comparison - Specific Keys
    [Documentation]    Validates that specific keys match between json1.json and json2.json.
    ...                Keys checked: project, version, author
    [Tags]    json    comparison    partial

    ${json1}=    Read JSON File    ${JSON1_FILE}
    ${json2}=    Read JSON File    ${JSON2_FILE}
    Compare JSON Key Values    ${json1}    ${json2}    project    version    author
