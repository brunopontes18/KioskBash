#!/bin/bash
export SHOW_DEBUG=1    ## Comment this line to remove @DEBUG statements

###############################################################################
## ISCTE-IUL: Trabalho prático de Sistemas Operativos 2022/2023
##
## Aluno: Nº: 98450 Nome: Bruno Pontes
## Nome do Módulo: menu.sh
## Descrição/Explicação do Módulo: 
## Descrição realizada ao longo do script em comentário...
##
###############################################################################

while :; do
echo "MENU:"; 
echo "1: Regista/Atualiza saldo utilizador";
echo "2: Compra produto";
echo "3: Reposição de stock";
echo "4: Estatísticas";
echo "0: Sair";
echo;
read -p "Opção: " Opcao

if [[ $Opcao == 0 ]]; then
    ./success 5.2.1 $Opcao
    exit 0


elif [[ $Opcao =~ ^[0-9]+$ ]] && (( $Opcao <= 4 )); then
    ./success 5.2.1 $Opcao
    if [[ $Opcao == 1 ]]; then
        echo "MENU:"; 
        echo "1: Regista/Atualiza saldo utilizador";
        echo "2: Compra produto";
        echo "3: Reposição de stock";
        echo "4: Estatísticas";
        echo "0: Sair";
        echo;
        echo "Opção: 1" 
        echo;
        echo "Regista utilizador / Atualiza saldo utilizador:"
        read -p "Indique o nome do utilizador: " Nome
        read -p "Indique a senha do utilizador: " Senha
        read -p "Para registar o utilizador, insira o NIF do utilizador: " NrContr
        read -p "Indique o saldo a adicionar ao utilizador: " SaldoAdic
        ./regista_utilizador.sh "$Nome" "$Senha" "$SaldoAdic" "$NrContr"
        ./success 5.2.2.1

    elif [[ $Opcao == 2 ]]; then
        echo "Compra produto"
        ./compra.sh
        ./success 5.2.2.2 $Opcao

    elif [[ $Opcao == 3 ]]; then
        echo "Reposição de stock"
        ./refill.sh
        ./success 5.2.2.3 $Opcao

    elif [[ $Opcao == 4 ]]; then
        echo "MENU:"; 
        echo "1: Regista/Atualiza saldo utilizador";
        echo "2: Compra produto";
        echo "3: Reposição de stock";
        echo "4: Estatísticas";
        echo "0: Sair";
        echo;
        echo "Opção: 4" 
        echo;
        echo "Estatísticas:"
        echo "1: Listar utilizadores que já fizeram compras" 
        echo "2: Listar os produtos mais vendidos" 
        echo "3: Histograma de vendas" 
        echo "0: Voltar ao menu principal" 
        read -p "Sub-opção" SubOpcao
                
        if (( ! $Opcao <= 3 )); then
            ./error 5.2.2.4 $SubOpcao
                
        elif [[ $SubOpcao == 0 ]]; then
            ./success 5.2.2.4 $SubOpcao
            exit 0

        elif [[ $SubOpcao == 1 ]]; then
            ./stats.sh
            ./success 5.2.2.4 $SubOpcao   
                
        elif [[ $SubOpcao == 2 ]]; then
            echo "MENU:"; 
            echo "1: Regista/Atualiza saldo utilizador";
            echo "2: Compra produto";
            echo "3: Reposição de stock";
            echo "4: Estatísticas";
            echo "0: Sair";
            echo;
            echo "Opção: 4";
            echo;
            echo "Estatísticas:";
            echo "1: Listar utilizadores que já fizeram compras";
            echo "2: Listar os produtos mais vendidos";
            echo "3: Histograma de vendas"; 
            echo "0: Voltar ao menu principal"; 
            echo;
            echo "Sub-opção: 2";
            echo "Listar os produtos mais vendidos: " 
            read -p "Indique o número de produtos mais vendidos a listar: " Mais vendidos
            ./success 5.2.4 $SubOpcao  
                
        elif [[ $SubOpcao == 3 ]]; then
            ./stats.sh
            ./success 5.2.2.4 $SubOpcao
        fi
    fi

else
    ./error 5.2.1 $Opcao 
    
fi

done