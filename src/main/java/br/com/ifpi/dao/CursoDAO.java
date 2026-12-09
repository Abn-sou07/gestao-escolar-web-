package br.com.ifpi.dao;

import br.com.ifpi.dto.CursoDTO;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class CursoDAO {
    public boolean cadastrarCurso(CursoDTO curso) throws SQLException {
        String sql = "INSERT INTO Curso (nome_curso, carga_horaria) VALUES (?, ?)";
        try (Connection con = ConexaoDAO.conexaoBD();
             PreparedStatement pstm = con.prepareStatement(sql)) {
            pstm.setString(1, curso.getNomeCurso());
            pstm.setInt(2, curso.getCargaHoraria());
            return pstm.executeUpdate() > 0;
        }
    }

    public List<CursoDTO> pesquisarCurso(String busca) throws SQLException {
        List<CursoDTO> cursos = new ArrayList<>();
        String sql = "SELECT cod_curso, nome_curso, carga_horaria FROM Curso WHERE nome_curso LIKE ? ORDER BY cod_curso";
        try (Connection con = ConexaoDAO.conexaoBD();
             PreparedStatement pstm = con.prepareStatement(sql)) {
            pstm.setString(1, "%" + (busca == null ? "" : busca.trim()) + "%");
            try (ResultSet rs = pstm.executeQuery()) {
                while (rs.next()) {
                    CursoDTO curso = new CursoDTO();
                    curso.setCodCurso(rs.getInt("cod_curso"));
                    curso.setNomeCurso(rs.getString("nome_curso"));
                    curso.setCargaHoraria(rs.getInt("carga_horaria"));
                    cursos.add(curso);
                }
            }
        }
        return cursos;
    }

    public CursoDTO buscarPorId(int codigo) throws SQLException {
        String sql = "SELECT cod_curso, nome_curso, carga_horaria FROM Curso WHERE cod_curso = ?";
        try (Connection con = ConexaoDAO.conexaoBD();
             PreparedStatement pstm = con.prepareStatement(sql)) {
            pstm.setInt(1, codigo);
            try (ResultSet rs = pstm.executeQuery()) {
                if (rs.next()) {
                    CursoDTO curso = new CursoDTO();
                    curso.setCodCurso(rs.getInt("cod_curso"));
                    curso.setNomeCurso(rs.getString("nome_curso"));
                    curso.setCargaHoraria(rs.getInt("carga_horaria"));
                    return curso;
                }
            }
        }
        return null;
    }

    public boolean atualizarCurso(CursoDTO curso) throws SQLException {
        String sql = "UPDATE Curso SET nome_curso = ?, carga_horaria = ? WHERE cod_curso = ?";
        try (Connection con = ConexaoDAO.conexaoBD();
             PreparedStatement pstm = con.prepareStatement(sql)) {
            pstm.setString(1, curso.getNomeCurso());
            pstm.setInt(2, curso.getCargaHoraria());
            pstm.setInt(3, curso.getCodCurso());
            return pstm.executeUpdate() > 0;
        }
    }

    public boolean deletarCurso(int codigo) throws SQLException {
        String sql = "DELETE FROM Curso WHERE cod_curso = ?";
        try (Connection con = ConexaoDAO.conexaoBD();
             PreparedStatement pstm = con.prepareStatement(sql)) {
            pstm.setInt(1, codigo);
            return pstm.executeUpdate() > 0;
        }
    }
}
