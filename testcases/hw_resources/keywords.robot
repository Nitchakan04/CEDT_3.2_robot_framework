*** Settings ***
Library    SeleniumLibrary
Resource   variables.robot


*** Keywords ***
# Browser / Navigation
Open Booking Page
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window
    Wait Until Page Contains    Booking    ${TIMEOUT}

Close Booking Page
    Close Browser

Reload Page
    Go To    ${URL}
    Wait Until Page Contains    Booking    ${TIMEOUT}


# Click helpers
Click Button By Text
    [Arguments]    ${text}
    Wait Until Keyword Succeeds    10s    500ms    Click Element    xpath=//button[normalize-space(.)="${text}"] | //a[normalize-space(.)="${text}"]


# Form input 
Input By Label
    [Arguments]    ${label}    ${value}

    ${input_locator}=    Set Variable    xpath=//*[normalize-space(.)="${label}"]/following::input[1]
    ${is_input}=         Run Keyword And Return Status    Wait Until Element Is Visible    ${input_locator}    2s

    IF    ${is_input}
        Clear Element Text    ${input_locator}
        Input Text            ${input_locator}    ${value}
        RETURN
    END

    ${select_locator}=    Set Variable    xpath=//*[normalize-space(.)="${label}"]/following::select[1]
    ${is_select}=         Run Keyword And Return Status    Wait Until Element Is Visible    ${select_locator}    2s

    IF    ${is_select}

        ${ok_by_value}=    Run Keyword And Return Status    Select From List By Value    ${select_locator}    ${value}
        IF    not ${ok_by_value}
            Select From List By Label    ${select_locator}    ${value}
        END
        RETURN
    END

    Select Combobox By Label And Value    ${label}    ${value}

Select Combobox By Label And Value
    [Arguments]    ${label}    ${value}
    ${combo}=    Set Variable
    ...    xpath=//*[normalize-space(.)="${label}"]/following::*[@role="combobox" or @aria-haspopup="listbox"][1]
    Wait Until Element Is Visible    ${combo}    10s
    Click Element    ${combo}

    # เลือก option จาก listbox 
    ${opt}=    Set Variable
    ...    xpath=//*[(@role="option" or @role="listitem" or self::li or self::div)][normalize-space(.)="${value}"][1]
    Wait Until Element Is Visible    ${opt}    10s
    Click Element    ${opt}


# Radio / Checkbox 
Click Radio By Group Label
    [Arguments]    ${group_label}    ${choice}
    Click Element    xpath=//*[contains(normalize-space(.),"${group_label}")]/following::*[normalize-space(.)="${choice}"][1]

Click Checkbox By Label
    [Arguments]    ${label}
    # รองรับทั้ง label คลิกได้ และ input checkbox
    ${box1}=    Set Variable    xpath=//label[normalize-space(.)="${label}"]
    ${ok1}=     Run Keyword And Return Status    Click Element    ${box1}
    IF    ${ok1}
        RETURN
    END
    Click Element    xpath=//*[normalize-space(.)="${label}"]/preceding::input[@type="checkbox"][1]


# Assertions
Verify Submit Success
    Wait Until Page Contains    Thanks for submitting!    15s

Verify Not Submitted Yet
    Page Should Not Contain    Thanks for submitting!

Verify Validation Shown
    Wait Until Keyword Succeeds    10s    500ms    Invalid Field Should Exist

Invalid Field Should Exist
    ${cnt}=    Execute Javascript    return document.querySelectorAll('[aria-invalid="true"]').length;
    Should Be True    ${cnt} > 0

Verify Email Field Invalid
    ${is_invalid}=    Execute Javascript
    ...    const el = document.querySelector('input[aria-label*="Email" i], input[name*="email" i]');
    ...    return el ? el.getAttribute('aria-invalid') : null;
    Should Be Equal    ${is_invalid}    true

Verify Required Messages Present
    # TC01
    Verify Validation Shown