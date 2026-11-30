package com.app.servlets;

import java.io.IOException;
import java.util.List;

import com.app.logica.Cliente;
import com.app.logica.Consultas;
import com.app.logica.ControladoraLogica;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/SvListarConsulta")
public class SvListarConsulta extends HttpServlet {

    private final ControladoraLogica controladora = new ControladoraLogica();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            String telefono = request.getParameter("telefono");

            // Buscamos al cliente por su teléfono.
            Cliente cliente = controladora.BuscarClientePorTelefono(telefono);

            if (cliente != null) {

                // Buscamos solamente las consultas de ese cliente.
                List<Consultas> consulta = controladora.ListarConsultasPorCliente(cliente.getID_Cliente());

                request.setAttribute("consulta", consulta);

            } else {

                // No encontramos ningún cliente con ese teléfono.
                request.setAttribute("consulta", null);
                request.setAttribute("error", "No encontramos consultas con ese teléfono.");
            }

        } catch (Exception e) {

            // Si ocurre un error durante la búsqueda, mostramos un mensaje.
            request.setAttribute("consulta", null);
            request.setAttribute("error", "Ocurrió un error al buscar las consultas. Intente nuevamente.");
        }

        request.getRequestDispatcher("/consultar.jsp").forward(request, response);
    }
}