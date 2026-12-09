<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="br.com.ifpi.dao.AlunoDAO,br.com.ifpi.dto.AlunoDTO" %>
<%
    AlunoDTO aluno = null;
    try { aluno = new AlunoDAO().buscarPorCpf(request.getParameter("cpf")); } catch (Exception e) { }
    if (aluno == null) { response.sendRedirect("listarAluno.jsp"); return; }
%>
<!DOCTYPE html><html lang="pt-br"><head><meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1"><title>Editar aluno</title><link rel="stylesheet" href="../../css/style.css"></head><body><header class="topo"><div class="marca"><span class="marca-icone">GE</span><div><strong>Gestão Escolar</strong><small>PAINEL DE CONTROLE</small></div></div><nav><a href="../inicio.jsp">Início</a><a href="../cursos/listarCurso.jsp">Cursos</a><a class="ativo" href="listarAluno.jsp">Alunos</a></nav></header>
<main class="container"><div class="cabecalho-pagina"><div><span class="etiqueta">ALUNOS</span><h1>Editar aluno</h1><p>Atualize os dados do estudante selecionado.</p></div><a class="botao secundario" href="listarAluno.jsp">Voltar</a></div>
<form class="formulario" action="alterarAluno.jsp" method="post"><input type="hidden" name="cpfAluno" value="<%= aluno.getCpfAluno() %>"><label>CPF<input type="text" value="<%= aluno.getCpfAluno() %>" readonly></label><label>Nome completo<input type="text" name="nome" maxlength="100" value="<%= aluno.getNome().replace("&","&amp;").replace("\"","&quot;").replace("<","&lt;").replace(">","&gt;") %>" required></label><label>Data de nascimento<input type="date" name="dataNascimento" value="<%= aluno.getDataNascimento() %>" required></label><div class="acoes"><a class="botao secundario" href="listarAluno.jsp">Cancelar</a><button class="botao primario" type="submit">Salvar alterações</button></div></form></main></body></html>
