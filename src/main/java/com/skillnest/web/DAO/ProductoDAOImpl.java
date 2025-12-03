package com.skillnest.web.DAO;

import java.security.interfaces.RSAKey;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.skillnest.web.models.Producto;
import com.skillnest.web.util.ConexionDB;

public class ProductoDAOImpl implements ProductoDAO {
	
	private Connection conn;

    public ProductoDAOImpl() {
        conn = ConexionDB.getInstancia().getConexion();
    }
    
    @Override
    public void crear(Producto producto){
        String sql = "INSERT INTO productos (nombre, precio, descripcion) VALUES (?, ?, ?)";
        // se agrega este print para comprobar la insercion
        System.out.println("Preparando inserción en BD...");
        try {
            //Connection conn = ConexionDB.getInstancia().getConexion();
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, producto.getNombre());
            ps.setInt(2, producto.getPrecio());
            ps.setString(3, producto.getDescripcion());
           // ps.executeUpdate();
            
            //si la insercion se realiza bien deberia imprimir el numero de filas inser
            int filas = ps.executeUpdate();
            System.out.println("Filas insertadas = " + filas);
            ps.close();
          
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
    
    
    @Override
	public List<Producto> obtenerTodos() {
    	 List<Producto> lista = new ArrayList<>();
    	 
    	 try { 
		   String sql = "SELECT * FROM productos";
		   
		        Connection conn = ConexionDB.getInstancia().getConexion();
		        PreparedStatement ps = conn.prepareStatement(sql);
		        ResultSet rs = ps.executeQuery();

		        while (rs.next()) {
		        	Producto producto = new Producto (
		            rs.getInt("id"),
		            rs.getString("nombre"),
		            rs.getInt("precio"),
		            rs.getString("descripcion")
		            );
		        	
		        	lista.add(producto);
		        	
		        }
		        rs.close();
		        ps.close(); 
		        
		        } catch (SQLException e) {
		              e.printStackTrace();
		    }
			return lista;
		
	}


	

	@Override
	public void eliminar(int id) {
		String sql = "DELETE FROM productos WHERE id = ?";
		
		try {
		PreparedStatement ps = conn.prepareStatement(sql);
		ps.setInt(1, id);
		ps.executeUpdate();
		ps.close();
		} catch (SQLException e) {
            e.printStackTrace();
            
	}

	}

}
