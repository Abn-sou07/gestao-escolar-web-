<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Gestão Escolar | Início</title>
    <link rel="stylesheet" href="../css/style.css">
</head>
<body>
<header class="topo">
    <div class="marca"><span class="marca-icone">GE</span><div><strong>Gestão Escolar</strong><small>PAINEL DE CONTROLE</small></div></div>
    <nav><a class="ativo" href="inicio.jsp">Início</a><a href="cursos/listarCurso.jsp">Cursos</a><a href="alunos/listarAluno.jsp">Alunos</a></nav>
</header>
<main class="container">
    <section class="boas-vindas">
        <div><span class="etiqueta">SISTEMA ACADÊMICO</span><h1>Organização que facilita<br>o dia a dia escolar.</h1><p>Gerencie os cursos e mantenha os dados dos alunos sempre atualizados.</p></div>
        <div class="ilustracao"><div class="folha">GE</div><div class="linha"></div><div class="linha curta"></div><div class="bolinha"></div></div>
    </section>
    <section class="atalhos">
        <a class="atalho" href="cursos/listarCurso.jsp"><span class="atalho-icone azul">C</span><div><h2>Gerenciar cursos</h2><p>Cadastre, consulte, altere e exclua cursos.</p><strong>Acessar cursos <b>→</b></strong></div></a>
        <a class="atalho" href="alunos/listarAluno.jsp"><span class="atalho-icone verde">A</span><div><h2>Gerenciar alunos</h2><p>Mantenha os registros dos estudantes organizados.</p><strong>Acessar alunos <b>→</b></strong></div></a>
    </section>
    <p class="nota">Sistema desenvolvido para a atividade de Projeto Web com Java.</p>
</main>
</body>
</html>
