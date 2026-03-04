*** Settings ***
Resource        ../hw_resources/keywords.robot
Suite Setup     Open Booking Page
Suite Teardown  Close Booking Page
Test Setup      Reload Page

*** Test Cases ***
TC04 Missing One Field Should Show Validation
    [Documentation]    Leave Email blank → must show validation

    Input By Label    First Name        nitchakan
    Input By Label    Last Name         kongkangam
    Input By Label    Phone             000
    Input By Label    Number of adults  1

    Click Button By Text    Submit

    # Wix จะ mark field invalid
    Verify Validation Shown