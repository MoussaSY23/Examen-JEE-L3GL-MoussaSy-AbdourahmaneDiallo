<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    // Redirection immédiate vers la vitrine publique
    response.sendRedirect(request.getContextPath() + "/vitrine");
%>