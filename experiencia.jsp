<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Experiencia - Mi Portafolio</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
  <link rel="stylesheet" href="css/reset.css" />
  <link rel="stylesheet" href="css/estilos.css" />
</head>
<body>
  <jsp:include page="navbar.jsp" />
  <main class="container py-5">
    <h2>Experiencia</h2>
    <div class="timeline">
      <div class="mb-4">
        <h5>Práctica profesional - Empresa ABC</h5>
        <p class="text-muted">Junio 2023 - Diciembre 2023</p>
        <p>Descripción de tareas realizadas durante la práctica profesional.</p>
      </div>
      <div class="mb-4">
        <h5>Proyecto académico - Sistema de Reservas</h5>
        <p class="text-muted">Marzo 2024</p>
        <p>Desarrollo de una pequeña aplicación con JSP y MySQL para gestionar reservas.</p>
      </div>
    </div>
  </main>

  <footer class="site-footer">
    <div class="container"><small>© 2025 Mathew Inguerzon</small></div>
  </footer>

  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
  <script src="js/scripts.js"></script>
</body>
</html>
