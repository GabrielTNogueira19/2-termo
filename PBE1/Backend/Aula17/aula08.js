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

function removerMaquina(id) {
    const maquinas = carregarDados();
    const indice = maquinas.findIndex((m) => m.id === id);

    if(indice === -1){
        console.warn(`[AVISO] Nenhuma maquina encontrada com o ID ${id}. Nada a ser removido.`)
        return false;
    }

    // remove 1 item a partir do indice encontrado
    const [maquinaRemovida] = maquinas.splice(indice, 1)
    
    salvarMaquinas(maquinas);
    console.log(`[SUCESSO] Maquina '${maquinaRemovida.nome}' (ID ${maquinaRemovida.id}) foi excluida`);
    return true
}

removerMaquina(5);



