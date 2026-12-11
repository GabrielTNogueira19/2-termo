// Importa as bibliotecas necessárias para a execução do código.
const fs = require('node:fs')
const path = require('node:path')

// Define o caminho do arquivo a partir da pasta atual.
const CAMINHO_ARQUIVO = path.join(__dirname, 'maquinas.json');

// Função que serve para salvar máquinas no arquivo "maquinas.json".
function salvarMaquinas(maquinas) {

    // Converte em uma string no formato JSON.
    const jsonTexto = JSON.stringify(maquinas, null, 2);

    // Escreve no arquivo "maquinas.json" o que foi informado no parâmetro.
    fs.writeFileSync(CAMINHO_ARQUIVO, jsonTexto, 'utf-8');
    console.log("Base de dados atualizada no disco com sucesso.");
}

// Lista simples simulando dados para escrevermos no arquivo "maquinas.json".
const dadosIniciais = [
    {id: 1, nome: "Torno CNC", setor: "Usinagem", status: "operacional"},
    {id: 2, nome: "Fresadora Ferramenteira", setor: "Usinagem", status: "em manutencao"},
    {id: 3, nome: "Torno CNC", setor: "Usinagem", status: "operacional"}
];

// Usando a função para escrever os "dadosIniciais" no arquivo.
// Linha comentada para não afetar o funcionamento do arquivo "aula05.js", 
// já que era executado toda a vez que a função era chamada em outro arquivo.
// Sobrescrevendo os dados que já estavam lá.
// ↓
// salvarMaquinas(dadosIniciais);

// Permite que outros arquivos utilizem a função "salvarMaquinas".
module.exports = {
    salvarMaquinas
}