package Emp_Dao;

import java.sql.Connection;

import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.util.*;
import java.sql.*;




import Emp_Bean.UserBean;

public  class UserDao {
	
	
	public static Connection getConnection(){  
	    Connection con=null;  
	    try{  
	        Class.forName("com.mysql.cj.jdbc.Driver");  
	        con=DriverManager.getConnection("jdbc:mysql://localhost:3306/empdata","root","root");  
	    }catch(Exception e){System.out.println(e);}  
	    return con;  
	}  
	public static int save(UserBean u){  
	    int status=0;  
	    try{  
	        Connection con=getConnection();  
	        PreparedStatement ps=con.prepareStatement(  
	"insert into emp_register(name,password,email,sex,country,location,mobile) values(?,?,?,?,?,?,?)");  
	        ps.setString(1,u.getName());  
	        ps.setString(2,u.getPassword());  
	        ps.setString(3,u.getEmail());  
	        ps.setString(4,u.getSex());  
	        ps.setString(5,u.getCountry());  
	        ps.setString(6,u.getLocation());
	        ps.setString(7,u.getMobile());
	        status=ps.executeUpdate();  
	    }catch(Exception e){System.out.println(e);}  
	    return status;  
	}  
	
	
	public static List<UserBean> getAllRecords(){  
	    List<UserBean> userlist=new ArrayList<UserBean>();  
	      
	    try{  
	        Connection con=getConnection();  
	        PreparedStatement ps=con.prepareStatement("select * from emp_register");  
	        ResultSet rs=ps.executeQuery();  
	        
	        while(rs.next()){  
	            UserBean u=new UserBean();  
	            u.setId(rs.getInt("id"));  
	            u.setName(rs.getString("name"));  
	            u.setPassword(rs.getString("password"));  
	            u.setEmail(rs.getString("email")); 
	            u.setSex(rs.getString("sex"));  
	            u.setCountry(rs.getString("country")); 
	            u.setLocation(rs.getString("location"));
	            u.setMobile(rs.getString("mobile"));
	            userlist.add(u);  
	        }  
	    }catch(Exception e){System.out.println(e);}  
	    return userlist;  

}
	
	public static int update(UserBean u){  
	    int status=0;  
	    try{  
	        Connection con=getConnection();  
	        PreparedStatement ps=con.prepareStatement(  
	"update emp_register set name=?,password=?,email=?,sex=?,country=?,location=?,mobile=? where id=? ");  
	        ps.setString(1,u.getName());  
	        ps.setString(2,u.getPassword());  
	        ps.setString(3,u.getEmail());  
	        ps.setString(4,u.getSex());  
	        ps.setString(5,u.getCountry());  
	        ps.setString(6,u.getLocation());
	        ps.setString(7,u.getMobile());
	        ps.setInt(8,u.getId()); 
	        
	        status=ps.executeUpdate();  
	    }catch(Exception e){System.out.println(e);}  
	    return status;  
}
	
	public static int delete(UserBean u){  
	    int status=0;  
	    try{  
	        Connection con=getConnection();  
	        PreparedStatement ps=con.prepareStatement("delete from emp_register where id=?");  
	        ps.setInt(1,u.getId());  
	        status=ps.executeUpdate();  
	    }catch(Exception e){System.out.println(e);}  
	  
	    return status;  
	
}
	
	public static UserBean getRecordById(int id){  
	    UserBean u=null;  
	    try{  
	        Connection con=getConnection();  
	        PreparedStatement ps=con.prepareStatement("select * from emp_register where id=?");  
	        ps.setInt(1,id);  
	        ResultSet rs=ps.executeQuery();  
	        while(rs.next()){  
	            u=new UserBean();  
	            u.setId(rs.getInt("id"));  
	            u.setName(rs.getString("name"));  
	            u.setPassword(rs.getString("password"));  
	            u.setEmail(rs.getString("email"));  
	            u.setSex(rs.getString("sex"));  
	            u.setCountry(rs.getString("country"));  
	            u.setLocation(rs.getString("location"));
	            u.setMobile(rs.getString("mobile"));
	        }  
	    }catch(Exception e){System.out.println(e);}  
	    return u;  
	}  
}
