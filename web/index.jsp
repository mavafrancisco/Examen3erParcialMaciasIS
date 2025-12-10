<%-- 
    Document   : index
    Created on : 10/12/2025, 11:03:05 AM
    Author     : frank
--%>

<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <link rel="stylesheet" type="text/css" href="css/login.css">
  <title>Inicio de Sesión</title>

  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600&display=swap" rel="stylesheet">
    
</head>
<body>

  <div class="container">

    <!-- LOGIN -->
    <form class="column left" action="inicio.jsp" method="post">
    <h2>Bienvenido</h2>

    <input type="text" name="usuario" placeholder="Usuario" class="input" required>
    <input type="password" name="contrase" placeholder="Contraseña" class="input" required>

    <button type="submit" class="btn">Iniciar Sesión</button>

    <% if (request.getParameter("error") != null) { %>
        <p style="color:red; font-weight:bold; text-align:center;">
            Usuario o contraseña incorrectos
        </p>
    <% } %>
</form>
    </div>

</body>
</html>