package com.skillnest.web.DAO;

import java.util.List;

import com.skillnest.web.models.Producto;

public interface ProductoDAO {
	
	public void crear(Producto producto);
	
	List<Producto> obtenerTodos();
	//public void obtenerTodos();
	
	public void eliminar(int id);
	

}
