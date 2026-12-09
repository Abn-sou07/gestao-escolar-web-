<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="br.com.ifpi.dao.CursoDAO,br.com.ifpi.dto.CursoDTO" %>
<%
    request.setCharacterEncoding("UTF-8");
    String nome = request.getParameter("nomeCurso");
    String carga = request.getParameter("cargaHoraria");
    String destino = "listarCurso.jsp";
    try {
        if (nome == null || nome.trim().isEmpty() || carga == null || Integer.parseInt(carga) < 1) {
            response.sendRedirect("formCursoVIEW.jsp?erro=dados");
            return;
        }
        CursoDTO curso = new CursoDTO();
        curso.setNomeCurso(nome.trim());
        curso.setCargaHoraria(Integer.parseInt(carga));
        new CursoDAO().cadastrarCurso(curso);
        response.sendRedirect(destino + "?msg=cadastrado");
    } catch (Exception e) {
        response.sendRedirect(destino + "?erro=salvar");
    }
%>
