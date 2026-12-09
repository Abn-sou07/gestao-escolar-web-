<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="br.com.ifpi.dao.AlunoDAO,br.com.ifpi.dto.AlunoDTO,java.util.List" %>
<%
    request.setCharacterEncoding("UTF-8");
    String busca = request.getParameter("busca");
    List<AlunoDTO> alunos = null;
    String erro = null;
    try { alunos = new AlunoDAO().pesquisarAluno(busca); } catch (Exception e) { erro = "Não foi possível consultar os alunos. Confira a conexão com o banco."; }
    String msg = request.getParameter("msg");
%>
<!DOCTYPE html><html lang="pt-br"><head><meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1"><title>Alunos</title><link rel="stylesheet" href="../../css/style.css"></head><body><header class="topo"><div class="marca"><span class="marca-icone">GE</span><div><strong>Gestão Escolar</strong><small>PAINEL DE CONTROLE</small></div></div><nav><a href="../inicio.jsp">Início</a><a href="../cursos/listarCurso.jsp">Cursos</a><a class="ativo" href="listarAluno.jsp">Alunos</a></nav></header>
<main class="container"><div class="cabecalho-pagina"><div><span class="etiqueta">CADASTRO E CONSULTA</span><h1>Alunos</h1><p>Consulte os estudantes cadastrados na instituição.</p></div><a class="botao primario" href="formAlunoVIEW.jsp">+ Novo aluno</a></div>
<% if ("cadastrado".equals(msg)) { %><div class="alerta sucesso">Aluno cadastrado com sucesso.</div><% } else if ("alterado".equals(msg)) { %><div class="alerta sucesso">Dados do aluno atualizados.</div><% } else if ("excluido".equals(msg)) { %><div class="alerta sucesso">Aluno excluído com sucesso.</div><% } %>
<% if ("salvar".equals(request.getParameter("erro"))) { %><div class="alerta erro">Não foi possível concluir a operação. Verifique se o CPF já existe ou se há matrícula vinculada ao aluno.</div><% } %>
<% if (erro != null) { %><div class="alerta erro"><%= erro %></div><% } %>
<form class="busca" method="get" action="listarAluno.jsp"><input type="search" name="busca" value="<%= busca == null ? "" : busca.replace("&","&amp;").replace("<","&lt;").replace(">","&gt;").replace("\"","&quot;") %>" placeholder="Pesquisar por nome ou CPF"><button class="botao secundario" type="submit">Pesquisar</button><a class="limpar" href="listarAluno.jsp">Limpar</a></form>
<section class="painel"><div class="painel-titulo"><h2>Alunos cadastrados</h2><span><%= alunos == null ? 0 : alunos.size() %> registro(s)</span></div><div class="tabela-responsiva"><table><thead><tr><th>CPF</th><th>Nome</th><th>Data de nascimento</th><th class="direita">Ações</th></tr></thead><tbody>
<% if (alunos != null && !alunos.isEmpty()) { for (AlunoDTO aluno : alunos) { %><tr><td class="codigo"><%= aluno.getCpfAluno() %></td><td><strong><%= aluno.getNome().replace("<","&lt;").replace(">","&gt;") %></strong></td><td><%= aluno.getDataNascimento() %></td><td class="direita acoes-tabela"><a class="acao editar" href="formAlterarAlunoVIEW.jsp?cpf=<%= aluno.getCpfAluno() %>">Editar</a><a class="acao excluir" href="formExcluirAlunoVIEW.jsp?cpf=<%= aluno.getCpfAluno() %>">Excluir</a></td></tr><% } } else if (erro == null) { %><tr><td colspan="4" class="vazio">Nenhum aluno encontrado. Use “Novo aluno” para cadastrar.</td></tr><% } %>
</tbody></table></div></section></main></body></html>
