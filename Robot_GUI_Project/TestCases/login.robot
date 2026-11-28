*** Settings ***
Library     SeleniumLibrary

*** Variables ***
${url}      https://www.amazon.in/
${browser}      Edge

*** Test Cases ***
Verify Login Functionality
    Open Browser        ${url}      ${browser}
    Maximize Browser Window
    Sleep       10s
    Input Text      id=twotabsearchtextbox       iphone 18 pro
    #Press Keys     id=nav-search-submit-button       ENTER
    Click Element      id=nav-search-submit-button  