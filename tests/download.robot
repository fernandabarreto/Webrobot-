*** Settings ***

Documentation     Formas de fazer download no robot 


Test Setup       Abrir navegador 2 
Test Teardown     Take Screenshot 
Resource    ../resources/base.resource
Resource    ../resources/env.resource
Resource    ../resources/download.resource



*** Test Cases ***
CT001 - Acessar a página do sistema 
    
    Abrir navegador 2 
CT002 - Baixar arquivo e salvar com nome especifico 
    [Tags]    dup
    Baixar arquivo e salvar com nome especifico 