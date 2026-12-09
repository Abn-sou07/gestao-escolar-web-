<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="br.com.ifpi.dao.AlunoDAO" %>
<%
    try {
        new AlunoDAO().deletarAluno(request.getParameter("cpfAluno"));
        response.sendRedirect("listarAluno.jsp?msg=excluido");
    } catch (Exception e) {
        response.sendRedirect("listarAluno.jsp?erro=salvar");
    }
%>
