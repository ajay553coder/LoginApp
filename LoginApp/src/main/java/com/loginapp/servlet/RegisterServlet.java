package com.loginapp.servlet;

import java.io.IOException;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import com.loginapp.entity.*;
import com.loginapp.util.*;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet{
	@Override
	protected void doGet(HttpServletRequest req , HttpServletResponse res) throws ServletException , IOException{
		RequestDispatcher disp = req.getRequestDispatcher("register.jsp");
		disp.forward(req, res);
	}
	@Override
	protected void doPost(HttpServletRequest req , HttpServletResponse res) throws ServletException , IOException{
		String name = req.getParameter("name");
		String password = req.getParameter("password");
		String email = req.getParameter("email");
		int age = Integer.parseInt(req.getParameter("age"));
		User user = new User(email , name , password , age);
		HibernateUtil.add(user);
		RequestDispatcher disp = req.getRequestDispatcher("login.jsp");
		disp.forward(req, res);
	}
}
