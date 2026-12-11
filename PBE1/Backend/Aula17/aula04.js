const fs = require('node:fs')
const path = require('node:path')

const CAMINHO_ARQUIVO = path.join(__dirname, 'maquinas.json');

function salvarMaquinas(maquinas) {

    const jsonTexto = JSON.stringify(maquinas, null, 2);

    fs.writeFileSync(CAMINHO_ARQUIVO, jsonTexto, 'utf-8');
    console.log("Base de dados atualizada no disco com sucesso.");
}

const dadosIniciais = [
    {id: 1, nome: "Torno CNC", setor: "Usinagem", status: "operacional"},
    {id: 2, nome: "Fresadora Ferramenteira", setor: "Usinagem", status: "em manutencao"},
    {id: 3, nome: "Torno CNC", setor: "Usinagem", status: "operacional"}
];

// salvarMaquinas(dadosIniciais);

module.exports = {
    salvarMaquinas
}