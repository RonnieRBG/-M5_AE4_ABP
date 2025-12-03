<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Menú de Gestión</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background-color: #f8f9fa; /* Fondo gris suave igual que la lista */
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        .main-container {
            max-width: 900px;
            margin-top: 80px;
        }
        .card {
            border: none;
            transition: transform 0.2s; /* Efecto al pasar el mouse */
        }
        .card:hover {
            transform: translateY(-5px); /* Se levanta un poco al pasar el mouse */
        }
        .card-header-custom {
            font-size: 3rem;
            background: transparent;
            border: none;
            padding-bottom: 0;
        }
    </style>
</head>
<body>

<div class="container main-container">
    
    <div class="text-center mb-5">
        <h1 class="display-5 fw-bold text-primary">🍎 Gestión de Frutas</h1>
        <p class="lead text-muted">Selecciona una operación para continuar</p>
    </div>

    <div class="row g-4 justify-content-center">

        <div class="col-md-4">
            <div class="card h-100 shadow-sm text-center p-3">
                <div class="card-header-custom">➕</div>
                <div class="card-body">
                    <h4 class="card-title">Registrar</h4>
                    <p class="card-text text-muted">Agrega una nueva fruta al inventario con su precio y color.</p>
                </div>
                <div class="card-footer bg-white border-0">
                    <form action="RegistrarProducto" method="get">
                        <button type="submit" class="btn btn-success w-100 py-2">
                            Ir a Registro
                        </button>
                    </form>
                </div>
            </div>
        </div>

        <div class="col-md-4">
            <div class="card h-100 shadow-sm text-center p-3">
                <div class="card-header-custom">📋</div>
                <div class="card-body">
                    <h4 class="card-title">Listar Todo</h4>
                    <p class="card-text text-muted">Visualiza todas las frutas registradas en una tabla.</p>
                </div>
                <div class="card-footer bg-white border-0">
                    <form action="ListaProductosServlet" method="get">
                        <button type="submit" class="btn btn-primary w-100 py-2">
                            Ver Listado
                        </button>
                    </form>
                </div>
            </div>
        </div>

        <div class="col-md-4">
            <div class="card h-100 shadow-sm text-center p-3">
                <div class="card-header-custom">🗑️</div>
                <div class="card-body">
                    <h4 class="card-title">Eliminar</h4>
                    <p class="card-text text-muted small">
                        Para eliminar, primero debes acceder al listado y seleccionar la fruta.
                    </p>
                </div>
                <div class="card-footer bg-white border-0">
                    <form action="ListaProductosServlet" method="get">
                        <button type="submit" class="btn btn-outline-danger w-100 py-2">
                            Ir a Eliminar
                        </button>
                    </form>
                </div>
            </div>
        </div>

    </div>

    <div class="text-center mt-5 text-muted small">
        Sistema de Inventario v1.0 &bull; Java JSP
    </div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>