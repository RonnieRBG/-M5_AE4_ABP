package com.skillnest.web.servlets;


import java.io.IOException;

import com.skillnest.web.DAO.ProductoDAO;
import com.skillnest.web.DAO.ProductoDAOImpl;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class EliminarProductoServlet
 */
@WebServlet("/EliminarProductoServlet")
public class EliminarProductoServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public EliminarProductoServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	
	 
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		
	}

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
	    // Obtener ID desde el formulario
        String idTexto = request.getParameter("id");
        int id = Integer.parseInt(idTexto);

        // Ejecutar en el DAO
        ProductoDAO dao = new ProductoDAOImpl();
        dao.eliminar(id);

        // Redireccionar nuevamente al listado
        response.sendRedirect("ListaProductosServlet");
    }
	

}
