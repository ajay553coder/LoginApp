package com.loginapp.servlet;

import java.io.IOException;

import com.loginapp.util.*;
import com.loginapp.util.HibernateUtil;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/login")
public class LoginServlet extends HttpServlet{
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		RequestDispatcher disp = req.getRequestDispatcher("login.jsp");
		disp.forward(req, resp);
	}
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String email = req.getParameter("email");
		String password = req.getParameter("password");
		if(HibernateUtil.validates(email, password)) {
			RequestDispatcher disp = req.getRequestDispatcher("dashboard.jsp");
			disp.forward(req, resp);
		}
		else {
			System.out.println("Something Went Wrong While Login!");
		}
	}
}
