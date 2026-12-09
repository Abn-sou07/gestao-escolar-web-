<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="br.com.ifpi.dao.CursoDAO,br.com.ifpi.dto.CursoDTO" %>
<%
    CursoDTO curso = null;
    try { curso = new CursoDAO().buscarPorId(Integer.parseInt(request.getParameter("id"))); } catch (Exception e) { }
    if (curso == null) { response.sendRedirect("listarCurso.jsp?erro=naoEncontrado"); return; }
%>
<!DOCTYPE html><html lang="pt-br"><head><meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1"><title>Editar curso</title><link rel="stylesheet" href="../../css/style.css"></head><body><header class="topo"><div class="marca"><span class="marca-icone">GE</span><div><strong>Gestão Escolar</strong><small>PAINEL DE CONTROLE</small></div></div><nav><a href="../inicio.jsp">Início</a><a class="ativo" href="listarCurso.jsp">Cursos</a><a href="../alunos/listarAluno.jsp">Alunos</a></nav></header>
<main class="container"><div class="cabecalho-pagina"><div><span class="etiqueta">CURSOS</span><h1>Editar curso</h1><p>Altere as informações do registro selecionado.</p></div><a class="botao secundario" href="listarCurso.jsp">Voltar</a></div>
<form class="formulario" action="alterarCurso.jsp" method="post"><input type="hidden" name="codCurso" value="<%= curso.getCodCurso() %>"><label>Nome do curso<input type="text" name="nomeCurso" maxlength="100" value="<%= curso.getNomeCurso().replace("&","&amp;").replace("\"","&quot;").replace("<","&lt;").replace(">","&gt;") %>" required></label><label>Carga horária (horas)<input type="number" name="cargaHoraria" min="1" value="<%= curso.getCargaHoraria() %>" required></label><div class="acoes"><a class="botao secundario" href="listarCurso.jsp">Cancelar</a><button class="botao primario" type="submit">Salvar alterações</button></div></form></main></body></html>
