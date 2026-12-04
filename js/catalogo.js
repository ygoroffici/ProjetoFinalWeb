
// const livrosdiv = document.getElementById("listagem-livros");
const tabelaLivros = document.getElementById("tabelalivros");
// const autoresdiv = document.getElementById("listagem-autores");

const funcoesURL = "./php/database/FuncoesPHP.php";

async function listarLivros()
{
    const resposta = await fetch(`${funcoesURL}?objeto=livros&metodo=listar`);
    const livrosLista = await resposta.json();

    for (const objeto of livrosLista)
    {
        let fila = tabelaLivros.insertRow();
        let nome = fila.insertCell(0);
        nome.textContent = objeto["nmlivro"];
        let autor = fila.insertCell(1);
        // autor.textContent = objeto["idautor"];
        let consulta = await fetch(`${funcoesURL}?objeto=autor&metodo=consultar&parametro=${objeto["idautor"]}`);
        let objnm = await consulta.json();
        autor.textContent = objnm["nmautor"];
        let data = fila.insertCell(2);
        data.textContent = objeto["dtpublicacao"];

        // nmlivro.textContent = objeto["nmlivro"];
        // idautor.textContent = objeto["idautor"];
        // dtpublicacao.textContent = objeto["dtpublicacao"];
        // livrosdiv.appendChild(nmlivro);
        // livrosdiv.appendChild(dtpublicacao);
        // livrosdiv.appendChild(idautor);
    }
}