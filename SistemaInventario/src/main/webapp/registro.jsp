<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Registrar Producto - SistemaInventario</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/css/style.css" rel="stylesheet">
</head>
<body class="bg-body-tertiary">
    <jsp:include page="navbar.jspf" />

    <main class="container py-4">
        <nav aria-label="breadcrumb" class="mb-3">
            <ol class="breadcrumb mb-0 small">
                <li class="breadcrumb-item">
                    <a href="${pageContext.request.contextPath}/index.jsp">Inicio</a>
                </li>
                <li class="breadcrumb-item">
                    <a href="${pageContext.request.contextPath}/productos?accion=listar">Productos</a>
                </li>
                <li class="breadcrumb-item active" aria-current="page">Registrar</li>
            </ol>
        </nav>

        <div class="row justify-content-center">
            <div class="col-lg-8">
                <div class="card shadow-sm border-0">
                    <div class="card-header bg-primary text-white">
                        <h4 class="mb-0">
                            <i class="bi bi-plus-circle-fill me-2"></i>Registrar nuevo producto
                        </h4>
                    </div>
                    <div class="card-body">
                        <c:if test="${not empty mensajeError}">
                            <div class="alert alert-danger d-flex align-items-center" role="alert">
                                <i class="bi bi-exclamation-triangle-fill me-2"></i>
                                <div>${mensajeError}</div>
                            </div>
                        </c:if>

                        <form action="${pageContext.request.contextPath}/productos" method="post"
                              novalidate class="needs-validation">
                            <input type="hidden" name="accion" value="registrar">

                            <div class="mb-3">
                                <label for="nombre" class="form-label fw-semibold">
                                    Nombre <span class="text-danger">*</span>
                                </label>
                                <div class="input-group">
                                    <span class="input-group-text"><i class="bi bi-tag-fill"></i></span>
                                    <input type="text" id="nombre" name="nombre" maxlength="100" required
                                           class="form-control ${not empty mensajeError and empty valores.nombre ? 'is-invalid' : ''}"
                                           placeholder="Ej. Laptop Lenovo IdeaPad 3"
                                           value="${valores.nombre}">
                                </div>
                                <div class="form-text">Obligatorio. Maximo 100 caracteres.</div>
                            </div>

                            <div class="mb-3">
                                <label for="descripcion" class="form-label fw-semibold">
                                    Descripcion <span class="text-danger">*</span>
                                </label>
                                <div class="input-group">
                                    <span class="input-group-text"><i class="bi bi-text-paragraph"></i></span>
                                    <textarea id="descripcion" name="descripcion" maxlength="255" required rows="3"
                                              class="form-control ${not empty mensajeError and empty valores.descripcion ? 'is-invalid' : ''}"
                                              placeholder="Descripcion breve del producto">${valores.descripcion}</textarea>
                                </div>
                                <div class="form-text">Obligatorio. Maximo 255 caracteres.</div>
                            </div>

                            <div class="row g-3">
                                <div class="col-md-6">
                                    <label for="precio" class="form-label fw-semibold">
                                        Precio (COP) <span class="text-danger">*</span>
                                    </label>
                                    <div class="input-group">
                                        <span class="input-group-text">$</span>
                                        <input type="number" id="precio" name="precio" min="0.01" step="0.01" required
                                               class="form-control ${not empty mensajeError ? 'is-invalid' : ''}"
                                               placeholder="199.99"
                                               value="${valores.precio}">
                                    </div>
                                    <div class="form-text">Obligatorio. Mayor que cero.</div>
                                </div>
                                <div class="col-md-6">
                                    <label for="stock" class="form-label fw-semibold">
                                        Stock <span class="text-danger">*</span>
                                    </label>
                                    <div class="input-group">
                                        <span class="input-group-text"><i class="bi bi-boxes"></i></span>
                                        <input type="number" id="stock" name="stock" min="0" step="1" required
                                               class="form-control ${not empty mensajeError ? 'is-invalid' : ''}"
                                               placeholder="0"
                                               value="${valores.stock}">
                                    </div>
                                    <div class="form-text">Obligatorio. Mayor o igual a cero.</div>
                                </div>
                            </div>

                            <hr class="my-4">

                            <div class="d-flex flex-wrap justify-content-end gap-2">
                                <a href="${pageContext.request.contextPath}/productos?accion=listar"
                                   class="btn btn-secondary">
                                    <i class="bi bi-x-lg me-1"></i>Cancelar
                                </a>
                                <button type="submit" class="btn btn-primary">
                                    <i class="bi bi-save-fill me-1"></i>Guardar producto
                                </button>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </main>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
