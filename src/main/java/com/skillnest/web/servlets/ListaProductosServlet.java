package com.skillnest.web.servlets;


import java.io.IOException;
import java.util.List;

import com.skillnest.web.models.Producto;
import com.skillnest.web.DAO.ProductoDAO;
import com.skillnest.web.DAO.ProductoDAOImpl;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/ListaProductosServlet")
public class ListaProductosServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        ProductoDAO dao = new ProductoDAOImpl();
        List<Producto> lista = dao.obtenerTodos();

        // Pasamos la lista como atributo a la JSP
        request.setAttribute("productos", lista);
        request.getRequestDispatcher("productos.jsp").forward(request, response);
    }
}