<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="br.com.ifpi.dao.CursoDAO,br.com.ifpi.dto.CursoDTO,java.util.List" %>
<%
    request.setCharacterEncoding("UTF-8");
    String busca = request.getParameter("busca");
    List<CursoDTO> cursos = null;
    String erro = null;
    try { cursos = new CursoDAO().pesquisarCurso(busca); } catch (Exception e) { erro = "Não foi possível consultar os cursos. Confira a conexão com o banco."; }
    String msg = request.getParameter("msg");
%>
<!DOCTYPE html><html lang="pt-br"><head><meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1"><title>Cursos</title><link rel="stylesheet" href="../../css/style.css"></head><body>
<header class="topo"><div class="marca"><span class="marca-icone">GE</span><div><strong>Gestão Escolar</strong><small>PAINEL DE CONTROLE</small></div></div><nav><a href="../inicio.jsp">Início</a><a class="ativo" href="listarCurso.jsp">Cursos</a><a href="../alunos/listarAluno.jsp">Alunos</a></nav></header>
<main class="container"><div class="cabecalho-pagina"><div><span class="etiqueta">CADASTRO E CONSULTA</span><h1>Cursos</h1><p>Consulte e mantenha os cursos oferecidos pela instituição.</p></div><a class="botao primario" href="formCursoVIEW.jsp">+ Novo curso</a></div>
<% if ("cadastrado".equals(msg)) { %><div class="alerta sucesso">Curso cadastrado com sucesso.</div><% } else if ("alterado".equals(msg)) { %><div class="alerta sucesso">Curso atualizado com sucesso.</div><% } else if ("excluido".equals(msg)) { %><div class="alerta sucesso">Curso excluído com sucesso.</div><% } %>
<% if ("salvar".equals(request.getParameter("erro"))) { %><div class="alerta erro">Não foi possível salvar. Verifique os dados e se o curso está relacionado a uma matrícula.</div><% } %>
<% if (erro != null) { %><div class="alerta erro"><%= erro %></div><% } %>
<form class="busca" method="get" action="listarCurso.jsp"><input type="search" name="busca" value="<%= busca == null ? "" : busca.replace("&","&amp;").replace("<","&lt;").replace(">","&gt;").replace("\"","&quot;") %>" placeholder="Pesquisar pelo nome do curso"><button class="botao secundario" type="submit">Pesquisar</button><a class="limpar" href="listarCurso.jsp">Limpar</a></form>
<section class="painel"><div class="painel-titulo"><h2>Lista de cursos</h2><span><%= cursos == null ? 0 : cursos.size() %> registro(s)</span></div><div class="tabela-responsiva"><table><thead><tr><th>Código</th><th>Nome do curso</th><th>Carga horária</th><th class="direita">Ações</th></tr></thead><tbody>
<% if (cursos != null && !cursos.isEmpty()) { for (CursoDTO curso : cursos) { %>
<tr><td class="codigo">#<%= curso.getCodCurso() %></td><td><strong><%= curso.getNomeCurso().replace("<","&lt;").replace(">","&gt;") %></strong></td><td><%= curso.getCargaHoraria() %> horas</td><td class="direita acoes-tabela"><a class="acao editar" href="formAlterarCursoVIEW.jsp?id=<%= curso.getCodCurso() %>">Editar</a><a class="acao excluir" href="formExcluirCursoVIEW.jsp?id=<%= curso.getCodCurso() %>">Excluir</a></td></tr>
<% } } else if (erro == null) { %><tr><td colspan="4" class="vazio">Nenhum curso encontrado. Use “Novo curso” para cadastrar o primeiro.</td></tr><% } %>
</tbody></table></div></section></main></body></html>
