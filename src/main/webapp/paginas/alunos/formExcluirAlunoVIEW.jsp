<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="br.com.ifpi.dao.AlunoDAO,br.com.ifpi.dto.AlunoDTO" %>
<%
    AlunoDTO aluno = null;
    try { aluno = new AlunoDAO().buscarPorCpf(request.getParameter("cpf")); } catch (Exception e) { }
    if (aluno == null) { response.sendRedirect("listarAluno.jsp"); return; }
%>
<!DOCTYPE html><html lang="pt-br"><head><meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1"><title>Excluir aluno</title><link rel="stylesheet" href="../../css/style.css"></head><body><header class="topo"><div class="marca"><span class="marca-icone">GE</span><div><strong>Gestão Escolar</strong><small>PAINEL DE CONTROLE</small></div></div><nav><a href="../inicio.jsp">Início</a><a href="../cursos/listarCurso.jsp">Cursos</a><a class="ativo" href="listarAluno.jsp">Alunos</a></nav></header>
<main class="container"><div class="cabecalho-pagina"><div><span class="etiqueta">ALUNOS</span><h1>Excluir aluno</h1><p>Confirme os dados antes de excluir o cadastro.</p></div></div><div class="alerta aviso">A exclusão não poderá ser desfeita. Alunos com matrícula registrada não podem ser excluídos.</div>
<form class="formulario" action="deletarAluno.jsp" method="post"><input type="hidden" name="cpfAluno" value="<%= aluno.getCpfAluno() %>"><label>CPF<input type="text" value="<%= aluno.getCpfAluno() %>" readonly></label><label>Nome completo<input type="text" value="<%= aluno.getNome().replace("<","&lt;").replace(">","&gt;") %>" readonly></label><label>Data de nascimento<input type="text" value="<%= aluno.getDataNascimento() %>" readonly></label><div class="acoes"><a class="botao secundario" href="listarAluno.jsp">Cancelar</a><button class="botao perigo" type="submit">Confirmar exclusão</button></div></form></main></body></html>
