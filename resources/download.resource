*** Settings ***

Documentation     Elementos e ações das páginas 
Resource    base.resource
Resource    env.resource
#Library    Browser            WITH NAME    BR    #Exemplos= BR.Click    xpath=//a[text()='Download Text File']
#Library    SeleniumLibrary    WITH NAME    SL   # SL.Get Text    locator
Library    OperatingSystem




*** Keywords ***
Acessar menu de cadastro 
    Abrir navegador 2 

Baixar arquivo e salvar com nome especifico

    New Context    acceptDownloads=True
    
    Click    xpath=//a[text()='Download Text File']
    ${download}=   wait_for_finished     Click    xpath=//a[text()='Download Text File']
    Download    ${DOWNLOAD_DIR}

    # Obtem o caminho default do arquivo baixado
    ${original_path}=    Get File Size   ${download}
    Log To Console    Arquivo baixado em: ${original_path}

    # Mover/renomear arquivo para o caminho com nome especificado
    Copy File    ${original_path}    ${SAVE_PATH}






























    #Click    css=#generateTxt:nth-of-type(1)
   # Click    xpath=//a[text()='Download Text File']
    #${file_object}=    Download    ${DOWNLOAD_DIR} 
   # ${actual_size}=    Get File Size    ${file_object.saveAs}
