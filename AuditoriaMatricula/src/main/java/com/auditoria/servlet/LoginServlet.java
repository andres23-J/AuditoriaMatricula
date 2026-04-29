package com.auditoria.servlet;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String usuario = request.getParameter("usuario");
        String password = request.getParameter("password");

        if(usuario.equals("admin") && password.equals("1234")){
            response.sendRedirect("menu.jsp");
        } else {
            response.getWriter().println("Usuario o contraseña incorrectos");
        }
    }
}