*** Settings ***
Resource        ../hw_resources/keywords.robot
Suite Setup     Open Booking Page
Suite Teardown  Close Booking Page

*** Test Cases ***
TC01 Required Fields Validation
    [Documentation]  All fields are required. If blank, show validation message
    Click Button By Text    Submit
    Verify Required Messages Present