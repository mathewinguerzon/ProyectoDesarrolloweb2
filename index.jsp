<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Mi Portafolio - Inicio</title>
  <!-- Bootstrap 5 CSS (CDN) -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
  <link rel="stylesheet" href="css/reset.css" />
  <link rel="stylesheet" href="css/estilos.css" />
</head>
<body>
  <jsp:include page="navbar.jsp" />

  <header class="site-header text-center py-5">
    <div class="container">
      <h1>¡Hola! Soy Tu Nombre</h1>
      <p class="lead">Estudiante Desarrollo Web II — Frontend / Backend básico con JSP</p>
      <a href="proyectos.jsp" class="btn btn-light mt-3">Ver mis proyectos</a>
    </div>
  </header>

  <main class="container py-5">
    <div class="row align-items-center">
      <div class="col-md-4 text-center">
        <img src="img/foto-perfil.jpg" alt="Foto de perfil" class="profile-img img-fluid mb-3">
      </div>
      <div class="col-md-8">
        <h2>Sobre mí</h2>
        <p>Soy estudiante y este es mi portafolio. Aquí muestro proyectos realizados durante el curso y habilidades técnicas.</p>

        <h3 class="mt-4">Proyectos recientes</h3>
        <div class="row">
          <div class="col-md-6">
            <div class="card mb-3">
              <img src="img/proyecto1.jpg" class="card-img-top" alt="Proyecto 1">
              <div class="card-body">
                <h5 class="card-title">Proyecto Demo 1</h5>
                <p class="card-text small">Descripción breve del proyecto demo 1.</p>
              </div>
            </div>
          </div>
          <div class="col-md-6">
            <div class="card mb-3">
              <img src="img/proyecto2.jpg" class="card-img-top" alt="Proyecto 2">
              <div class="card-body">
                <h5 class="card-title">Proyecto Demo 2</h5>
                <p class="card-text small">Descripción breve del proyecto demo 2.</p>
              </div>
            </div>
          </div>
        </div>

      </div>
    </div>
  </main>

  <footer class="site-footer">
    <div class="container">
      <small>© 2025 Tu Nombre — Mi Portafolio</small>
    </div>
  </footer>

  <!-- Bootstrap JS (CDN) -->
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
  <script src="js/scripts.js"></script>
</body>
</html>
