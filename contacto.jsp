<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Contacto - Mi Portafolio</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
  <link rel="stylesheet" href="css/reset.css" />
  <link rel="stylesheet" href="css/estilos.css" />
</head>
<body>
  <jsp:include page="navbar.jsp" />
  <main class="container py-5">
    <h2>Contáctame</h2>

    <form method="post" action="procesarContacto.jsp" class="row g-3 needs-validation" novalidate>
      <div class="col-md-6">
        <label for="nombre" class="form-label">Nombre</label>
        <input type="text" class="form-control" id="nombre" name="nombre" required maxlength="120">
        <div class="invalid-feedback">Por favor ingrese su nombre.</div>
      </div>
      <div class="col-md-6">
        <label for="email" class="form-label">Correo</label>
        <input type="email" class="form-control" id="email" name="email" required maxlength="150">
        <div class="invalid-feedback">Ingrese un correo válido.</div>
      </div>
      <div class="col-12">
        <label for="mensaje" class="form-label">Mensaje</label>
        <textarea class="form-control" id="mensaje" name="mensaje" rows="4" required maxlength="2000"></textarea>
        <div class="invalid-feedback">Por favor ingrese un mensaje.</div>
      </div>
      <div class="col-12">
        <button class="btn btn-primary" type="submit">Enviar</button>
      </div>
    </form>

  </main>

  <footer class="site-footer">
    <div class="container"><small>© 2025 Mathew Inguerzon</small></div>
  </footer>

  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
  <script src="js/scripts.js"></script>
</body>
</html>
