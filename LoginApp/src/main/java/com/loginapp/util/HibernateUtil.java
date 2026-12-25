package com.loginapp.util;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.Transaction;
import org.hibernate.cfg.Configuration;

import com.loginapp.entity.User;

public class HibernateUtil {
	private static SessionFactory factory;
	static {
		factory = new Configuration().configure("hibernate.cfg.xml").addAnnotatedClass(User.class).buildSessionFactory();
	}
	public static void add(User user) {
		Session session = factory.openSession();
		if(session.isOpen()) {
			System.out.println("-----Session Opened-----");
			Transaction trans = session.beginTransaction();
			if(session.find(User.class, user.getEmail()) != null) {
				System.out.println("Email Alreay Exists");
				return;
			}
			session.persist(user);
			trans.commit();
		}
		else {
			System.out.println("-----Session Not Opened-----");
		}
	}
	public static boolean validates(String email , String pwd) {
		Session session = factory.openSession();
		if(session.isOpen()) {
			System.out.println("-----Session Opened-----");
			User user = session.find(User.class , email);
			if(user == null) return false;
			return user.getPassword().equals(pwd);	
		}
		else {
			System.out.println("-----Session Not Opened-----");
		}
		return false;
	}
}
