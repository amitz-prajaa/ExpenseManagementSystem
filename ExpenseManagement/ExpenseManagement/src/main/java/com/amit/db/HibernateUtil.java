package com.amit.db;

import java.util.Properties;

import org.hibernate.SessionFactory;
import org.hibernate.boot.registry.StandardServiceRegistryBuilder;
import org.hibernate.cfg.Configuration;
import org.hibernate.cfg.Environment;
import org.hibernate.service.ServiceRegistry;

import com.amit.entity.Expense;
import com.amit.entity.User;

public class HibernateUtil {
	
	private static SessionFactory SF ;
	public static SessionFactory getSF() {
		
		if(SF == null) {
			
			Configuration cfg = new Configuration();
			Properties p = new Properties();
			
			p.put(Environment.DRIVER, "com.mysql.cj.jdbc.Driver");
			p.put(Environment.URL, "jdbc:mysql://localhost:3306/springjdbc");
			p.put(Environment.USER, "root");
			p.put(Environment.PASS, "@amit1234");
//			p.put(Environment.DIALECT, "org.hibernate.dialect.MySQL8Dialect");
			p.put(Environment.HBM2DDL_AUTO, "update");
			p.put(Environment.SHOW_SQL, true);
			
//			p.put(Environment.USE_SECOND_LEVEL_CACHE, true);
//			p.put(Environment.CACHE_REGION_FACTORY, "org.hibernate.cache.ehcache.internal.ehcacheRegionFactory");
			
			
			cfg.setProperties(p);
			cfg.addAnnotatedClass(User.class);
			cfg.addAnnotatedClass(Expense.class);
			
			
//			ServiceRegistry sr = new StandardServiceRegistryBuilder().applySettings(config.getPropeties()).build();      
			ServiceRegistry sr = new StandardServiceRegistryBuilder().applySettings(cfg.getProperties()).build();
			SF = cfg.buildSessionFactory(sr);	
			
			
			
		}
		return SF ;
	}

}
