<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="br.com.ifpi.dao.AlunoDAO,br.com.ifpi.dto.AlunoDTO,java.sql.Date" %>
<%
    request.setCharacterEncoding("UTF-8");
    try {
        AlunoDTO aluno = new AlunoDTO();
        aluno.setCpfAluno(request.getParameter("cpfAluno"));
        aluno.setNome(request.getParameter("nome").trim());
        aluno.setDataNascimento(Date.valueOf(request.getParameter("dataNascimento")));
        if (aluno.getNome().isEmpty()) {
            response.sendRedirect("listarAluno.jsp?erro=salvar");
            return;
        }
        new AlunoDAO().atualizarAluno(aluno);
        response.sendRedirect("listarAluno.jsp?msg=alterado");
    } catch (Exception e) {
        response.sendRedirect("listarAluno.jsp?erro=salvar");
    }
%>
