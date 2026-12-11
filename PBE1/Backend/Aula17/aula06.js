// Importa as bibliotecas necessárias para a execução do código.
const fs = require('node:fs');
const path = require('node:path');

// Define o caminho do arquivo a partir da pasta atual.
const lista = path.join(__dirname, 'maquinas.json');

// Função que carrega os dados do arquivo "maquinas.json"
function carregarDados() {

    if (!fs.existsSync(lista)) return [];

    const texto = fs.readFileSync(lista, 'utf-8');

    if (!texto.trim()) return [];

    return JSON.parse(texto);
}

// Função que serve para salvar máquinas no arquivo "maquinas.json".
function salvarMaquinas(maquinas) {
    fs.writeFileSync(lista, JSON.stringify(maquinas, null, 2), 'utf-8');
}

// Função para atualizar o item status da maquina desejada, através do id.
function atualizarStatus(id, novoStatus) {

    // Preenche a variável "maquinas" com o conteúdo do arquivo "maquinas.js" através da função "carregarDados". 
    const maquinas = carregarDados();
    
    // Busca o id da máquina desejada na array máquinas.
    const maquina = maquinas.find((m) => m.id === id);

    // Se não existir esse id na array exibe uma mensagem de aviso e a operação não será executada.
    if (!maquina) {
        console.warn(`[AVISO] Maquina com ID ${id} nao foi encontrada`);
        return false;
    }

    // Caso o id exista transdorma o status anterior na variável "statusAnterior" e define o status como "novoStatus" recebido como parâmetro da função.
    const statusAnterior = maquina.status;
    maquina.status = novoStatus;

    // Escreve no arquivo o conteúdo de "maquinas" junto a uma mensagem de confirmação. 
    salvarMaquinas(maquinas);
    console.log(`[SUCESSO] Maquina ID ${id} alterada: '${statusAnterior}' -> '${novoStatus}'`);

}       

// Realiza  o texte de alteração.
console.log("=== Teste exercico 6: Atualizar Status ===");
atualizarStatus(5, 'em manutencao');