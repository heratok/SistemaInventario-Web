<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>SistemaInventario - Inicio</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/css/style.css" rel="stylesheet">
</head>
<body class="bg-body-tertiary">
    <jsp:include page="navbar.jspf" />

    <header class="hero-section text-white py-5 mb-5">
        <div class="container py-4">
            <div class="row align-items-center">
                <div class="col-lg-8">
                    <h1 class="display-5 fw-bold mb-3">
                        <i class="bi bi-box-seam-fill me-2"></i>Sistema de Inventario
                    </h1>
                    <p class="lead mb-4">
                        Gestion de Pedidos, Ventas e Inventario. Aplicacion web Java
                        construida con <strong>Servlets + JSP + JDBC + MySQL</strong>
                        bajo el patron <strong>MVC</strong>.
                    </p>
                    <div class="d-flex flex-wrap gap-2">
                        <a href="${pageContext.request.contextPath}/productos?accion=listar"
                           class="btn btn-light btn-lg shadow-sm">
                            <i class="bi bi-list-ul me-2"></i>Ver Productos
                        </a>
                        <a href="${pageContext.request.contextPath}/productos?accion=registro"
                           class="btn btn-outline-light btn-lg">
                            <i class="bi bi-plus-circle-fill me-2"></i>Registrar Producto
                        </a>
                    </div>
                </div>
                <div class="col-lg-4 text-center d-none d-lg-block">
                    <i class="bi bi-boxes hero-icon"></i>
                </div>
            </div>
        </div>
    </header>

    <main class="container pb-5">
        <h2 class="h4 mb-4 text-secondary">
            <i class="bi bi-grid-fill me-2"></i>Modulos del sistema
        </h2>
        <div class="row g-4">
            <div class="col-md-6 col-lg-3">
                <div class="card h-100 shadow-sm border-0 card-hover">
                    <div class="card-body text-center">
                        <i class="bi bi-plus-square-fill text-primary display-5 mb-3 d-block"></i>
                        <h5 class="card-title">Registrar</h5>
                        <p class="card-text text-muted small">
                            Crea un nuevo producto en la base de datos MySQL.
                        </p>
                        <a href="${pageContext.request.contextPath}/productos?accion=registro"
                           class="btn btn-primary btn-sm">
                            Ir <i class="bi bi-arrow-right"></i>
                        </a>
                    </div>
                </div>
            </div>
            <div class="col-md-6 col-lg-3">
                <div class="card h-100 shadow-sm border-0 card-hover">
                    <div class="card-body text-center">
                        <i class="bi bi-search text-success display-5 mb-3 d-block"></i>
                        <h5 class="card-title">Consultar</h5>
                        <p class="card-text text-muted small">
                            Lista, busca por nombre o consulta por identificador.
                        </p>
                        <a href="${pageContext.request.contextPath}/productos?accion=listar"
                           class="btn btn-success btn-sm">
                            Ir <i class="bi bi-arrow-right"></i>
                        </a>
                    </div>
                </div>
            </div>
            <div class="col-md-6 col-lg-3">
                <div class="card h-100 shadow-sm border-0 card-hover">
                    <div class="card-body text-center">
                        <i class="bi bi-pencil-square text-warning display-5 mb-3 d-block"></i>
                        <h5 class="card-title">Actualizar</h5>
                        <p class="card-text text-muted small">
                            Modifica nombre, descripcion, precio o stock de un producto.
                        </p>
                        <a href="${pageContext.request.contextPath}/productos?accion=listar"
                           class="btn btn-warning btn-sm text-white">
                            Ir <i class="bi bi-arrow-right"></i>
                        </a>
                    </div>
                </div>
            </div>
            <div class="col-md-6 col-lg-3">
                <div class="card h-100 shadow-sm border-0 card-hover">
                    <div class="card-body text-center">
                        <i class="bi bi-trash3-fill text-danger display-5 mb-3 d-block"></i>
                        <h5 class="card-title">Eliminar</h5>
                        <p class="card-text text-muted small">
                            Quita productos del inventario con confirmacion previa.
                        </p>
                        <a href="${pageContext.request.contextPath}/productos?accion=listar"
                           class="btn btn-danger btn-sm">
                            Ir <i class="bi bi-arrow-right"></i>
                        </a>
                    </div>
                </div>
            </div>
        </div>

        <section class="row mt-5 g-4">
            <div class="col-md-6">
                <div class="card border-0 shadow-sm">
                    <div class="card-body">
                        <h5 class="card-title">
                            <i class="bi bi-diagram-3-fill text-info me-2"></i>Arquitectura MVC
                        </h5>
                        <ul class="mb-0 small">
                            <li><strong>Modelo:</strong> clases <code>modelo.Producto</code> y <code>conexion.ConexionBD</code>.</li>
                            <li><strong>Vista:</strong> JSPs en <code>webapp/</code> + Bootstrap 5.</li>
                            <li><strong>Controlador:</strong> <code>servlets.ProductoServlet</code> + DAO + interface.</li>
                        </ul>
                    </div>
                </div>
            </div>
            <div class="col-md-6">
                <div class="card border-0 shadow-sm">
                    <div class="card-body">
                        <h5 class="card-title">
                            <i class="bi bi-shield-check text-success me-2"></i>Calidad de codigo
                        </h5>
                        <ul class="mb-0 small">
                            <li><code>PreparedStatement</code> en todas las consultas.</li>
                            <li>Try-with-resources para JDBC.</li>
                            <li>DAO Pattern + inversion de dependencias (DIP).</li>
                            <li>Validaciones de entrada y manejo de errores amigable.</li>
                        </ul>
                    </div>
                </div>
            </div>
        </section>
    </main>

    <footer class="bg-dark text-white-50 py-3 mt-5">
        <div class="container text-center small">
            <i class="bi bi-c-circle me-1"></i>2026 - SistemaInventario | SENA - Java Full Stack
        </div>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
