<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="utf-8">
<title>Menú Principal</title>
<style>
  :root {
      --primary-color: #0d47a1; /* Azul rey */
      --primary-dark: #002272;
      --background-light: #f5f5f5;
  }
  body {
      font-family: 'Roboto', sans-serif;
      background-color: var(--background-light);
      display: flex;
      justify-content: center;
      align-items: center;
      min-height: 100vh;
      margin: 0;
  }
  .card {
      background-color: #ffffff;
      border-radius: 8px;
      box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
      padding: 32px;
      text-align: center;
      width: 400px;
  }
  .card h1 {
      color: var(--primary-dark);
      margin-top: 0;
      font-weight: 300;
  }
  .menu-list {
      list-style-type: none;
      padding: 0;
      margin-top: 24px;
  }
  .menu-list a {
      display: block;
      background-color: var(--primary-color);
      color: #ffffff;
      text-decoration: none;
      font-weight: 500;
      padding: 16px;
      border-radius: 4px;
      margin-bottom: 16px;
      transition: background-color 0.3s ease;
  }
  .menu-list a:hover {
      background-color: var(--primary-dark);
  }
</style>
<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Roboto:wght@300;400;500;700&display=swap">
</head>
<body>
    <div class="card">
        <h1>Selecciona una Opción</h1>
        <ul class="menu-list">
            <li><a href="empleados.jsp">Gestión de Empleados</a></li>
            <li><a href="departamentos.jsp">Gestión de Departamentos</a></li>
        </ul>
    </div>
</body>
</html>
