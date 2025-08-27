package com.amit.dao;

import java.util.ArrayList;
import java.util.List;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.Transaction;
import org.hibernate.query.Query;

import com.amit.entity.Expense;
import com.amit.entity.User;

public class ExpenseDao {
	
	private SessionFactory factory = null ;
	private Session s = null ;
	private Transaction trans = null ;
	
	
	
	
	public ExpenseDao(SessionFactory factory) {
		super();
		this.factory = factory;
	}
	
	


	public boolean saveExpense(Expense ex) {
		
		boolean f = false ;
		
		try {
			
			s = factory.openSession();
			trans = s.beginTransaction();
			s.persist(ex);   // persist for insert 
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
	
	public List<Expense> getAllExpense(User u){
		
		List<Expense> list = new ArrayList<Expense>();
		try {
			s = factory.openSession();
			Query q = s.createQuery("from Expense where user=:us");
			q.setParameter("us", u) ;
			
			list = q.list(); 
			
			
		} catch (Exception e) {
			// TODO: handle exception
			
			
		}
		
		return list ;
		
		
	}
	
	public Expense getExpenseById(int id) {
		
		Expense ex = null ;
		
		try {
			s = factory.openSession();
			Query q = s.createQuery("from Expense where id=:id");
			
			q.setParameter("id", id);
			
			ex = (Expense)q.uniqueResult();
			
			
		} catch (Exception e) {
			// TODO: handle exception
			
			
		}
		
		return ex ;
	}
	
public boolean updateExpense(Expense ex) {
		
		boolean f = false ;
		
		try {
			
			s = factory.openSession();
			trans = s.beginTransaction();
			s.merge(ex);   // merge for update 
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

	public boolean deleteExpense(int id) {
		
		boolean f = false ;
		
		try {
			
			s = factory.openSession();
			trans = s.beginTransaction();
			Expense ex = s.get(Expense.class, id);
			
			s.remove(ex);   // remove for delete 
			trans.commit();
			f= true ;
		} catch (Exception e) {
			// TODO: handle exception
			
			e.printStackTrace();
		}
		
		return f ;
	}
	
//	public User login(String email , String pass1) {
//		
//		User u = null ;
//		s = factory.openSession();
//		Query q = s.createQuery("from User where email=:em and pass1=: ps");
//		
//		q.setParameter("em", email);
//		q.setParameter("ps", pass1);
//		
//		u = (User)q.uniqueResult();
//		
//		return u ;
//	}

}
