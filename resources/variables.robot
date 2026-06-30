*** Settings ***
Documentation    Global variables for the QA Automation Challenge project.

*** Variables ***
# URLs
${BASE_URL}             https://the-internet.herokuapp.com
${UPLOAD_URL}           ${BASE_URL}/upload
${DOWNLOAD_URL}         ${BASE_URL}/download

# Browser config
${BROWSER}              chrome
${TIMEOUT}              20s
${DOWNLOAD_DIR}         ${EXECDIR}/output/downloads

# Test data paths
${CSV_FILE}             ${EXECDIR}/data/csv/test_data.csv
${JSON1_FILE}           ${EXECDIR}/data/json/json1.json
${JSON2_FILE}           ${EXECDIR}/data/json/json2.json
