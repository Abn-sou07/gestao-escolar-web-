<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="br.com.ifpi.dao.CursoDAO,br.com.ifpi.dto.CursoDTO" %>
<%
    request.setCharacterEncoding("UTF-8");
    try {
        CursoDTO curso = new CursoDTO();
        curso.setCodCurso(Integer.parseInt(request.getParameter("codCurso")));
        curso.setNomeCurso(request.getParameter("nomeCurso").trim());
        curso.setCargaHoraria(Integer.parseInt(request.getParameter("cargaHoraria")));
        if (curso.getNomeCurso().isEmpty() || curso.getCargaHoraria() < 1) {
            response.sendRedirect("listarCurso.jsp?erro=salvar");
            return;
        }
        new CursoDAO().atualizarCurso(curso);
        response.sendRedirect("listarCurso.jsp?msg=alterado");
    } catch (Exception e) {
        response.sendRedirect("listarCurso.jsp?erro=salvar");
    }
%>
