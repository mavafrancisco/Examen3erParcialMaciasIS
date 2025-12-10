<%-- 
    Document   : login
    Created on : 10/12/2025, 11:14:55 AM
    Author     : frank
--%>

<%@include file="conexion.jsp"%>
<%
    String usuario = request.getParameter("usuario");
    String password = request.getParameter("contrase"); // viene del input

    PreparedStatement ps = cn.prepareStatement(
        "SELECT * FROM tusuarios WHERE usuario=? AND password=?"
    );
    ps.setString(1, usuario);
    ps.setString(2, password);

    rs = ps.executeQuery();

    if (rs.next()) {
        // ? Guardar nombre de usuario en la sesión
        session.setAttribute("usuario", rs.getString("usuario"));
        
        cn.close();
        response.sendRedirect("inicio.jsp");
    } else {
        cn.close();
        response.sendRedirect("index.jsp?error=1");
    }
%>