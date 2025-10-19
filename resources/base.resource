base.resources
*** Settings ***

Documentation     Elementos e ações das páginas 

Library    Browser



*** Keywords ***

Abrir navegador 
    New Browser      browser=chromium          headless=false
    New Page         https://testautomationpractice.blogspot.com/
    Get Text         css=h1.title    equal     Automation Testing Practice


Abrir navegador 2 
    [Tags]    dup
    New Browser      browser=chromium          headless=false
    New Page         https://testautomationpractice.blogspot.com/p/download-files_25.html
    Get Text         css=h3.post-title.entry-title    equal     Download Files
