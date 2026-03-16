#!/bin/bash
export SHOW_DEBUG=1    ## Comment this line to remove @DEBUG statements

###############################################################################
## ISCTE-IUL: Trabalho prático de Sistemas Operativos 2022/2023
##
## Aluno: Nº: 98450 Nome: Bruno Pontes
## Nome do Módulo: stats.sh
## Descrição/Explicação do Módulo: 
## Descrição realizada ao longo do script em comentário...
##
###############################################################################

## Verifico se o numero de argumentos é 1 ou 2 e se o primeiro é popular
if [[ $# == 1 && $1 != popular ]] || [[ ( $# == 2 && $1 == popular ) ]]; then
    ./success 4.1.1
else    
    ./error 4.1.1
    exit 1
fi





