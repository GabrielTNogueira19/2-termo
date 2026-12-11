const { carregarDados } = require("./aula01"); 
const { salvarMaquinas } = require("./aula04"); 

function adicionarMaquinaComValidacao(novaMaquina) {
    const maquinas = carregarDados();

    const idJaExiste = maquinas.some((m) => m.id === novaMaquina.id);

    if (idJaExiste) {

        console.error(`[Erro] Operacao cancelada. ja existe maquina com ID`);
        return false;

    }

    maquinas.push(novaMaquina);
    salvarMaquinas(maquinas);
    console.log(`[SUCESSO] Maquina ${novaMaquina.nome} adicionada com sucesso!`);
    return true;

}

// adicionarMaquinaComValidacao({id: 1, nome: "Torno", setor: "Usinagem", status: "operacional"});
// adicionarMaquinaComValidacao({id: 5, nome: "Guilhotina", setor: "Corte", status: "operacional"});
adicionarMaquinaComValidacao({id: 6, nome: "Guilhotina", setor: "Corte", status: "operacional"});