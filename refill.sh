#!/bin/bash
export SHOW_DEBUG=1    ## Comment this line to remove @DEBUG statements

###############################################################################
## ISCTE-IUL: Trabalho prático de Sistemas Operativos 2022/2023
##
## Aluno: Nº: 98450   Nome: Bruno Pontes
## Nome do Módulo: refill.sh
## Descrição/Explicação do Módulo: 
## Descrição realizada ao longo do script em comentário...
##
###############################################################################

## Verico se os ficheiro produtos.txt e reposicao.txt existem e valido caso ambos existam
if [ -e produtos.txt ] && [ -e reposicao.txt ]; then
    ./success 3.1.1
else
    ./error 3.1.1
    exit 1
fi

## Caso existam numeros representantes de produtos a serem repostos ($3) no ficheiro reposicao.txt o script valida
ReposicaoValida=$(awk -F: '{ if ($3 ~ / ^[0-9]+$) print $Produto}' reposicao.txt );
if [ $? -eq 0 ]; then
    ./success 3.1.2 "$ReposicaoValida"
else
    ./error 3.1.2
    exit 1
fi

## Crio variavel para aceder a data
Data=$( date +%F );

## Crio o ficheiro produtos-em-falta.txt e caso a diferenca entre o stock maximo e o stock atual seja superior a 0, registo isso no ficheiro
## com o nome e a quantidade
touch produtos-em-falta.txt
echo "**** Produtos em falta em $Data ****" > produtos-em-falta.txt
awk -F: '{ if ($5 - $4 > 0) print $1":" "($5 - $4)" unidades }' produtos.txt >> produtos-em-falta.txt;
if [ $? -eq 0 ]; then
    ./success 3.2.1 
else
    ./error 3.2.1
    exit 1
fi