#!/bin/bash
export SHOW_DEBUG=1    ## Comment this line to remove @DEBUG statements

###############################################################################
## ISCTE-IUL: Trabalho prático de Sistemas Operativos 2022/2023
##
## Aluno: Nº: 98450   Nome: Bruno Pontes
## Nome do Módulo: regista_utilizador.sh
## Descrição/Explicação do Módulo:
## Descrição realizada ao longo do script em comentário...
## PS:Muitos comandos foram aprendidos através da ajuda proporcionada pelo
## professor Carlos Coutinho na pasta KB Shell Commands & Scripting no moodle
###############################################################################

## Se o número de argumentos passados ($#) for inferior (-lt) a 3 ou superior (-gt) a 4 dá erro, caso contrario sucesso
if [ $# -lt 3 ] || [ $# -gt 4 ]; then
    ./error 1.1.1 
    exit 1
else
    ./success 1.1.1
fi

Name=$1; 

Senha=$2;

SaldoAdic=$3;

NrContr=$4;

## Caso o valor da variavel Name corresponda ao quinto campo do ficheiro /etc/passwd valida e prossegue
if cut /etc/passwd -d":" -f5 | cut -d"," -f1 | grep -qx "$Name" ; then
    ./success 1.1.2
else
    ./error 1.1.2
    exit 1
fi    

## Verifico se o SaldoAdic é um número
if [[ "$SaldoAdic" =~ ^[0-9]+$ ]]; then
    ./success 1.1.3
else
    ./error 1.1.3
    exit 1
fi

## Verifico agora se o NrContr é um numero e se o mesmo posssui 9 algarismos
if [ -n "$NrContr" ]; then
    if [[ "$NrContr" =~ ^[0-9]{9}$ ]]; then
        ./success 1.1.4
    else
        ./error 1.1.4
        exit 1
    fi
fi

## Verico se o ficheiro utilizadores.txt existe e caso não existe passo a criação do mesmo e volto a verificar repetindo o processo, caso não dê gera um erro
if [ -e utilizadores.txt ]; then
    ./success 1.2.1

else
    ./error 1.2.1
    touch utilizadores.txt
    if [ -e utilizadores.txt ]; then
        ./success 1.2.2
    else
        ./error 1.2.2
         exit 1
    fi
fi
 
## Começo por verificar se a variavel Name está presente no ficheiro anteriormente criado, caso esteja, verificamos se as passwords do ficheiro utilizadores
## e a password passada são iguais. Caso isto se verifique adiciono o saldo pretendido à pessoa correspondente e utilizo a "receita" que o professor mostrou no
## moodle para alterar a linha de texto presente no ficheiro para atualizar o saldo. Caso se verifique que o Name não está presente no ficheiro, passo a registá-lo
## começando por validar o NrContr tendo em conta as suas restrições, depois dou-lhe um ID consoante o ultimo ID presente na lista, depois crio o email. Caso exista
## menos de dois nomes gera logo erro, caso prossiga guardo tanto o primeiro como o ultimo nome indo buscar o primeiro e o ultimo argumento e com as (",,") passo 
## tudo a minusculas, depois separo por um "." e gero o email, assim fico com o utilizador registado.

if grep -q "$Name" utilizadores.txt; then
    ./success 1.2.3
    OldLine=$( awk -F: '{ if ($2 == "'"$Name"'") print }' utilizadores.txt );
    PassReg=$( echo $OldLine | cut -d: -f3 );
    if [[ $Senha == $PassReg ]]; then
        ./success 1.3.1
    else
        ./error 1.3.1
        exit 1
    fi  

    SaldoReg=$( echo $OldLine | cut -d: -f6);
    (( NovoSaldo = $SaldoReg + $SaldoAdic ));
    NewLine="$( echo $OldLine | awk -F: -v OFS=: '{$6="'"$NovoSaldo"'"; print}')";
    if sed -i "s/$OldLine/$NewLine/" utilizadores.txt; then
        ./success 1.3.2 "$NovoSaldo"
    else
        ./error 1.3.2
        exit 1
    fi
    

else
    ./error 1.2.3
    if [[ -n $NrContr ]]; then
        ./success 1.2.4
    else
        ./error 1.2.4
        exit 1
    fi

    if [[ ! -s "utilizadores.txt" ]]; then
        ./error 1.2.5
    else
        ID_utilizador=$(cut -d ':' -f1 utilizadores.txt | tail -1)
        ID_utilizador=$((ID_utilizador + 1))
        ./success 1.2.5
    fi
    
    ArrayName=( $Name );
    SizeOfName=${#ArrayName[@]};
    if [ $SizeOfName -lt 2 ]; then
        ./error 1.2.6 
        exit 1
    else
        FirstName=${ArrayName[0]};
        LastName=${ArrayName[${#ArrayName[@]}- 1]};
        FirstName=${FirstName,,};
        LastName=${LastName,,};
        Email="$FirstName.$LastName@kiosk-iul.pt"
        ./success 1.2.6 $Email
    fi

    LinhaUtilizador="$ID_utilizador:$Name:$Senha:$Email:$NrContr:$SaldoAdic";
    echo $LinhaUtilizador >> utilizadores.txt
    if [ $? -eq 0 ]; then
        ./success 1.2.7 "$LinhaUtilizador"
    else
        ./error 1.2.7
        exit 1
    fi

fi 

## Organizo os registos de utilizadores.txt por ordem decrescente (-rn) separando por ":" (-t:) dando sort nos argumentos da coluna 6 (-k6) e guardo em saldos-ordenados.txt
if sort -t: -k6rn utilizadores.txt > saldos-ordenados.txt; then
    ./success 1.4.1
else
    ./error 1.4.1
fi