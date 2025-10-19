*** Settings ***

Documentation    Variaveis globais e configuração de ambiente     
#Library    Browser            WITH NAME    BR    #Exemplos= BR.Click    xpath=//a[text()='Download Text File']
#Library    SeleniumLibrary    WITH NAME    SL   # SL.Get Text    locator
Library    Browser    
*** Variables ***
@{FILES}        C:/Users/Gledson/photo.jpg        C:/Users/Gledson/premium_photo.jpg        C:/Users/Gledson/uma.jpg


${DOWNLOAD_DIR}       chrome://downloads/
${SAVE_PATH}       C:/Users/Gledson/DownloadRobot

