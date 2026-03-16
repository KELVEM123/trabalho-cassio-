<?php
    // recebemos e tratamos oss dados do formulario antes de usá-los
    $nome = strtoupper(htmlspecialchars($_GET["nome"]));
    $email = htmlspecialchars($_GET["email"]);
    $senha = htmlspecialchars($_GET["senha"]);
    $cidade = strtolower(htmlspecialchars($_GET["cidade"]));
    $estado = htmlspecialchars($_GET["estado"]);
    $data = htmlspecialchars($_GET["nascimento"]);
    // tratamos a data para que ela fique no formato dia/mês/ano
    $dataFormatada =date("d/m/Y", strtotime($data));
?>
<!DOCTYPE html>
<html>
     <head>
        <meta charset="UTF-8">
        <title>Cadastro</title>
     </head>
     <body>
        <h1>Dados cadastro</h1>
        <table>
            <tr>
              <th>NOME</th>
              <th>E-MAIL</th>
              <th>SENHA</th>
               <th>CIDADE</th>
               <th>ESTADO</th>
               <th>NASCIMENTO</th>
               
            </tr>
            <tr>
                <td><?=  $nome ?></td>
                <td><?= $email ?></td>
                <td><?= $senha ?></td>
                <td><?= $cidade ?></td>
                <td><?= $estado ?></td>
                <td><?= $dataFormatada ?></td>
            </tr>
        </table>
    </body>
</html>