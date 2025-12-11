<%--  
    Document   : index 
    Created on : Nov 26, 2025, 11:28:37 PM 
    Author     : user --%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%-- index.jsp: mengarahkan ke Home melalui redirect sederhana --%>
<%
     response.sendRedirect(request.getContextPath() + "/home");
%>
