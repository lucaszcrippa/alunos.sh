#!/bin/bash

# Criar estrutura de diretórios
mkdir -p Alunos/cadastros
mkdir -p Alunos/relatorios
mkdir -p Alunos/backup

ARQUIVO="Alunos/cadastros/alunos.txt"

if [ ! -f "$ARQUIVO" ]; then
    touch "$ARQUIVO"
fi

cadastrar_aluno() {
    echo "=== Cadastro de Aluno ==="
    read -p "Nome: " nome
    read -p "Idade: " idade
    read -p "Turma: " turma
    read -p "Curso: " curso

    echo "$nome;$idade;$turma;$curso" >> "$ARQUIVO"
    echo "Aluno cadastrado com sucesso!"
}

listar_alunos() {
    echo "=== Lista de Alunos ==="

    if [ ! -s "$ARQUIVO" ]; then
        echo "Nenhum aluno cadastrado."
    else
        nl -w2 -s'. ' "$ARQUIVO"
    fi
}

pesquisar_aluno() {
    echo "=== Pesquisar Aluno ==="
    read -p "Digite o nome: " busca

    resultado=$(grep -i "$busca" "$ARQUIVO")

    if [ -z "$resultado" ]; then
        echo "Aluno não encontrado."
    else
        echo "$resultado"
    fi
}

remover_aluno() {
    echo "=== Remover Aluno ==="
    read -p "Digite o nome do aluno: " nome

    grep -iv "^$nome;" "$ARQUIVO" > temp.txt
    mv temp.txt "$ARQUIVO"

    echo "Aluno removido (se existia no cadastro)."
}

relatorio_geral() {
    echo "=== Relatório Geral ==="

    total=$(wc -l < "$ARQUIVO")

    echo "Total de alunos cadastrados: $total"

    {
        echo "RELATÓRIO GERAL"
        echo "Data: $(date)"
        echo "Total de alunos: $total"
        echo ""
        cat "$ARQUIVO"
    } > Alunos/relatorios/relatorio.txt

    echo "Relatório salvo em Alunos/relatorios/relatorio.txt"
}

backup_dados() {
    cp "$ARQUIVO" "Alunos/backup/alunos_$(date +%Y%m%d_%H%M%S).txt"
    echo "Backup realizado com sucesso!"
}

while true
do
    echo ""
    echo "===== SISTEMA DE GERENCIAMENTO DE ALUNOS ====="
    echo "1 - Cadastrar aluno"
    echo "2 - Listar alunos"
    echo "3 - Pesquisar aluno"
    echo "4 - Remover aluno"
    echo "5 - Relatório geral"
    echo "6 - Backup"
    echo "0 - Sair"

    read -p "Escolha uma opção: " opcao

    case $opcao in
        1) cadastrar_aluno ;;
        2) listar_alunos ;;
        3) pesquisar_aluno ;;
        4) remover_aluno ;;
        5) relatorio_geral ;;
        6) backup_dados ;;
        0) echo "Encerrando..."; exit ;;
        *) echo "Opção inválida!" ;;
    esac
done
