<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Formulario</title>
    <style>
        .banner {
            background-color: skyblue;
            padding: 20px;
            font-size: 24px;
            font-weight: bold;
            text-align: center;
        }
    </style>
</head>
<body>

<div class="banner">
    AUDITORIA A LA MATRICULA
</div>

<h2 style="text-align:center;">Formulario de Auditoría</h2>

<form action="FormularioServlet" method="post" style="text-align:center;">

    Institución Educativa:
    <select name="institucion">
        <option>1</option>
        <option>2</option>
        <option>3</option>
        <option>4</option>
    </select><br><br>

    Sede:
    <select name="sede">
        <option>1</option>
        <option>2</option>
        <option>3</option>
        <option>4</option>
    </select><br><br>

    Jornada:
    <select name="jornada">
        <option>1</option>
        <option>2</option>
        <option>3</option>
        <option>4</option>
    </select><br><br>

    Grado:
    <select name="grado">
        <option>1</option>
        <option>2</option>
        <option>3</option>
        <option>4</option>
    </select><br><br>

    Grupo:
    <select name="grupo">
        <option>1</option>
        <option>2</option>
        <option>3</option>
        <option>4</option>
    </select><br><br>

    <input type="submit" value="Enviar">

</form>

</body>
</html>