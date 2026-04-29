<%@page import="java.sql.*"%>
<%@page import="com.auditoria.util.ConexionBD"%>
<!DOCTYPE html>
<html>
<head>
    <title>Listado</title>
    <style>
        table {
            border-collapse: collapse;
            width: 60%;
            margin: auto;
        }
        th, td {
            border: 1px solid black;
            padding: 10px;
            text-align: center;
        }
        .banner {
            background-color: skyblue;
            padding: 15px;
            text-align: center;
            font-weight: bold;
        }
    </style>
</head>
<body>

<div class="banner">
    AUDITORIA A LA MATRICULA
</div>

<h2 style="text-align:center;">Datos Registrados</h2>

<table>
    <tr>
        <th>ID</th>
        <th>Institución</th>
        <th>Sede</th>
        <th>Jornada</th>
        <th>Grado</th>
        <th>Grupo</th>
    </tr>

<%
    Connection con = ConexionBD.conectar();
    Statement st = con.createStatement();
    ResultSet rs = st.executeQuery("SELECT * FROM matricula");

    while(rs.next()){
%>

<tr>
    <td><%= rs.getInt("id") %></td>
    <td><%= rs.getString("institucion") %></td>
    <td><%= rs.getString("sede") %></td>
    <td><%= rs.getString("jornada") %></td>
    <td><%= rs.getString("grado") %></td>
    <td><%= rs.getString("grupo") %></td>
</tr>

<%
    }
%>

</table>

<br><br>
<div style="text-align:center;">
    <a href="formulario.jsp">Volver</a>
</div>

</body>
</html>