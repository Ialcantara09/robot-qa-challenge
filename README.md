# QA Automation Challenge – Robot Framework

Automated tests for the three challenges using Robot Framework, SeleniumLibrary, and JSON/CSV manipulation.

## Project Structure

```
robot-qa-challenge/
├── data/
│   ├── csv/
│   │   └── test_data.csv         # CSV used in the upload test
│   └── json/
│       ├── json1.json            # JSON files used in the comparison test
│       └── json2.json
├── pages/                        # Page Objects
│   ├── upload_page.robot
│   └── download_page.robot
├── resources/                    # Shared resources
│   ├── variables.robot           # Global variables
│   ├── browser_setup.robot       # Browser open/close keywords
│   └── json_utils.robot          # JSON read/compare keywords
├── tests/                        # Test suites
│   ├── test_upload.robot         # Test 1 – File Upload
│   ├── test_download.robot       # Test 2 – File Download
│   └── test_json_comparison.robot # Test 3 – JSON Comparison
├── output/                       # Generated after execution (log.html, report.html)
├── requirements.txt
└── README.md
```

## Requirements

- Python 3.9+
- Google Chrome installed
- ChromeDriver matching your Chrome version (or use `webdriver-manager`)

## Installation

```bash
pip install -r requirements.txt
```

## Running All Tests

```bash
robot --outputdir output tests/
```

This generates `output/log.html`, `output/report.html`, and `output/output.xml`.

## Running Individual Tests

```bash
# Test 1 – Upload
robot --outputdir output tests/test_upload.robot

# Test 2 – Download
robot --outputdir output tests/test_download.robot

# Test 3 – JSON Comparison
robot --outputdir output tests/test_json_comparison.robot
```

## Notes

- Downloaded files go to `output/downloads/` (configured automatically via ChromeOptions).
- The JSON comparison test covers both **full** and **partial** (specific keys) comparison.
- Tags available: `upload`, `download`, `json`, `smoke`, `comparison`, `full`, `partial`.
