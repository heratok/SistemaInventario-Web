<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Productos - SistemaInventario</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/css/style.css" rel="stylesheet">
</head>
<body class="bg-body-tertiary">
    <jsp:include page="navbar.jspf" />

    <main class="container py-4">
        <div class="d-flex flex-wrap align-items-center justify-content-between mb-4">
            <div>
                <h1 class="h3 mb-1 text-secondary">
                    <i class="bi bi-list-ul me-2"></i>Listado de Productos
                </h1>
                <p class="text-muted small mb-0">
                    Gestion completa del inventario (CRUD)
                </p>
            </div>
            <a href="${pageContext.request.contextPath}/productos?accion=registro"
               class="btn btn-primary">
                <i class="bi bi-plus-circle-fill me-1"></i>Nuevo Producto
            </a>
        </div>

        <c:if test="${not empty mensajeExito}">
            <div class="alert alert-success alert-dismissible fade show shadow-sm" role="alert">
                <i class="bi bi-check-circle-fill me-2"></i>${mensajeExito}
                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Cerrar"></button>
            </div>
        </c:if>
        <c:if test="${not empty mensajeError}">
            <div class="alert alert-danger alert-dismissible fade show shadow-sm" role="alert">
                <i class="bi bi-exclamation-triangle-fill me-2"></i>${mensajeError}
                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Cerrar"></button>
            </div>
        </c:if>

        <div class="card shadow-sm border-0 mb-4">
            <div class="card-body">
                <form action="${pageContext.request.contextPath}/productos" method="get" class="row g-2">
                    <input type="hidden" name="accion" value="buscar">
                    <div class="col-md-10">
                        <label for="q" class="visually-hidden">Buscar</label>
                        <div class="input-group">
                            <span class="input-group-text bg-white">
                                <i class="bi bi-search"></i>
                            </span>
                            <input type="text" id="q" name="q" class="form-control"
                                   placeholder="Buscar productos por nombre..."
                                   value="${terminoBusqueda}">
                        </div>
                    </div>
                    <div class="col-md-2 d-grid">
                        <button type="submit" class="btn btn-primary">
                            <i class="bi bi-search me-1"></i>Buscar
                        </button>
                    </div>
                </form>
            </div>
        </div>

        <div class="card shadow-sm border-0">
            <div class="card-header bg-white d-flex justify-content-between align-items-center">
                <span class="fw-semibold">
                    <i class="bi bi-collection me-1"></i>Productos registrados
                </span>
                <span class="badge bg-primary rounded-pill">${productos.size()}</span>
            </div>
            <div class="table-responsive">
                <table class="table table-striped table-hover align-middle mb-0">
                    <thead class="table-dark">
                        <tr>
                            <th scope="col" class="text-center" style="width:80px;">ID</th>
                            <th scope="col">Nombre</th>
                            <th scope="col">Descripcion</th>
                            <th scope="col" class="text-end" style="width:130px;">Precio</th>
                            <th scope="col" class="text-center" style="width:100px;">Stock</th>
                            <th scope="col" class="text-center" style="width:200px;">Acciones</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:choose>
                            <c:when test="${empty productos}">
                                <tr>
                                    <td colspan="6" class="text-center py-5 text-muted">
                                        <i class="bi bi-inbox display-4 d-block mb-2"></i>
                                        <c:choose>
                                            <c:when test="${not empty terminoBusqueda}">
                                                No se encontraron productos que contengan
                                                <strong>"${terminoBusqueda}"</strong>.
                                            </c:when>
                                            <c:otherwise>
                                                Aun no hay productos registrados.
                                                <a href="${pageContext.request.contextPath}/productos?accion=registro">
                                                    Registrar el primero
                                                </a>.
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                </tr>
                            </c:when>
                            <c:otherwise>
                                <c:forEach var="p" items="${productos}">
                                    <tr>
                                        <td class="text-center fw-semibold">${p.idProducto}</td>
                                        <td>${p.nombre}</td>
                                        <td class="text-muted small">${p.descripcion}</td>
                                        <td class="text-end fw-semibold">
                                            $<fmt:formatNumber value="${p.precio}" pattern="#,##0.00"/>
                                        </td>
                                        <td class="text-center">
                                            <span class="badge ${p.stock > 0 ? 'bg-success' : 'bg-secondary'}">
                                                ${p.stock}
                                            </span>
                                        </td>
                                        <td class="text-center">
                                            <a href="${pageContext.request.contextPath}/productos?accion=editar&id=${p.idProducto}"
                                               class="btn btn-sm btn-warning text-white" title="Editar">
                                                <i class="bi bi-pencil-square"></i>
                                            </a>
                                            <button type="button" class="btn btn-sm btn-danger"
                                                    title="Eliminar"
                                                    data-bs-toggle="modal"
                                                    data-bs-target="#modalEliminar"
                                                    data-id="${p.idProducto}"
                                                    data-nombre="${p.nombre}">
                                                <i class="bi bi-trash3-fill"></i>
                                            </button>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </c:otherwise>
                        </c:choose>
                    </tbody>
                </table>
            </div>
        </div>

        <p class="text-muted small mt-3 mb-0">
            <i class="bi bi-info-circle me-1"></i>
            <c:choose>
                <c:when test="${origen == 'buscar'}">
                    Resultados de busqueda para: <strong>${terminoBusqueda}</strong>
                    - <a href="${pageContext.request.contextPath}/productos?accion=listar">ver todos</a>
                </c:when>
                <c:otherwise>
                    Mostrando todos los productos registrados.
                </c:otherwise>
            </c:choose>
        </p>
    </main>

    <div class="modal fade" id="modalEliminar" tabindex="-1" aria-labelledby="modalEliminarLabel" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content">
                <div class="modal-header bg-danger text-white">
                    <h5 class="modal-title" id="modalEliminarLabel">
                        <i class="bi bi-exclamation-triangle-fill me-2"></i>Confirmar eliminacion
                    </h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Cerrar"></button>
                </div>
                <div class="modal-body">
                    <p class="mb-0">
                        Esta a punto de eliminar el producto
                        <strong id="nombreProducto"></strong>
                        (ID <strong id="idProducto"></strong>).
                    </p>
                    <p class="text-danger small mb-0 mt-2">
                        <i class="bi bi-info-circle me-1"></i>Esta accion no se puede deshacer.
                    </p>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">
                        <i class="bi bi-x-lg me-1"></i>Cancelar
                    </button>
                    <form id="formEliminar" action="${pageContext.request.contextPath}/productos" method="post" class="d-inline">
                        <input type="hidden" name="accion" value="eliminar">
                        <input type="hidden" name="id" id="idProductoInput" value="">
                        <button type="submit" class="btn btn-danger">
                            <i class="bi bi-trash3-fill me-1"></i>Eliminar definitivamente
                        </button>
                    </form>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        (function () {
            const modal = document.getElementById('modalEliminar');
            if (!modal) return;
            modal.addEventListener('show.bs.modal', function (event) {
                const boton = event.relatedTarget;
                const id = boton.getAttribute('data-id');
                const nombre = boton.getAttribute('data-nombre');
                document.getElementById('idProducto').textContent = id;
                document.getElementById('idProductoInput').value = id;
                document.getElementById('nombreProducto').textContent = nombre;
            });
        })();
    </script>
</body>
</html>
