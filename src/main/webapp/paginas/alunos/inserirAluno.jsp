<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="br.com.ifpi.dao.AlunoDAO,br.com.ifpi.dto.AlunoDTO,java.sql.Date" %>
<%
    request.setCharacterEncoding("UTF-8");
    try {
        String cpf = request.getParameter("cpfAluno");
        String nome = request.getParameter("nome");
        String data = request.getParameter("dataNascimento");
        if (cpf == null || !cpf.matches("[0-9]{11}") || nome == null || nome.trim().isEmpty() || data == null || data.isEmpty()) {
            response.sendRedirect("formAlunoVIEW.jsp?erro=dados");
            return;
        }
        AlunoDTO aluno = new AlunoDTO();
        aluno.setCpfAluno(cpf);
        aluno.setNome(nome.trim());
        aluno.setDataNascimento(Date.valueOf(data));
        new AlunoDAO().cadastrarAluno(aluno);
        response.sendRedirect("listarAluno.jsp?msg=cadastrado");
    } catch (Exception e) {
        response.sendRedirect("listarAluno.jsp?erro=salvar");
    }
%>
