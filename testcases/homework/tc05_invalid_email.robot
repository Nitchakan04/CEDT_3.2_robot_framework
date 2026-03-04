*** Settings ***
Resource        ../hw_resources/keywords.robot
Suite Setup     Open Booking Page
Suite Teardown  Close Booking Page
Test Setup      Reload Page

*** Test Cases ***
TC05 Invalid Email Should Show Validation
    [Documentation]    Invalid email format should trigger validation

    Input By Label    First Name        nitchakan
    Input By Label    Last Name         kongkangam
    Input By Label    Phone             000
    Input By Label    Email Address     abc
    Input By Label    Number of adults  1

    Click Button By Text    Submit

    # ตรวจว่า Email field invalid
    Verify Email Field Invalid