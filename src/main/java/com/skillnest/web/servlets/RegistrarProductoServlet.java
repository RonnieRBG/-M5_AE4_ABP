package com.skillnest.web.servlets;


import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

import com.skillnest.web.models.Producto;
import com.skillnest.web.DAO.ProductoDAO;
import com.skillnest.web.DAO.ProductoDAOImpl;

/**
 * Servlet implementation class prueba
 */
@WebServlet("/RegistrarProductoServlet")
public class RegistrarProductoServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       	
    /**
     * @see HttpServlet#HttpServlet()
     */
    public RegistrarProductoServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		 request.getRequestDispatcher("registrarProducto.jsp").forward(request, response);
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
  // Obtener parámetros del formulario
		System.out.println(">>> Ejecutando doPost de RegistrarProducto");
    	//Desde el jsp se recibe el precio como un Striung
    	String precioTexto = request.getParameter("precio");
    	    	
        String nombre = request.getParameter("nombre");
        int precio = Integer.parseInt(precioTexto);
        String descripcion = request.getParameter("descripcion");

        // Crear el DTO
        Producto producto = new Producto();
        producto.setNombre(nombre);
        producto.setPrecio(precio);
        producto.setDescripcion(descripcion);

        // Llamar al DAO
        ProductoDAO dao = new ProductoDAOImpl();
        dao.crear(producto);
       // System.out.println("Total BD (DAO) = " + dao.obtenerTodos().size());
        // Redirigir o reenviar
        
        response.sendRedirect("ListaProductosServlet");
       //List<Producto> productos = dao.obtenerTodos();

       // request.setAttribute("productos", productos);
      //  request.getRequestDispatcher("productos.jsp").forward(request, response);
        //response.sendRedirect("productos.jsp");
		
	}

}
