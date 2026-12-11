// Importa como "dados" a função exportada pelo arquivo "aula01.js". 
const dados = require('./aula01.js')

// A função busca o id informado como parâmetro,dentro do array recebido pelo parâmetro "maquinas".
function buscarPorId(maquinas, id) {

    // Busca no array exatamente o id informado e armazena o objeto na variável "encontrada".
    const encontrada = maquinas.find((m) => m.id === id);
    // Retorna a variável encontrada caso contenha uma informação ou "null" em caso contrario. ?? funciona como || melhorado.
    return encontrada ?? null;
}

const lista = dados.carregarDados();

// Tranforma a variável "busca1" no retorno da função "buscarPorId".
const busca1 =  buscarPorId(lista, 2)
// Exibe o item "nome" do objeto "busca1" caso busca1 contenha algo, caso seja "null" exibe "Maquina nao encontrada".
console.log("Busca ID 2:", busca1 ? busca1.nome : "Maquina nao encontrada.");

const busca2 =  buscarPorId(lista, 99)
console.log("Busca ID 99:", busca2 ? busca2.nome : "Maquina nao encontrada.");