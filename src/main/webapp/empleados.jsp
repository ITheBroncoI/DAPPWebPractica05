<%@ page import="model.Empleado" %>
<%@ page import="model.Departamento" %>
<%@ page import="dao.GenericDAO" %>
<%@ page import="dao.impl.EmpleadoDAOImpl" %>
<%@ page import="dao.impl.DepartamentoDAOImpl" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.Optional" %>

<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%!
private String esc(String s){
    if (s == null) return "";
    return s.replace("&","&amp;").replace("<","&lt;").replace(">","&gt;").replace("\"","&quot;").replace("'","&#x27;");
}
%>
<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="utf-8">
<title>Gestión de Empleados</title>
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
    request.setCharacterEncoding("UTF-8");
    String action = request.getParameter("action");
    if (action == null) action = "list";

    GenericDAO<Empleado> empleadoDAO = new EmpleadoDAOImpl();
    GenericDAO<Departamento> departamentoDAO = new DepartamentoDAOImpl();
%>

<% if ("list".equals(action)) { %>
    <h1>Lista de Empleados</h1>
    <a class="btn" href="?action=add">Agregar Empleado</a>
    <a class="btn" href="index.jsp">Volver al menú</a>
    <table>
        <tr><th>ID</th><th>Nombre</th><th>Dirección</th><th>Teléfono</th><th>Departamento</th><th>Acciones</th></tr>
        <%
          List<Empleado> empleados = empleadoDAO.obtenerTodos();
          for (Empleado emp : empleados) {
        %>
        <tr>
            <td><%= emp.getClave() %></td>
            <td><%= esc(emp.getNombre()) %></td>
            <td><%= esc(emp.getDireccion()) %></td>
            <td><%= esc(emp.getTelefono()) %></td>
            <td><%= emp.getDepartamento() != null ? esc(emp.getDepartamento().getNombre()) : "Sin Departamento" %></td>
            <td>
                <a class="btn" href="?action=edit&id=<%= emp.getClave() %>">Editar</a>
                <form method="post" action="?action=delete" style="display:inline;" onsubmit="return confirm('¿Eliminar a <%= esc(emp.getNombre()) %>?');">
                    <input type="hidden" name="id" value="<%= emp.getClave() %>">
                    <button type="submit" class="btn">Eliminar</button>
                </form>
            </td>
        </tr>
        <% } %>
    </table>

<% } else if ("add".equals(action) || "edit".equals(action)) { %>
    <h1><%= "add".equals(action) ? "Agregar" : "Editar" %> Empleado</h1>
    <%
      Empleado empleado = null;
      List<Departamento> departamentos = departamentoDAO.obtenerTodos();
      String msg = "";
  
      if ("edit".equals(action)) {
        try {
          Long id = Long.parseLong(request.getParameter("id"));
          empleado = empleadoDAO.obtenerPorId(id);
          if (empleado == null) {
            msg = "<div class='msg err'>Empleado no encontrado.</div>";
          }
        } catch (Exception e) {
          msg = "<div class='msg err'>ID de empleado inválido.</div>";
        }
      }
  
      if ("POST".equalsIgnoreCase(request.getMethod())) {
        try {
          String nombre = request.getParameter("nombre").trim();
          String direccion = request.getParameter("direccion").trim();
          String telefono = request.getParameter("telefono").trim();
          Long deptoId = Long.parseLong(request.getParameter("departamentoId"));
  
          Departamento departamento = departamentoDAO.obtenerPorId(deptoId);
          
          if (empleado == null) {
              empleado = new Empleado();
          }
  
          empleado.setNombre(nombre);
          empleado.setDireccion(direccion);
          empleado.setTelefono(telefono);
          empleado.setDepartamento(departamento);
  
          empleadoDAO.guardar(empleado);
          msg = "<div class='msg ok'>Empleado guardado con éxito.</div>";
          empleado = new Empleado();
        } catch (Exception e) {
          msg = "<div class='msg err'>Error al guardar: " + e.getMessage() + "</div>";
        }
      }
    %>
    <%= msg %>
    <form method="post">
        <input type="hidden" name="action" value="<%= "add".equals(action) ? "add" : "edit" %>">
        <% if (empleado != null && empleado.getClave() != null) { %>
        <input type="hidden" name="id" value="<%= empleado.getClave() %>">
        <% } %>
        <label>Nombre
            <input type="text" name="nombre" required value="<%= empleado != null && empleado.getNombre() != null ? esc(empleado.getNombre()) : "" %>">
        </label>
        <label>Dirección
            <input type="text" name="direccion" required value="<%= empleado != null && empleado.getDireccion() != null ? esc(empleado.getDireccion()) : "" %>">
        </label>
        <label>Teléfono
            <input type="text" name="telefono" required value="<%= empleado != null && empleado.getTelefono() != null ? esc(empleado.getTelefono()) : "" %>">
        </label>
        <label>Departamento
            <select name="departamentoId" required>
                <% for (Departamento depto : departamentos) { %>
                <option value="<%= depto.getClave() %>" <%= (empleado != null && empleado.getDepartamento() != null && empleado.getDepartamento().getClave().equals(depto.getClave())) ? "selected" : "" %>><%= esc(depto.getNombre()) %></option>
                <% } %>
            </select>
        </label>
        <button type="submit" class="btn">Guardar</button>
    </form>
    <a class="btn" href="?action=list">Volver a la lista</a>
    
<% } else if ("delete".equals(action)) {
    try {
      Long id = Long.parseLong(request.getParameter("id"));
      Empleado emp = empleadoDAO.obtenerPorId(id);
      if (emp != null) {
        empleadoDAO.eliminar(emp);
        out.println("<div class='msg ok'>Empleado eliminado con éxito.</div>");
      } else {
        out.println("<div class='msg err'>Empleado no encontrado.</div>");
      }
    } catch (Exception e) {
      out.println("<div class='msg err'>Error al eliminar: " + e.getMessage() + "</div>");
    }
%>
<a class="btn" href="?action=list">Volver a la lista</a>
<% } else { %>
    <h1>Acción no reconocida</h1>
    <a class="btn" href="?action=list">Volver a la lista</a>
<% } %>
</body>
</html>