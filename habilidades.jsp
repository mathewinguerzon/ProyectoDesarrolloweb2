<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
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
  <title>Habilidades - Mi Portafolio</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
  <link rel="stylesheet" href="css/reset.css" />
  <link rel="stylesheet" href="css/estilos.css" />
</head>
<body>
  <jsp:include page="navbar.jsp" />
  <main class="container py-5">
    <h2>Habilidades</h2>
    <div class="list-group">
      <%
        try {
          conn = DriverManager.getConnection(url, user, pass);
          ps = conn.prepareStatement("SELECT nombre, nivel FROM habilidades ORDER BY nombre");
          rs = ps.executeQuery();
          while (rs.next()) {
      %>
      <div class="list-group-item d-flex justify-content-between align-items-center">
        <strong><%= rs.getString("nombre") %></strong>
        <span class="badge bg-secondary"><%= rs.getString("nivel") %></span>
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
