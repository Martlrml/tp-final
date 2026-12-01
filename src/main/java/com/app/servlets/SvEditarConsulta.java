package com.app.servlets;

import java.io.IOException;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;

import com.app.logica.Consultas;
import com.app.logica.ControladoraLogica;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class SvEditarConsulta
 */
@WebServlet("/SvEditarConsulta")
public class SvEditarConsulta extends HttpServlet {

	private final ControladoraLogica controladora = new ControladoraLogica();

	// GET: buscar al artista y mostrar el formulario.
	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		try {
			int id = Integer.parseInt(request.getParameter("id"));

			Consultas consulta = controladora.BuscarUnaConsulta(id);

			if (consulta == null) {
				String msg = URLEncoder.encode("La consulta no existe.", StandardCharsets.UTF_8);

				response.sendRedirect(request.getContextPath() + "/SvListarConsulta?error=" + msg);
				return;
			}

			if (!"Pendiente".equals(consulta.getEstado())) {
				response.sendRedirect(request.getContextPath() + "/SvListarConsulta");
				return;
			}

			request.setAttribute("consulta", consulta);

			request.getRequestDispatcher("/EditarConsulta.jsp").forward(request, response);

		} catch (NumberFormatException e) {
			String msg = URLEncoder.encode("El ID de la consulta no es válido.", StandardCharsets.UTF_8);

			response.sendRedirect(request.getContextPath() + "/SvListarConsulta?error=" + msg);
		}
	}

	// POST: recibir los datos y guardar los cambios.
	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		request.setCharacterEncoding("UTF-8");

		try {
			int id = Integer.parseInt(request.getParameter("id"));
			String telefono = URLEncoder.encode(request.getParameter("telefono"), StandardCharsets.UTF_8);
			String modelo = request.getParameter("modelo");
			String descripcion = request.getParameter("descripcion");


			// Buscamos al artista que ya existe.
			Consultas consulta = controladora.BuscarUnaConsulta(id);

			if (consulta == null) {
				throw new Exception("La consulta no existe.");
			}
			
			if (!"Pendiente".equals(consulta.getEstado())) {
			    throw new Exception("Esta consulta ya no se puede editar.");
			}

			// Modificamos sus datos.
			consulta.setModelo_Celular(modelo);
			consulta.setDescripcion_Problema(descripcion);
			
			// Validar y guardar los cambios.
			controladora.EditarConsulta(consulta);

			response.sendRedirect(request.getContextPath() + "/SvListarConsulta?telefono=" + telefono);

		} catch (NumberFormatException e) {
			String msg = URLEncoder.encode("El ID debe ser números.", StandardCharsets.UTF_8);

			response.sendRedirect(request.getContextPath() + "/SvListarConsulta?error=" + msg);

		} catch (Exception e) {
			String mensaje = URLEncoder.encode(
					e.getMessage() == null ? "No se pudo editar la consulta." : e.getMessage(), StandardCharsets.UTF_8);

			response.sendRedirect(request.getContextPath() + "/SvListarConsulta?error=" + mensaje);
		}
	}
}
