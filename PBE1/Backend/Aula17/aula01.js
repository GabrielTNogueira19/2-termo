const fs = require('node:fs')
const path = require('node:path')

const caminho_arquivo = path.join(__dirname, 'maquinas.json')

function carregarDados(){
    try{
        if (!fs.existsSync(caminho_arquivo)){

            console.warn("AVISO: 'maquinas.json' não encontrado. Iniciando lista vazia.");
            return[];
        }

        const texto = fs.readFileSync(caminho_arquivo, 'utf-8')

        if (!texto.trim()){

            return[];
        }

        return JSON.parse(texto);

    } catch(erro){

        console.error("Erro critico ao carregar dados:", erro.message);
        return[];
    }
}

const dados = carregarDados();
console.log("Maquinas carregadas com sucesso:", dados.length);

module.exports = {carregarDados};