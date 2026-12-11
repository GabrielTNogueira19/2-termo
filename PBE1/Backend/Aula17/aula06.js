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
    
    
    const maquina = maquinas.find((m) => m.id === id);

    if (!maquina) {
        console.warn(`[AVISO] Maquina com ID ${id} nao foi encontrada`);
        return false;
    }

    const statusAnterior = maquina.status;
    maquina.status = novoStatus;

    salvarMaquinas(maquinas);
    console.log(`[SUCESSO] Maquina ID ${id} alterada: '${statusAnterior}' -> '${novoStatus}'`);

}       

console.log("=== Teste exercico 6: Atualizar Status ===");
atualizarStatus(5, 'em manutencao');