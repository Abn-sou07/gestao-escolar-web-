<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="br.com.ifpi.dao.CursoDAO,br.com.ifpi.dto.CursoDTO" %>
<%
    CursoDTO curso = null;
    try { curso = new CursoDAO().buscarPorId(Integer.parseInt(request.getParameter("id"))); } catch (Exception e) { }
    if (curso == null) { response.sendRedirect("listarCurso.jsp"); return; }
%>
<!DOCTYPE html><html lang="pt-br"><head><meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1"><title>Excluir curso</title><link rel="stylesheet" href="../../css/style.css"></head><body><header class="topo"><div class="marca"><span class="marca-icone">GE</span><div><strong>Gestão Escolar</strong><small>PAINEL DE CONTROLE</small></div></div><nav><a href="../inicio.jsp">Início</a><a class="ativo" href="listarCurso.jsp">Cursos</a><a href="../alunos/listarAluno.jsp">Alunos</a></nav></header>
<main class="container"><div class="cabecalho-pagina"><div><span class="etiqueta">CURSOS</span><h1>Excluir curso</h1><p>Confira o registro antes de confirmar a exclusão.</p></div></div><div class="alerta aviso">A exclusão não poderá ser desfeita. Cursos vinculados a matrículas não podem ser excluídos.</div>
<form class="formulario" action="deletarCurso.jsp" method="post"><input type="hidden" name="codCurso" value="<%= curso.getCodCurso() %>"><label>Nome do curso<input type="text" value="<%= curso.getNomeCurso().replace("<","&lt;").replace(">","&gt;") %>" readonly></label><label>Carga horária<input type="text" value="<%= curso.getCargaHoraria() %> horas" readonly></label><div class="acoes"><a class="botao secundario" href="listarCurso.jsp">Cancelar</a><button class="botao perigo" type="submit">Confirmar exclusão</button></div></form></main></body></html>
