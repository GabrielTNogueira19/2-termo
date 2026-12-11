// Importa as bibliotecas necessárias para a execução do código.
const fs = require('node:fs');
const path = require('node:path');

// Guarda o caminho do arquivo JSON.
const lista = path.join(__dirname, 'maquinas.json');

// A função carrega as máquinas salvas no arquivo.
function carregarDados() {
    // Se o arquivo nao existir, retorna um array vazia.
    if (!fs.existsSync(lista))
        return [];

    // Transcreve para o teclado portugês BR
    const texto = fs.readFileSync(lista, 'utf-8');

    // Se estiver vazio, ele não tenta converter o texto.
    if(!texto.trim()) return [];

    // Converte o texto JSON em um array.
    return JSON.parse(texto);
}

// Salva o array e atualiza em um arquivo JSON.
function salvarMaquinas(maquinas) {
    fs.writeFileSync(lista, JSON.stringify(maquinas, null, 2), 'utf-8');
}

// Remove uma maquina buscando pelo ID.
function removerMaquina(id) {
    const maquinas = carregarDados();

    // Procura a posição da maquina no array.
    const indice = maquinas.findIndex((m) => m.id === id);

    // Verifica se a maquina foi encontrada. Caso não encontrar devolverá uma mensagem de erro.
    if (indice === -1) {
        console.warn(`[AVISO] Nenhuma maquina encontrada com o ID ${id}. Nada a ser removido`)
        return false;
    }

    // O .splice pega um item do array, retira e reorganiza o array a partir do item retirado.
    const [maquinaRemovida] = maquinas.splice(indice, 1);

    // Atualiza o arquivo depois das alterações.
    salvarMaquinas(maquinas);
    console.log(`[SUCESSO] Maquina '${maquinaRemovida.nome}' (ID: ${maquinaRemovida.id}) foi excluida`);
    return true
}

// Testa a remoção de maquinas.
console.log("Teste - Remover Maquina");
removerMaquina(5); // Remove a maquina com ID 5.
removerMaquina(999); // Tenta remover um ID inexistente.