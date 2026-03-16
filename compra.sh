#!/bin/bash
export SHOW_DEBUG=1    ## Comment this line to remove @DEBUG statements

###############################################################################
## ISCTE-IUL: Trabalho prático de Sistemas Operativos 2022/2023
##
## Aluno: Nº: 98450   Nome: Bruno Pontes
## Nome do Módulo: compra.sh
## Descrição/Explicação do Módulo: 
## Descrição realizada ao longo do script em comentário...
##
###############################################################################

## Verico se os ficheiro utilizadores.txt e produtos.txt existem e valido caso ambos existam
if [ -e utilizadores.txt ] && [ -e produtos.txt ]; then
    ./success 2.1.1
else
    ./error 2.1.1
    exit 1
fi

## Procura todos os produtos eligiveis para a compra no ficheiro produtos.txt, isto é caso exista ($4>0) stock é adicionado à lista
## Se o stock for maior que zero, faz-se print do produto e do seu preço na lista de produtos
ListaProdutos=$( awk -F: 'BEGIN {i=0} { if ($4 > 0) i++} END{print i}' produtos.txt);   
awk -F: '{ if  ($4 > 0) print NR": "$1": "$3" EUR" }' produtos.txt                      
echo "0: Sair"; 
echo; 
read -p "Insira a sua opção: " Opcao
## com o ultimo comando peço ao usuario que escolha uma opção ficando a aguardar pelo mesmo

## Caso o utilizador insira 0 o programa fecha. Caso insira um numero superior ao numero de opções disponiveis da erro e sai e caso escolha
## uma das opções possiveis prossegue.
if [[ $Opcao == 0 ]]; then
    ./success 2.1.2
    exit 0

elif [[ $Opcao =~ ^[0-9]+$ ]] && (( $Opcao <= $ListaProdutos )); then
    ./success 2.1.2

else
    ./error 2.1.2
    exit 1

fi

## Variavel para ir imprimir o produto ao arquivo produtos.txt escolhido pelo utilizador no programa
produtoAntigo=$( awk -F: 'BEGIN {i=0} {if ($4 > 0) { ++i; if (i == '$Opcao') print } }' produtos.txt );

## Peço ao utilizador para inserir o seu ID
read -p "Insira o ID do seu utilizador: " ID_Utilizador

## Variavel para imprimir o ID do utilizador disponivel no arquivo utilizadores.txt
Utilizador=$( awk -F:  '{ if ("'"$ID_Utilizador"'" == $1) print }' utilizadores.txt );

## Caso o ID inserido exista o programa prossegue
if [[ -n "$Utilizador" ]]; then
    ./success 2.1.3 "$(echo $Utilizador | cut -d: -f2 )"
else
    ./error 2.1.3
    exit 1
fi

## Peço ao utilizador para colocar a sua senha
read -p " Insira a senha do seu utilizador: " senha

VerifSenha=$( echo $Utilizador | cut -d: -f3 );

## Caso a senha bata certo o programa prossegue
if [[ "$senha" == $VerifSenha ]]; then
    ./success 2.1.4 
else
    ./error 2.1.4
    exit 1
fi

## Fui buscar o saldo do utilizador ao campo 6 dos utilizadores.txt
SaldoUser=$( echo $Utilizador | cut -d: -f6 );

## Fui buscar o preço do produto selecionado ao campo 3 dos produtos.txt
PrecoProdutoSelec=$( echo $ListaProdutos | cut -d: -f3);

## Caso o saldo do utilizador seja igual ou superior ao valor do produtos o programa prossegue e pode ser realizada a compra
if [[ $SaldoUser -ge $PrecoProdutoSelec ]]; then
    ./success 2.2.1 $PrecoProdutoSelec $SaldoUser
else
    ./error 2.2.1 $PrecoProdutoSelec $SaldoUser
    exit 1
fi

## Atualizo (da mesma forma tal como explicado no regista.sh) os valores do saldo do utilizador apos a compra no ficheiro utilizadores.txt
OldLine=$( awk -F: '{ if ($1 == "'"$ID_Utilizador"'") print }' utilizadores.txt );
(( DinheiroTotal = $SaldoUser - $PrecoProdutoSelec ));
NewLine="$( echo $OldLine | awk -F: -v OFS=: '{$6="'"$DinheiroTotal"'"; print}')";
if sed -i "s/$OldLine/$NewLine/" utilizadores.txt; then
    ./success 2.2.2 "$DinheiroTotal"
else
    ./error 2.2.2
    exit 1
fi

## Variavel para ir buscar o stock do produto escolhido
ProdutoEscolhido=$( echo $produtoAntigo | cut -d: -f4);

## Atualizo os valores do saldo do stock apos a compra no ficheiro produtos.txt
OldStockLine=$( awk -F: '{ if ($4 == "'"$ProdutoEscolhido"'") print }' produtos.txt );
(( NovoStock = $ProdutoEscolhido - 1 ));
NewStockLine="$( echo $OldStockLine | awk -F: -v OFS=: '{$4="'"$NovoStock"'"; print}')";
if sed -i "s/$OldStockLine/$NewStockLine/" produtos.txt; then
    ./success 2.2.3 "$NovoStock"
else
    ./error 2.2.3
    exit 1
fi

## Criei variaveis de forma a ser me mais facil realizar o registo no passo a seguir
ProdutoNome=$( echo $produtoAntigo | cut -d: -f1);
CategoriaProduto=$(echo $produtoAntigo | cut -d: -f2);
Data=$( date +%F );

## Registo a compra efetuado pelo utilizador no ficheiro relatorio_compras.txt 
ProdutoComprado="$ProdutoNome:$CategoriaProduto:$ID_Utilizador:$Data";
touch relatorio_compras.txt
echo $ProdutoComprado >> relatorio_compras.txt
if [ $? -eq 0 ]; then
    ./success 2.2.4 "$ProdutoComprado"
else
    ./error 2.2.4
    exit 1
fi

## Crio o ficheiro lista-compras-utilizador.txt e passo os campos 1 (produto) e 4(data) da compra do utilizador e registo as compras efetuadas por esse
## mesmo utilizador e só ele no mesmo ficheiro
NomeUtilizador=$( echo $Utilizador | cut -d: -f2);
touch lista-compras-utilizador.txt
echo "**** $Data: Compras de $NomeUtilizador ****" > lista-compras-utilizador.txt
awk -F: '{ if ($3 == "'"$ID_Utilizador"'") print $1"," " "$4 }' relatorio_compras.txt >> lista-compras-utilizador.txt;
if [ $(wc -l < lista-compras-utilizador.txt) - gt 0 ]; then
    ./success 2.2.5 
else
    ./error 2.2.5
    exit 1
fi