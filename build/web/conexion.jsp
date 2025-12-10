<%-- 
    Document   : conexion
    Created on : 10/12/2025, 11:05:18 AM
    Author     : frank
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page language="java" import="java.sql.*" %>

<%
    Connection cn = null;
    PreparedStatement st = null;
    ResultSet rs = null;
    
       Class.forName("com.mysql.jdbc.Driver");
       cn=DriverManager.getConnection("jdbc:mysql://localhost:3306/bdexatermaciasis","root","");

%>

