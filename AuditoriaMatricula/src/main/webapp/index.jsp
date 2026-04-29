<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Login</title>
    <style>
        body { font-family: Arial; text-align: center; }
        .banner {
            background-color: skyblue;
            padding: 20px;
            font-size: 24px;
            font-weight: bold;
        }
    </style>
</head>
<body>

<div class="banner">
    AUDITORIA A LA MATRICULA
</div>

<h2>Inicio de Sesión</h2>

<form action="LoginServlet" method="post">
    Usuario: <input type="text" name="usuario"><br><br>
    Contraseña: <input type="password" name="password"><br><br>
    <input type="submit" value="Ingresar">
</form>

</body>
</html>