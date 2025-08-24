<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
  request.setCharacterEncoding("UTF-8");
  String nombre = request.getParameter("nombre");
  String email = request.getParameter("email");
  String mensaje = request.getParameter("mensaje");

  if (nombre == null || email == null || mensaje == null ||
      nombre.trim().isEmpty() || email.trim().isEmpty() || mensaje.trim().isEmpty()) {
    response.sendRedirect("contacto.jsp");
    return;
  }

  java.util.Properties props = new java.util.Properties();
  try (java.io.InputStream in = application.getResourceAsStream("/WEB-INF/db.properties")) {
      props.load(in);
  } catch (Exception e) {
      out.println("Error cargando db.properties: " + e.getMessage());
  }

  String url = props.getProperty("db.url");
  String user = props.getProperty("db.user");
  String pass = props.getProperty("db.password");
  String driver = props.getProperty("db.driver");

  Connection conn = null;
  PreparedStatement ps = null;

  try {
    Class.forName(driver);
    conn = DriverManager.getConnection(url, user, pass);
    ps = conn.prepareStatement("INSERT INTO mensajes (nombre, email, mensaje) VALUES (?, ?, ?)");
    ps.setString(1, nombre);
    ps.setString(2, email);
    ps.setString(3, mensaje);
    ps.executeUpdate();
%>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Gracias</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
  <link rel="stylesheet" href="css/reset.css" />
  <link rel="stylesheet" href="css/estilos.css" />
</head>
<body>
  <jsp:include page="navbar.jsp" />
  <main class="container py-5">
    <div class="alert alert-success">
      <h4 class="alert-heading">¡Mensaje enviado!</h4>
      <p>Gracias, <strong><%= nombre %></strong>. Tu mensaje fue recibido correctamente.</p>
      <hr>
      <a href="index.jsp" class="btn btn-primary">Volver al inicio</a>
    </div>
  </main>
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
<%
  } catch(Exception e) {
    out.println("<div class='container mt-5'><div class='alert alert-danger'>Error al guardar el mensaje: " + e.getMessage() + "</div></div>");
  } finally {
    try { if (ps!=null) ps.close(); } catch(Exception ignored){}
    try { if (conn!=null) conn.close(); } catch(Exception ignored){}
  }
%>
