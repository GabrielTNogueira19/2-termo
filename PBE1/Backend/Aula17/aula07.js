const fs = require('node:fs');
const path = require('node:path');

// Guarda o caminho do arquivo JSON.
const lista = path.join(__dirname, 'maquinas.json');

// Carrega as maquinas salvas no arquivo.
function carregarDados() {
    // Se o arquivo nao existir, retorna um array vazio.
    if (!fs.existsSync(lista))
        return [];

    const texto = fs.readFileSync(lista, 'utf-8');

    // 
    if(!texto.trim()) return [];

    // Converte o texto JSON em um array.
    return JSON.parse(texto);
}

// Salva o array atualizado no arquivo JSON.
function salvarMaquinas(maquinas) {
    fs.writeFileSync(lista, JSON.stringify(maquinas, null, 2), 'utf-8');
} 

// Atualiza uma maquina pelo ID.
function atualizarMaquina(id, dadosAtualizados) {
    const maquinas = carregarDados();

    // Procura a posição da maquina no array.
    const indice = maquinas.findIndex((m) => m.id === id);

    // Verifica se a maquina foi encontrada.
    if (indice === -1) {
        console.warn(`[AVISO] Maquina com ID ${id} nao foi encontrada.`);
        return false;
    }

    // Impede que o ID seja alterado.
    if ('id' in dadosAtualizados && dadosAtualizados.id !== id) {
        console.warn("[SEGURANCA] Tentativa de alterar o ID bloqueada. O ID original foi mantido.");
        delete dadosAtualizados.id;
    }

    // Olha o array inicial no 1° caso e compara com o 2°, mesclando os dois, com base no 2°
    maquinas[indice] = {
        ...maquinas[indice],
        ...dadosAtualizados
    };

    // Salva as alterações em um arquivo JSON.
    salvarMaquinas(maquinas);
    console.log(`[SUCESSO] Maquina ID ${id} atualizada com sucesso.`),
    maquinas[indice];
    return true;
}

// Testa a atualização de uma maquina.
console.log("Teste de atualização seguro")
atualizarMaquina(3, {
    setor: "Prensa 200T Chinellato",
    id: 888
})