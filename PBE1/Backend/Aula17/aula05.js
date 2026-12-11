// Importa como as funções exportadas pelos arquivos "aula01.js" e "aula04". 
const { carregarDados } = require("./aula01"); 
const { salvarMaquinas } = require("./aula04"); 

// Função que impede qualquer máquina de ser sobrescrita.
function adicionarMaquinaComValidacao(novaMaquina) {
    // Preenche a variável "maquinas" com o conteúdo do arquivo "maquinas.js" através da função "carregarDados". 
    const maquinas = carregarDados();

    // Verifica se o id que deseja ser inserido já existe no arquivo.
    const idJaExiste = maquinas.some((m) => m.id === novaMaquina.id);

    // Caso já exista será emitida uma mensagem de erro e a operação não será executada.
    if (idJaExiste) {

        console.error(`[Erro] Operacao cancelada. ja existe maquina com ID`);
        return false;

    }

    // Caso ainda não exista adiciona a lista "maquinas" a nova máquina.
    maquinas.push(novaMaquina);
    // Escreve no arquivo o conteúdo de "maquinas" junto a uma mensagem de confirmação. 
    salvarMaquinas(maquinas);
    console.log(`[SUCESSO] Maquina ${novaMaquina.nome} adicionada com sucesso!`);
    return true;

}

// Teste de execução da função.
adicionarMaquinaComValidacao({id: 1, nome: "Torno", setor: "Usinagem", status: "operacional"});
adicionarMaquinaComValidacao({id: 5, nome: "Guilhotina", setor: "Corte", status: "operacional"});
