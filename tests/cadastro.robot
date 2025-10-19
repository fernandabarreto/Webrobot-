*** Settings ***

Documentation     Elementos que temos na telas 

Test Setup        Abrir navegador 
Test Teardown     Take Screenshot 
Resource    ../resources/base.resource
Resource    ../resources/Signup.resource
Resource    ../resources/env.resource

*** Test Cases ***
CT001 - Acessar a página do sistema 
    Abrir navegador 

CT002 - Cadastrar usuario com varios elementos 
#Marcar uma opção checbox, pegar texto com barra de rolagem multiplps, Calendarios 
    Acessar menu de cadastro 
CT003 -- Anexar arqivos 
#Anexar arquivos 
    Anexar um arquivos 

CT004 - Anexar varios arqivos 
#Anexar varios arquivos 
   
    Anexar varios arquivos ao mesmo tempo     

CT005 - Anexar varias imagens uma por vez 
   #Lista 

    FOR     ${file}    IN     @{FILES}
        Anexar varias imagens uma por vez      ${file}
        
    END

  
CT006 - Anexar varias imagens ao mesmo tempo
    
    Anexar varias imagens ao mesmo tempo      @{FILES}
CT007 - Todos         
     
    Acessar menu de cadastro
    Anexar varias imagens ao mesmo tempo      @{FILES}
    Tabela com paginação
CT008 - Tabela com paginação
   
    Tabela com paginação

CT008 - Selecionar dentro da bara de rolagem suspensa 
   
    Selecionar dentro da bara de rolagem suspensa 
CT009 - Capturar e Aceitar Alert 
    Capturar e Aceitar Alert

CT010 - Capturar e Cancelar Alert     
    
    Capturar e Cancelar Alert    

CT011 -Capturar e Aceitar mutiplos Alert forma diferente 
     
    Capturar e Aceitar mutiplos Alert forma diferente 

CT012 - Capturar e Verificar no Prompt
        Capturar e Verificar no Prompt
