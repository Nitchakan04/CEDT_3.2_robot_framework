*** Settings ***
Resource        ../hw_resources/keywords.robot
Suite Setup     Open Booking Page
Suite Teardown  Close Booking Page

*** Test Cases ***
TC02 Submit Success
    [Documentation]    After click submit button show “Thanks for submitting!”

    Input By Label    First Name    Nitchakan
    Input By Label    Last Name     Kongkangam
    Input By Label    Email Address    test@email.com
    Input By Label    Phone    0812345678
    Input By Label    Number of adults    2

    Click Button By Text    Submit
    Verify Submit Success