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

function atualizarStatus(id, novoStatus) {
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