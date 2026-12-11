const fs = require('node:fs');
const path = require('node:path');

const lista = path.join(__dirname, 'maquinas.json');

function carregarDados() {

    if (!fs.existsSync(lista)) return [];

    const texto = fs.readFileSync(lista, 'utf-8');

    if (!texto.trim()) return [];

    return JSON.parse(texto);
}

function salvarMaquinas(maquinas) {
    fs.writeFileSync(lista, JSON.stringify(maquinas, null, 2), 'utf-8');
}

function atualizarMaquina(id, dadosAtualizados) {
    const maquinas = carregarDados();
    const indice = maquinas.findIndex((m) => m.id === id);

    if(indice === -1){
        console.warn(`[AVISO] Maqina com ID ${id} nao foi encontrada.`);
    }

    if('id' in dadosAtualizados && dadosAtualizados.id !== id){
        console.warn("[SEGURANCA] Tentativa de allterar o ID bloqueado. O ID original foi mantido.");
        delete dadosAtualizados.id;
    }

    maquinas[indice] = {
        // ... Olha o array inicial no 1º caso e compara com o 2º, mesclando os dois, com base no 2º.
        ...maquinas[indice], 
        ...dadosAtualizados
    };

    salvarMaquinas(maquinas)
    console.log(`[SUCESSO] Maquina ID ${id} atualizada com sucesso.`);
    maquinas[indice];
    return true;

}

console.log("Teste de atualizacao seguro");
atualizarMaquina(3, {
    setor: "estamparia",
    status: "em manutencao",
    id: 888
})