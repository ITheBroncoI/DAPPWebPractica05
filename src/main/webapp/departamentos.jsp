<%@ page import="model.Departamento" %>
<%@ page import="dao.GenericDAO" %>
<%@ page import="dao.impl.DepartamentoDAOImpl" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.Optional" %>

<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%!
// Funciones de utilidad para el JSP
private String esc(String s){
    if (s == null) return "";
    return s.replace("&","&amp;").replace("<","&lt;").replace(">","&gt;").replace("\"","&quot;").replace("'","&#x27;");
}
%>
<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="utf-8">
<title>Gestión de Departamentos</title>
<style>
    body{font-family:system-ui,Arial;margin:24px;max-width:960px}
    a.btn,button.btn{display:inline-block;padding:10px 16px;margin:6px;border:1px solid #ccc;border-radius:6px;text-decoration:none;background:#fff;cursor:pointer}
    a.btn:hover,button.btn:hover{background:#f5f5f5}
    form{display:grid;gap:12px;max-width:480px;margin-top:12px}
    input,button,select{padding:8px}
    table{border-collapse:collapse;margin-top:12px;width:100%}
    th,td{border:1px solid #ddd;padding:6px;text-align:left}
    th{background:#f0f0f0}
    .msg{padding:10px;margin:10px 0;border-radius:6px}
    .ok{background:#e8f7e9;border:1px solid #a7e1aa}
    .err{background:#fde8e8;border:1px solid #f5b5b5}
</style>
</head>
<body>
<%
  String action = request.getParameter("action");
  if (action == null) action = "list";

  GenericDAO<Departamento> departamentoDAO = new DepartamentoDAOImpl();
%>

<% if ("list".equals(action)) { %>
  <h1>Lista de Departamentos</h1>
  <a class="btn" href="?action=add">Agregar Departamento</a>
  <a class="btn" href="index.jsp">Volver al menú</a>
  <table>
    <tr><th>ID</th><th>Nombre</th><th>Acciones</th></tr>
    <%
      List<Departamento> departamentos = departamentoDAO.obtenerTodos();
      for (Departamento depto : departamentos) {
    %>
    <tr>
      <td><%= depto.getClave() %></td>
      <td><%= esc(depto.getNombre()) %></td>
      <td>
        <a class="btn" href="?action=edit&id=<%= depto.getClave() %>">Editar</a>
        <form method="post" action="?action=delete" style="display:inline;" onsubmit="return confirm('¿Eliminar a <%= esc(depto.getNombre()) %>?');">
          <input type="hidden" name="id" value="<%= depto.getClave() %>">
          <button type="submit" class="btn">Eliminar</button>
        </form>
      </td>
    </tr>
    <% } %>
  </table>

<% } else if ("add".equals(action) || "edit".equals(action)) { %>
  <h1><%= "add".equals(action) ? "Agregar" : "Editar" %> Departamento</h1>
  <%
    Departamento departamento = null;
    if ("edit".equals(action)) {
      try {
        Long id = Long.parseLong(request.getParameter("id"));
        departamento = departamentoDAO.obtenerPorId(id);
      } catch (Exception e) {
        // Manejo de error si el ID es inválido
      }
    }
    // Lógica para procesar el formulario POST
    if ("POST".equalsIgnoreCase(request.getMethod())) {
      try {
        String nombre = request.getParameter("nombre").trim();
        if (departamento == null) {
            departamento = new Departamento();
        }
        departamento.setNombre(nombre);
        departamentoDAO.guardar(departamento);
        out.println("<div class='msg ok'>Departamento guardado con éxito.</div>");
      } catch (Exception e) {
        out.println("<div class='msg err'>Error al guardar: " + e.getMessage() + "</div>");
      }
    }
  %>
  <form method="post">
    <input type="hidden" name="action" value="<%= "add".equals(action) ? "add" : "edit" %>">
    <% if (departamento != null && departamento.getClave() != null) { %>
    <input type="hidden" name="id" value="<%= departamento.getClave() %>">
    <% } %>
    <label>Nombre
      <input type="text" name="nombre" required value="<%= departamento != null && departamento.getNombre() != null ? esc(departamento.getNombre()) : "" %>">
    </label>
    <button type="submit" class="btn">Guardar</button>
  </form>
  <a class="btn" href="?action=list">Volver a la lista</a>

<% } else if ("delete".equals(action)) {
  try {
    Long id = Long.parseLong(request.getParameter("id"));
    Departamento depto = departamentoDAO.obtenerPorId(id);
    if (depto != null) {
      departamentoDAO.eliminar(depto);
      out.println("<div class='msg ok'>Departamento eliminado con éxito.</div>");
    } else {
      out.println("<div class='msg err'>Departamento no encontrado.</div>");
    }
  } catch (Exception e) {
    out.println("<div class='msg err'>" + e.getMessage() + "</div>");
  }
%>
<a class="btn" href="?action=list">Volver a la lista</a>
<% } else { %>
  <h1>Acción no reconocida</h1>
  <a class="btn" href="?action=list">Volver a la lista</a>
<% } %>
</body>
</html>