<%@ page import="java.sql.*" %>

<%
String email = request.getParameter("email");
String senha = request.getParameter("senha");

String database = "inclusimove";
String endereco = "jdbc:mysql://localhost:3306/" + database;

Connection conexao = DriverManager.getConnection(
    endereco,
    "root",
    ""
);

String sql = "SELECT * FROM usuarios WHERE email=? AND senha=?";

PreparedStatement stm = conexao.prepareStatement(sql);

stm.setString(1, email);
stm.setString(2, senha);

ResultSet dados = stm.executeQuery();

if(dados.next()){

    session.setAttribute("usuario", email);
    session.setAttribute("tipo", dados.getString("tipo"));

    if(dados.getString("tipo").equals("admin")){
        response.sendRedirect("ConsultaUsuarios.jsp");
    }else{
        response.sendRedirect("homepage.html");
    }

}else{
    out.print("Usuário ou senha inválidos!");
}
%>