<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%
    Object statusObj = request.getAttribute("javax.servlet.error.status_code");
    int statusCode = statusObj instanceof Integer ? (Integer) statusObj : 500;
    String tipoError = (String) request.getAttribute("tipoError");
    if (tipoError == null) {
        if (statusCode == 404)      tipoError = "Pagina no encontrada";
        else if (statusCode == 403) tipoError = "Acceso denegado";
        else                        tipoError = "Error inesperado del servidor";
    }
    String mensajeError = (String) request.getAttribute("mensajeError");
    if (mensajeError == null) {
        Object msg = request.getAttribute("javax.servlet.error.message");
        mensajeError = msg == null ? "No se pudo completar la operacion." : msg.toString();
    }
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Error - SistemaInventario</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/css/style.css" rel="stylesheet">
</head>
<body class="bg-body-tertiary">
    <jsp:include page="navbar.jspf" />

    <main class="container py-5">
        <div class="row justify-content-center">
            <div class="col-lg-8">
                <div class="card shadow-sm border-0">
                    <div class="card-body text-center p-5">
                        <i class="bi bi-exclamation-octagon-fill text-danger" style="font-size:5rem;"></i>
                        <h1 class="display-5 text-danger mt-3"><%= statusCode %></h1>
                        <h3 class="h4 mb-3"><%= tipoError %></h3>
                        <p class="text-muted mb-4">
                            <i class="bi bi-info-circle me-1"></i>
                            <%= mensajeError %>
                        </p>
                        <div class="d-flex flex-wrap justify-content-center gap-2">
                            <a href="${pageContext.request.contextPath}/index.jsp" class="btn btn-primary">
                                <i class="bi bi-house-fill me-1"></i>Ir al inicio
                            </a>
                            <a href="${pageContext.request.contextPath}/productos?accion=listar" class="btn btn-outline-primary">
                                <i class="bi bi-list-ul me-1"></i>Ver productos
                            </a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </main>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
