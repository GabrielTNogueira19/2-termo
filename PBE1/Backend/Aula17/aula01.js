// Importa as bibliotecas necessárias para a execução do código.
const fs = require('node:fs');
const path = require('node:path');

// Define o caminho do arquivo a partir da pasta atual.
const CAMINHO_ARQUIVO = path.join(__dirname, 'maquinas.json');

function carregarDados(){
    try{
        // verifica pela função "fs.existsSync" se o arquivo não(!) existe. 
        if (!fs.existsSync(caminho_arquivo)){

            // Emite um aviso que o arquivo não existe e retorna um array vazio, finalizando a função aqui.
            console.warn("AVISO: 'maquinas.json' não encontrado. Iniciando lista vazia.");
            return[];
        }

        // Transforma o conteúdo do arquivo em texto, "utf-8" converte em teclado português BR.
        const texto = fs.readFileSync(caminho_arquivo, 'utf-8')

        // Caso o texto esteja vazio ou contenha somente espaços, retorna um array vazio.
        if (!texto.trim()){

            return[];
        }

        // Converte o texto JSON em uma array utilizável pelo JavaScript.
        return JSON.parse(texto);

    } catch(erro){

        // Em caso de erro informa o problema e retorna um array vazio.
        console.error("Erro critico ao carregar dados:", erro.message);
        return[];
    }
}

// Transforma o conteúdo do arquivo "maquinas.json" na variável "dados", através da função "carregarDados". 
const dados = carregarDados();
console.log("Maquinas carregadas com sucesso:", dados.length);

// Permite que outros arquivos utilizem a função "carregarDados".
module.exports = {carregarDados};