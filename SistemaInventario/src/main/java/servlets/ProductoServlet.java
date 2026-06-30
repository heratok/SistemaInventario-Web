package servlets;

import conexion.ConexionBD;
import dao.ProductoDAO;
import interfaces.ProductoRepository;
import modelo.Producto;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.math.BigDecimal;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

/**
 * Controlador web del modulo de Productos (capa Control del patron MVC).
 * <p>
 * Reutiliza la capa de persistencia JDBC existente ({@link ProductoDAO}
 * implementando {@link ProductoRepository}) para no duplicar logica de
 * negocio ni acceso a datos. Todas las acciones CRUD del sistema se
 * enrutan a traves de este Servlet, diferenciandose por el parametro
 * <code>accion</code>.
 * </p>
 * <p>
 * Convenciones:
 * <ul>
 *   <li>GET: operaciones de consulta y visualizacion (listar, registro,
 *       editar, buscar, confirmarEliminar).</li>
 *   <li>POST: operaciones de escritura (registrar, actualizar, eliminar).</li>
 *   <li>Patron Post-Redirect-Get: los POST redirigen a un GET para evitar
 *       reenvio de formularios al refrescar la pagina.</li>
 *   <li>Mensajes flash: se almacenan en sesion y se eliminan al leerlos.</li>
 * </ul>
 * </p>
 *
 * <p>Mapeo declarado en <code>web.xml</code>:
 * <code>/productos</code> y <code>/ProductoServlet</code>.</p>
 *
 * @author SistemaInventario
 * @version 1.0.0
 */
public class ProductoServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private transient ProductoRepository repository;

    /**
     * Inicializa el Servlet instanciando la implementacion JDBC del repositorio.
     * Se usa <code>transient</code> para permitir la serializacion del Servlet
     * (cumple el contrato de {@link HttpServlet}).
     */
    @Override
    public void init() throws ServletException {
        super.init();
        this.repository = new ProductoDAO();
    }

    /**
     * Cierra la conexion JDBC al destruir el Servlet (apagado del servidor).
     */
    @Override
    public void destroy() {
        ConexionBD.cerrarConexion();
        super.destroy();
    }

    /**
     * Maneja peticiones GET: listar, mostrar formularios y consultas.
     *
     * @param request  peticion HTTP
     * @param response respuesta HTTP
     * @throws ServletException si ocurre un error de despacho
     * @throws IOException      si ocurre un error de E/S
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String accion = parametro(request, "accion", "listar");
        try {
            switch (accion) {
                case "listar":           listar(request, response);                  break;
                case "registro":         mostrarFormularioRegistro(request, response); break;
                case "editar":           mostrarFormularioEdicion(request, response); break;
                case "buscar":           buscarPorNombre(request, response);        break;
                case "confirmarEliminar": confirmarEliminacion(request, response);   break;
                default:                 listar(request, response);
            }
        } catch (Exception e) {
            manejarError(request, response, e);
        }
    }

    /**
     * Maneja peticiones POST: registrar, actualizar y eliminar.
     *
     * @param request  peticion HTTP
     * @param response respuesta HTTP
     * @throws ServletException si ocurre un error de despacho
     * @throws IOException      si ocurre un error de E/S
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        String accion = parametro(request, "accion", "");
        try {
            switch (accion) {
                case "registrar":  registrar(request, response);  break;
                case "actualizar": actualizar(request, response); break;
                case "eliminar":   eliminar(request, response);   break;
                default:
                    flashError(request, "Accion no valida.");
                    response.sendRedirect(request.getContextPath() + "/productos?accion=listar");
            }
        } catch (Exception e) {
            manejarError(request, response, e);
        }
    }

    // ===========================================================
    // Acciones GET
    // ===========================================================

    /**
     * Lista todos los productos y reenvia a la vista principal.
     */
    private void listar(HttpServletRequest request, HttpServletResponse response)
            throws Exception, ServletException, IOException {
        List<Producto> productos = repository.listarProductos();
        request.setAttribute("productos", productos);
        request.setAttribute("terminoBusqueda", "");
        request.setAttribute("origen", "listar");
        consumirFlash(request);
        request.getRequestDispatcher("/productos.jsp").forward(request, response);
    }

    /**
     * Muestra el formulario de registro de un nuevo producto.
     */
    private void mostrarFormularioRegistro(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        consumirFlash(request);
        request.getRequestDispatcher("/registro.jsp").forward(request, response);
    }

    /**
     * Carga un producto por su id y muestra el formulario de edicion precargado.
     * Si no existe, redirige al listado con un mensaje de error.
     */
    private void mostrarFormularioEdicion(HttpServletRequest request, HttpServletResponse response)
            throws Exception, IOException, ServletException {
        int id = parseEntero(request.getParameter("id"));
        Producto producto = repository.buscarProducto(id);
        if (producto == null) {
            flashError(request, "No existe un producto con ID " + id + ".");
            response.sendRedirect(request.getContextPath() + "/productos?accion=listar");
            return;
        }
        request.setAttribute("producto", producto);
        request.getRequestDispatcher("/editar.jsp").forward(request, response);
    }

    /**
     * Busca productos por coincidencia parcial de nombre y reenvia al listado.
     */
    private void buscarPorNombre(HttpServletRequest request, HttpServletResponse response)
            throws Exception, ServletException, IOException {
        String termino = parametro(request, "q", "");
        List<Producto> productos = new ArrayList<>();
        if (!termino.isEmpty()) {
            productos = repository.buscarPorNombre(termino);
        } else {
            productos = repository.listarProductos();
        }
        request.setAttribute("productos", productos);
        request.setAttribute("terminoBusqueda", termino);
        request.setAttribute("origen", "buscar");
        consumirFlash(request);
        request.getRequestDispatcher("/productos.jsp").forward(request, response);
    }

    /**
     * Muestra la vista de productos con un modal de confirmacion para eliminar.
     * La eliminacion en si se ejecuta por POST.
     */
    private void confirmarEliminacion(HttpServletRequest request, HttpServletResponse response)
            throws Exception, ServletException, IOException {
        int id = parseEntero(request.getParameter("id"));
        Producto producto = repository.buscarProducto(id);
        if (producto == null) {
            flashError(request, "No existe un producto con ID " + id + ".");
            response.sendRedirect(request.getContextPath() + "/productos?accion=listar");
            return;
        }
        List<Producto> productos = repository.listarProductos();
        request.setAttribute("productos", productos);
        request.setAttribute("productoAEliminar", producto);
        request.setAttribute("terminoBusqueda", "");
        request.setAttribute("origen", "listar");
        consumirFlash(request);
        request.getRequestDispatcher("/productos.jsp").forward(request, response);
    }

    // ===========================================================
    // Acciones POST
    // ===========================================================

    /**
     * Procesa el registro de un nuevo producto.
     * Valida campos y redirige al listado con un mensaje flash.
     */
    private void registrar(HttpServletRequest request, HttpServletResponse response)
            throws Exception, IOException, ServletException {
        try {
            Producto p = construirProductoDesdeFormulario(request, false);
            validarProducto(p);
            int id = repository.insertarProducto(p);
            flashExito(request, "Producto registrado correctamente con ID " + id + ".");
            response.sendRedirect(request.getContextPath() + "/productos?accion=listar");
        } catch (IllegalArgumentException e) {
            request.setAttribute("mensajeError", e.getMessage());
            request.setAttribute("valores", valoresFormulario(request));
            request.getRequestDispatcher("/registro.jsp").forward(request, response);
        }
    }

    /**
     * Procesa la actualizacion de un producto existente.
     */
    private void actualizar(HttpServletRequest request, HttpServletResponse response)
            throws Exception, IOException, ServletException {
        try {
            Producto p = construirProductoDesdeFormulario(request, true);
            validarProducto(p);
            boolean ok = repository.actualizarProducto(p);
            if (!ok) {
                throw new IllegalArgumentException(
                        "No se encontro el producto con ID " + p.getIdProducto() + ".");
            }
            flashExito(request, "Producto con ID " + p.getIdProducto() + " actualizado correctamente.");
            response.sendRedirect(request.getContextPath() + "/productos?accion=listar");
        } catch (IllegalArgumentException e) {
            int id = parseEntero(request.getParameter("id"));
            Producto actual = repository.buscarProducto(id);
            request.setAttribute("producto", actual != null ? actual : construirProductoDesdeFormulario(request, true));
            request.setAttribute("mensajeError", e.getMessage());
            request.getRequestDispatcher("/editar.jsp").forward(request, response);
        }
    }

    /**
     * Procesa la eliminacion definitiva de un producto por su id.
     */
    private void eliminar(HttpServletRequest request, HttpServletResponse response)
            throws Exception, IOException {
        int id = parseEntero(request.getParameter("id"));
        boolean ok = repository.eliminarProducto(id);
        if (ok) {
            flashExito(request, "Producto con ID " + id + " eliminado correctamente.");
        } else {
            flashError(request, "No se encontro el producto con ID " + id + ".");
        }
        response.sendRedirect(request.getContextPath() + "/productos?accion=listar");
    }

    // ===========================================================
    // Helpers
    // ===========================================================

    /**
     * Construye un objeto {@link Producto} a partir de los parametros del
     * formulario. Si <code>incluirId</code> es true, lee y asigna el id.
     */
    private Producto construirProductoDesdeFormulario(HttpServletRequest request, boolean incluirId) {
        String nombre      = parametro(request, "nombre", "").trim();
        String descripcion = parametro(request, "descripcion", "").trim();
        String precioStr   = parametro(request, "precio", "0").trim().replace(",", ".");
        String stockStr    = parametro(request, "stock", "0").trim();

        BigDecimal precio = new BigDecimal(precioStr.isEmpty() ? "0" : precioStr);
        int stock = stockStr.isEmpty() ? 0 : Integer.parseInt(stockStr);

        if (incluirId) {
            int id = parseEntero(request.getParameter("id"));
            return new Producto(id, nombre, descripcion, precio, stock);
        }
        return new Producto(nombre, descripcion, precio, stock);
    }

    /**
     * Valida las reglas de negocio sobre un Producto.
     * Lanza {@link IllegalArgumentException} con mensaje legible si algo falla.
     */
    private void validarProducto(Producto p) {
        if (p.getNombre() == null || p.getNombre().isBlank()) {
            throw new IllegalArgumentException("El nombre del producto es obligatorio.");
        }
        if (p.getDescripcion() == null || p.getDescripcion().isBlank()) {
            throw new IllegalArgumentException("La descripcion del producto es obligatoria.");
        }
        if (p.getPrecio() == null || p.getPrecio().signum() <= 0) {
            throw new IllegalArgumentException("El precio debe ser mayor que cero.");
        }
        if (p.getStock() < 0) {
            throw new IllegalArgumentException("El stock debe ser mayor o igual a cero.");
        }
        if (p.getNombre().length() > 100) {
            throw new IllegalArgumentException("El nombre no puede superar los 100 caracteres.");
        }
        if (p.getDescripcion().length() > 255) {
            throw new IllegalArgumentException("La descripcion no puede superar los 255 caracteres.");
        }
    }

    /**
     * Lee un parametro del request devolviendo un valor por defecto si es null.
     */
    private String parametro(HttpServletRequest request, String nombre, String porDefecto) {
        String v = request.getParameter(nombre);
        return v == null ? porDefecto : v;
    }

    /**
     * Parsea un entero de un parametro, devolviendo 0 si es null o no numerico.
     */
    private int parseEntero(String valor) {
        if (valor == null || valor.isBlank()) return 0;
        try {
            return Integer.parseInt(valor.trim());
        } catch (NumberFormatException e) {
            return 0;
        }
    }

    /**
     * Captura los valores del formulario para repoblar el JSP en caso de error.
     */
    private Producto valoresFormulario(HttpServletRequest request) {
        String nombre      = parametro(request, "nombre", "");
        String descripcion = parametro(request, "descripcion", "");
        String precioStr   = parametro(request, "precio", "0").replace(",", ".");
        String stockStr    = parametro(request, "stock", "0");
        BigDecimal precio;
        int stock;
        try {
            precio = new BigDecimal(precioStr);
        } catch (NumberFormatException e) {
            precio = BigDecimal.ZERO;
        }
        try {
            stock = Integer.parseInt(stockStr);
        } catch (NumberFormatException e) {
            stock = 0;
        }
        return new Producto(nombre, descripcion, precio, stock);
    }

    /**
     * Almacena un mensaje de exito en sesion (mensaje flash).
     */
    private void flashExito(HttpServletRequest request, String mensaje) {
        getOrCreateSession(request).setAttribute("flashExito", mensaje);
    }

    /**
     * Almacena un mensaje de error en sesion (mensaje flash).
     */
    private void flashError(HttpServletRequest request, String mensaje) {
        getOrCreateSession(request).setAttribute("flashError", mensaje);
    }

    /**
     * Recupera los mensajes flash y los expone como atributos de request,
     * eliminandolos de la sesion para que no se vuelvan a mostrar.
     */
    private void consumirFlash(HttpServletRequest request) {
        HttpSession sesion = request.getSession(false);
        if (sesion == null) return;
        Object exito = sesion.getAttribute("flashExito");
        Object error = sesion.getAttribute("flashError");
        if (exito != null) {
            request.setAttribute("mensajeExito", exito);
            sesion.removeAttribute("flashExito");
        }
        if (error != null) {
            request.setAttribute("mensajeError", error);
            sesion.removeAttribute("flashError");
        }
    }

    /**
     * Devuelve la sesion actual o crea una nueva sin contenido.
     */
    private HttpSession getOrCreateSession(HttpServletRequest request) {
        HttpSession sesion = request.getSession(false);
        return sesion != null ? sesion : request.getSession(true);
    }

    /**
     * Redirige a la pagina de error amigable ante una excepcion no controlada.
     */
    private void manejarError(HttpServletRequest request, HttpServletResponse response, Throwable t)
            throws ServletException, IOException {
        String detalle = t.getMessage() == null ? t.getClass().getSimpleName() : t.getMessage();
        Throwable causa = t.getCause();
        while (causa != null) {
            detalle += " | Causa: " + (causa.getMessage() == null ? causa.getClass().getSimpleName() : causa.getMessage());
            causa = causa.getCause();
        }
        request.setAttribute("mensajeError", detalle);
        request.setAttribute("tipoError", t instanceof SQLException ? "Error de base de datos" : "Error inesperado");
        request.getRequestDispatcher("/error.jsp").forward(request, response);
    }
}
