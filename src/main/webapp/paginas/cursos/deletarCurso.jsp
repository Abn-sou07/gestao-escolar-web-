<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="br.com.ifpi.dao.CursoDAO" %>
<%
    try {
        int codigo = Integer.parseInt(request.getParameter("codCurso"));
        new CursoDAO().deletarCurso(codigo);
        response.sendRedirect("listarCurso.jsp?msg=excluido");
    } catch (Exception e) {
        response.sendRedirect("listarCurso.jsp?erro=salvar");
    }
%>
