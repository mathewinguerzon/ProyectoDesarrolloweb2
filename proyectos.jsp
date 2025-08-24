<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
  // Cargar propiedades DB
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

  Class.forName(driver);
  Connection conn = null;
  PreparedStatement ps = null;
  ResultSet rs = null;
%>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Proyectos - Mi Portafolio</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
  <link rel="stylesheet" href="css/reset.css" />
  <link rel="stylesheet" href="css/estilos.css" />
</head>
<body>
  <jsp:include page="navbar.jsp" />

  <main class="container py-5">
    <h2>Proyectos</h2>
    <div class="row">
      <%
        try {
          conn = DriverManager.getConnection(url, user, pass);
          ps = conn.prepareStatement("SELECT id, nombre, descripcion, imagen, link, fecha FROM proyectos ORDER BY fecha DESC");
          rs = ps.executeQuery();
          while (rs.next()) {
            String nombre = rs.getString("nombre");
            String descripcion = rs.getString("descripcion");
            String imagen = rs.getString("imagen");
            String link = rs.getString("link");
      %>
      <div class="col-md-4">
        <div class="card mb-4">
          <img src="<%= (imagen!=null && !imagen.isEmpty())? imagen : "img/default.png" %>" class="card-img-top" alt="<%= nombre %>">
          <div class="card-body">
            <h5 class="card-title"><%= nombre %></h5>
            <p class="card-text"><%= descripcion.length()>120 ? descripcion.substring(0,120) + "..." : descripcion %></p>
            <a href="<%= (link==null || link.isEmpty())? "#" : link %>" class="btn btn-primary" target="_blank">Ver más</a>
          </div>
        </div>
      </div>
      <%
          }
        } catch (Exception e) {
          out.println("<div class='alert alert-danger'>Error: " + e.getMessage() + "</div>");
        } finally {
          try { if (rs!=null) rs.close(); } catch(Exception ignored){}
          try { if (ps!=null) ps.close(); } catch(Exception ignored){}
          try { if (conn!=null) conn.close(); } catch(Exception ignored){}
        }
      %>
    </div>
  </main>

  <footer class="site-footer">
    <div class="container"><small>© 2025 Mathew Inguerzon</small></div>
  </footer>

  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
  <script src="js/scripts.js"></script>
</body>
</html>
