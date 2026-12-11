const busca = require("./aula01");

function gerarRelatorioStatus(maquinas) {
    console.log("=== RELATORIO DO SUPERVISOR ===");

    console.log(`Total de maquinas cadastradas: ${maquinas.length}`);

    const emManutencao = maquinas.filter((m) => m.status === "em manutencao");
    console.log(`Maquinas em manutencao (${emManutencao.length})`);
    emManutencao.forEach((m) => {
        console.log(`- ID ${m.id}: ${m.nome}`);
    });

    const setorUsinagem = maquinas.filter((m) => m.setor === "Usinagem");
    console.log(`Maquinas no setor de Usinagem: ${setorUsinagem.length}`);
}

const lista = busca.carregarDados();
gerarRelatorioStatus(lista);