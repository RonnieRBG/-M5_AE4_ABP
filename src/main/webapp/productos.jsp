<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.skillnest.web.models.Producto" %>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Inventario de Frutas</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background-color: #f8f9fa; }
        .table-container { background-color: white; border-radius: 10px; padding: 20px; box-shadow: 0 4px 6px rgba(0,0,0,0.1); }
    </style>
</head>
<body>

<div class="container mt-5">
    
    <div class="row mb-4 align-items-center">
        <div class="col">
            <h2 class="text-primary">🍎 Gestión de Productos</h2>
            <p class="text-muted">Lista actual de productos en inventario</p>
        </div>
        <div class="col-auto">
            <form action="RegistrarProductoServlet" method="get">
                <button type="submit" class="btn btn-success btn-lg shadow">
                    ➕ Nuevo Producto
                </button>
            </form>
        </div>
    </div>

    <div class="table-container">
        <%
            List<Producto> productos = (List<Producto>) request.getAttribute("productos");
        %>

        <table class="table table-hover align-middle">
          <thead class="table-dark">
              <tr>
                <th scope="col">ID</th>
                <th scope="col">Fruta</th>
                <th scope="col">Precio ($)</th>
                <th scope="col">Color / Descripción</th>
                <th scope="col" class="text-center">Acciones</th>
              </tr>
          </thead>
          <tbody>
            <%
                if (productos != null && !productos.isEmpty()) {
                    for (Producto u : productos) {
            %>
              <tr>
                <td class="fw-bold text-muted">#<%= u.getId() %></td>
                <td class="fw-bold"><%= u.getNombre() %></td>
                <td class="text-success">$<%= u.getPrecio() %></td>
                <td>
                    <span class="badge bg-secondary"><%= u.getDescripcion() %></span>
                </td>
                <td class="text-center">
                    <form action="EliminarProductoServlet" method="post" onsubmit="return confirm('¿Estás seguro de querer eliminar esta fruta?');">
                        <input type="hidden" name="id" value="<%= u.getId() %>">
                        <button type="submit" class="btn btn-outline-danger btn-sm">
                            🗑️ Eliminar
                        </button>
                    </form>
                </td>
              </tr>
            <%
                    }
                } else {
            %>
              <tr>
                <td colspan="5" class="text-center py-4">
                    <div class="alert alert-warning m-0">
                        ⚠️ No hay frutas registradas en el sistema. ¡Agrega la primera!
                    </div>
                </td>
              </tr>
            <%
                }
            %>
          </tbody>
        </table>
    </div>

    <div class="text-center mt-4">
        <a href="MenuServlet" class="text-decoration-none text-secondary">
            &larr; Volver al Menú Principal
        </a>
    </div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html></html>