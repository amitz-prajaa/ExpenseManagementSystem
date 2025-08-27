package com.amit.dao;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.Transaction;
import org.hibernate.query.Query;

import com.amit.entity.User;

public class UserDao {
	
	private SessionFactory factory = null ;
	private Session s = null ;
	private Transaction trans = null ;
	
	
	
	
	public UserDao(SessionFactory factory) {
		super();
		this.factory = factory;
	}
	
	


	public boolean saveUser(User u) {
		
		boolean f = false ;
		
		try {
			
			s = factory.openSession();
			trans = s.beginTransaction();
			s.persist(u);
			trans.commit();
			f = true ;
			
			
		} catch (Exception e) {
			// TODO: handle exception
			
			if(trans!=null) {
				f= false ;
				e.printStackTrace();
			}
		}
		
		
		return f ;
	}
	
	public User login(String email , String pass1) {
		
		User u = null ;
		s = factory.openSession();
		Query q = s.createQuery("from User where email=:em and pass1=: ps");
		
		q.setParameter("em", email);
		q.setParameter("ps", pass1);
		
		u = (User)q.uniqueResult();
		
		return u ;
	}

}
