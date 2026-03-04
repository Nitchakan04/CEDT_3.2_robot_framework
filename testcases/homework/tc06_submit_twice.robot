*** Settings ***
Resource        ../hw_resources/keywords.robot
Suite Setup     Open Booking Page
Suite Teardown  Close Booking Page

*** Test Cases ***
TC06 Submit Twice Still Show Success
    [Documentation]  After successful submit, submit again should still show thanks (or stay success state)

    Input By Label    First Name        Nitchakan
    Input By Label    Last Name         Kongkangam
    Input By Label    Phone             0812345678
    Input By Label    Email Address     test@email.com
    Input By Label    Number of adults  2

    Click Button By Text    Submit
    Verify Submit Success

    # กดซ้ำ
    Click Button By Text    Submit
    Wait Until Page Contains    Thanks for submitting!    10s