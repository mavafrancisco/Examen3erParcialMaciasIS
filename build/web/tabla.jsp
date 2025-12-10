<%-- 
    Document   : tabla
    Created on : 10/12/2025, 11:49:52 AM
    Author     : frank
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <div class="container">
            <center>
             
                <div class="thumbnail">
                   
                </div>
                <h4>LISTA OFICIAL DE USARIOS DE SISTEMA</h4>
                <br>
            </center>  
                <%@include file="conexion.jsp"%>
               
                <div class="row col-md-12" >
                <table class="table table-striped table-bordered table-hover" style="text-align: center">
                    <thead>
                        <tr>
                            <th style="text-align: center">ID</th>
                            <th style="text-align: center">Usuario</th>
                            <th style="text-align: center">Password</th>
                           
                            <th style="text-align: center">Operaciones</th>
                            <th style="text-align: center">Operaciones</th>
                        </tr>
                    </thead>
                    <tbody>
                       
                        <%
                          st=cn.prepareStatement("select * from tusuarios");
                          rs=st.executeQuery();
                          while(rs.next()){//inicia while
                        %>  
                        <tr>
                            <td><%=rs.getString("id_usuario")%></td>
                            <td><%=rs.getString("usuario")%></td>
                            <td><%=rs.getString("password")%></td>
                            
                            <td><a class="btn btn-success" href="eliminar.jsp?id_usuario=<%=rs.getString("id_usuario")%>">Eliminar</a></td>
                            <td><a class="btn btn-info" href="editarAlumno.jsp?id_usuario=<%= rs.getString(1)%>&usuario=<%= rs.getString(2)%>&password=<%= rs.getString(3)%>">Editar</a></td>
                        </tr>
                        <%
                          }//termina while  
                        %>
                    </tbody>
                </table>
            </div>
        </div>            
</html>
