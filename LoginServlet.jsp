<%@ page import="java.sql.*" %>

<%
    // Verifica se o usuário é administrador
    String tipo = (String) session.getAttribute("tipo");

    if(tipo == null || !tipo.equals("admin")){
        response.sendRedirect("homepage.html");
        return;
    }
%>

<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="utf-8">
    <title>Consulta Usuários</title>
</head>
<body>

<h1>Usuários Cadastrados</h1>

<%
    String database = "inclusimove";
    String endereco = "jdbc:mysql://localhost:3306/" + database;
    String usuario = "root";
    String senha = "";

    Class.forName("com.mysql.cj.jdbc.Driver");

    Connection conexao = DriverManager.getConnection(
        endereco,
        usuario,
        senha
    );

    String sql = "SELECT * FROM usuarios ORDER BY nome";

    PreparedStatement stm = conexao.prepareStatement(sql);

    ResultSet dados = stm.executeQuery();

    out.print("<table border='1'>");

    out.print("<tr>");
    out.print("<th>ID</th>");
    out.print("<th>Nome</th>");
    out.print("<th>Email</th>");
    out.print("<th>Tipo</th>");
    out.print("</tr>");

    while(dados.next()) {

        out.print("<tr>");

        out.print("<td>");
        out.print(dados.getInt("id"));
        out.print("</td>");

        out.print("<td>");
        out.print(dados.getString("nome"));
        out.print("</td>");

        out.print("<td>");
        out.print(dados.getString("email"));
        out.print("</td>");

        out.print("<td>");
        out.print(dados.getString("tipo"));
        out.print("</td>");

        out.print("</tr>");
    }

    out.print("</table>");

    stm.close();
    conexao.close();
%>

<br><br>

<a href="homepage.html">
    Voltar para Home
</a>

</body>
</html>

