*** Settings ***

Documentation     Elementos e ações das páginas 
Resource    base.resource
Resource    env.resource
Library    Browser  
#Library    Browser            WITH NAME    BR    #Exemplos= BR.Click    xpath=//a[text()='Download Text File']
#Library    SeleniumLibrary    WITH NAME    SL   # SL.Get Text    locator



*** Keywords ***
Acessar menu de cadastro 

    Fill Text    xpath=//input[@id='name']              Fernanda
    Fill Text    xpath=//input[@id='email']             teste@gmail.com
    Fill Text    xpath=//textarea[@id='textarea']       6198653421
   #Modelo de pegar checbox ou rodiobutton
    Click        css=input[name="gender"][value="male"]
    Click        xpath=//input[@id='wednesday']
    #Forma de marcar algo dentro de uma combo, sendo um ou varios 
    Select Options By     xpath=//select[@id='country']            value     canada
    Select Options By     css=select#colors                        value     red    
    Select Options By     xpath=//select[@id='animals']             value     lion
    #Forma de pegar uma data com calendario 
    #Fill Text             xpath=//input[@id='datepicker']                    22/09/2025
    Click                 xpath=//input[@id='datepicker']
    Click                 css=a.ui-state-default[data-date="24"]
    #Click                 xpath=//input[@id='start-date']/following-sibling::button
    #Click             xpath=//a[@data-date='29']   
    Click                 xpath=//button[@class='submit-btn']  
                     
    #Sleep    

Anexar um arquivos 
   #Forma de passar imagens e arquivos 
    ${CAMINHO_ARQUIVO}    Set Variable       C:/Users/Gledson/photo.jpg
    Upload File By Selector    css=input#singleFileInput[type="file"]    ${CAMINHO_ARQUIVO}
    Sleep    02
    Click        xpath=//button[@type='submit' and text()='Upload Single File']
Anexar varios arquivos ao mesmo tempo  
 #Forma de passar varias imagens ou arquivos 
    ${ARQUIVO1}      Set Variable          C:/Users/Gledson/premium_photo.jpg
    ${ARQUIVO2}      Set Variable          C:/Users/Gledson/uma.jpg
    ${ARQUIVO3}      Set Variable          C:/Users/Gledson/photo.jpg
    Upload File By Selector       xpath=//input[@type='file' and @id='multipleFilesInput']    ${ARQUIVO3}    ${ARQUIVO2}     ${ARQUIVO3}
    Sleep                     02
    Click                     xpath=//button[@type='submit' and text()='Upload Multiple Files']
    Sleep    05

Anexar varias imagens uma por vez  
    [Arguments]    ${file_path}
    
    Upload File By Selector   xpath=//input[@type='file' and @id='multipleFilesInput']    ${file_path}
    Sleep                     2s
    Click                     xpath=//button[@type='submit' and text()='Upload Multiple Files']
Anexar varias imagens ao mesmo tempo 

        [Arguments]    @{file_paths}
    Upload File By Selector    xpath=//input[@type='file' and @id='multipleFilesInput']    @{file_paths}
    Sleep    2s
    Click    xpath=//button[@type='submit' and text()='Upload Multiple Files']
    Sleep    05
Tabela com paginação

    Click    xpath=//a[text()='3' and @href='#']
    Click    xpath=//td[text()='Portable Charger']/following-sibling::td//input[@type='checkbox']
    Sleep    05

Selecionar dentro da bara de rolagem suspensa 
    Click    xpath=//input[@id='comboBox'] 
    #Click     text=Item 3    - Outra forma de pegar o item suspeno 
    Click    xpath=//div[@class='option' and text()='Item 3']
    
         Sleep    05

Capturar e Aceitar Alert
  
          ${promise} =         Promise To    Wait For Alert    action=accept
          Click               text=Simple Alert
          ${text} =            Wait For      ${promise}
          Should Be Equal      ${text}         I am an alert box!

          Sleep    10

Capturar e Aceitar mutiplos Alert 1
     ${promise} =    Promise To     Wait For Alerts   ["accept", "dismiss"]    [None, None]
          ...    [None, None]
          Click    text=Confirmation Alert
          ${texts} =    Wait For    ${promise}
        Should Be Equal      ${texts}          Press a button!


Capturar e Cancelar Alert 
    #ERRO AO EXECUTAR 
    ${promise}=    Promise To    Wait For Alert    action=dismiss
    Click    text=Confirmation Alert
    ${texts}=    Wait For    ${promise}
    Should Be Equal    ${texts}    Press a button!


Capturar e Aceitar mutiplos Alert forma diferente 

    ${promise} =    Promise To     Wait For Alerts  action=accept 
        
          Click    text=Confirmation Alert
          ${texts} =    Wait For    ${promise}

Capturar e Verificar no Prompt
    
    ${promise} =       Promise To    Wait For Alert    action=accept    text=Please enter your name:
    Click    text=Prompt Alert
    ${texts}=    Wait For    ${promise}






