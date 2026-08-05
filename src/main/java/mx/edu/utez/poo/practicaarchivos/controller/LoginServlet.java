package mx.edu.utez.poo.practicaarchivos.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet(name = "loginServlet",value = "/loginServlet")
public class LoginServlet extends HttpServlet {
    @Override
    public void doPost(HttpServletRequest req, HttpServletResponse res) throws IOException, ServletException {
        String login = req.getParameter("usuario");
        String password = req.getParameter("password");

        if(login.equals("20253ds041@utez.edu.mx") && password.equals("123456")){
            req.getRequestDispatcher("WEB-INF/subida.jsp").forward(req,res);
        }else{
            req.setAttribute("error","Login o contraseña incorretos");
            req.getRequestDispatcher("index.jsp").forward(req,res);
        }
    }
}
