package com.app.servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;

import com.app.logica.ControladoraLogica;

/**
 * Servlet implementation class SvEliminarConsulta
 */
@WebServlet("/SvEliminarConsulta")
public class SvEliminarConsulta extends HttpServlet {
	private final ControladoraLogica controladora = new ControladoraLogica();

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		try {
			int id = Integer.parseInt(request.getParameter("id"));
			String telefono = URLEncoder.encode(request.getParameter("telefono"), StandardCharsets.UTF_8);

			
			controladora.EliminarConsulta(id);

			response.sendRedirect(request.getContextPath() + "/SvListarConsulta?telefono=" + telefono);

		} catch (NumberFormatException e) {
			String mensaje = URLEncoder.encode("El ID del artista no es válido.", StandardCharsets.UTF_8);

			response.sendRedirect(request.getContextPath() + "/consultar.jsp?error=" + mensaje);

		} catch (Exception e) {
			String mensaje = URLEncoder.encode(
					e.getMessage() == null ? "No se pudo eliminar el artista." : e.getMessage(),
					StandardCharsets.UTF_8);

			response.sendRedirect(request.getContextPath() + "/consultar.jsp?error=" + mensaje);
		}
	} 
}
