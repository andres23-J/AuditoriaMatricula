package com.auditoria.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import com.auditoria.util.ConexionBD;

@WebServlet("/FormularioServlet")
public class FormularioServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String institucion = request.getParameter("institucion");
        String sede = request.getParameter("sede");
        String jornada = request.getParameter("jornada");
        String grado = request.getParameter("grado");
        String grupo = request.getParameter("grupo");

        try {
            Connection con = ConexionBD.conectar();

            if (con == null) {
                response.getWriter().println("Error: conexión NULL");
                return;
            }

            String sql = "INSERT INTO matricula (institucion, sede, jornada, grado, grupo) VALUES (?, ?, ?, ?, ?)";
            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, institucion);
            ps.setString(2, sede);
            ps.setString(3, jornada);
            ps.setString(4, grado);
            ps.setString(5, grupo);

            ps.executeUpdate();

            response.sendRedirect("listar.jsp");

        } catch (Exception e) {
            response.setContentType("text/html;charset=UTF-8");
            response.getWriter().println("<h2>ERROR REAL:</h2>");
            e.printStackTrace(response.getWriter());
        }
    }
}