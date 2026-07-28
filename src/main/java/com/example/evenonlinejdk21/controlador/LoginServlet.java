package com.example.evenonlinejdk21.controlador;

import com.example.evenonlinejdk21.dao.UsuarioDAO;
import com.example.evenonlinejdk21.modelo.Usuario;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {

    private UsuarioDAO usuarioDAO = new UsuarioDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");


        String correo = request.getParameter("correo");
        String password = request.getParameter("password");


        Usuario usuario = usuarioDAO.validarLogin(correo, password);

        if (usuario != null) {

            HttpSession session = request.getSession();
            session.setAttribute("usuarioLogueado", usuario);


            response.sendRedirect(request.getContextPath() + "/VistaPrincipal/index.jsp");
        } else {

            request.setAttribute("error", "Correo o contraseña incorrectos.");
            request.getRequestDispatcher("/Login/InicioLogin/login.jsp").forward(request, response);
        }
    }
}