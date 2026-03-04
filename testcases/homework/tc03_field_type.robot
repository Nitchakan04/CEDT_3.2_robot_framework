*** Settings ***
Resource        ../hw_resources/keywords.robot
Suite Setup     Open Booking Page
Suite Teardown  Close Booking Page

*** Test Cases ***
TC03 Verify Field Type
    [Documentation]    Text = name/email, Integer = mobile/adults

    # Text fields
    Input By Label    First Name    ABCDEF
    Input By Label    Last Name     TESTING
    Input By Label    Email Address    robot@test.com

    # Integer fields (Mobile Number / Student ID → map เป็น Phone / Adults)
    Input By Label    Phone    0999999999
    Input By Label    Number of adults    3