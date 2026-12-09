package br.com.ifpi.dao;

import br.com.ifpi.dto.AlunoDTO;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class AlunoDAO {
    public boolean cadastrarAluno(AlunoDTO aluno) throws SQLException {
        String sql = "INSERT INTO Aluno (cpf_aluno, nome, data_nascimento) VALUES (?, ?, ?)";
        try (Connection con = ConexaoDAO.conexaoBD();
             PreparedStatement pstm = con.prepareStatement(sql)) {
            pstm.setString(1, aluno.getCpfAluno());
            pstm.setString(2, aluno.getNome());
            pstm.setDate(3, aluno.getDataNascimento());
            return pstm.executeUpdate() > 0;
        }
    }

    public List<AlunoDTO> pesquisarAluno(String busca) throws SQLException {
        List<AlunoDTO> alunos = new ArrayList<>();
        String sql = "SELECT cpf_aluno, nome, data_nascimento FROM Aluno WHERE nome LIKE ? OR cpf_aluno LIKE ? ORDER BY nome";
        String termo = "%" + (busca == null ? "" : busca.trim()) + "%";
        try (Connection con = ConexaoDAO.conexaoBD();
             PreparedStatement pstm = con.prepareStatement(sql)) {
            pstm.setString(1, termo);
            pstm.setString(2, termo);
            try (ResultSet rs = pstm.executeQuery()) {
                while (rs.next()) {
                    AlunoDTO aluno = new AlunoDTO();
                    aluno.setCpfAluno(rs.getString("cpf_aluno"));
                    aluno.setNome(rs.getString("nome"));
                    aluno.setDataNascimento(rs.getDate("data_nascimento"));
                    alunos.add(aluno);
                }
            }
        }
        return alunos;
    }

    public AlunoDTO buscarPorCpf(String cpf) throws SQLException {
        String sql = "SELECT cpf_aluno, nome, data_nascimento FROM Aluno WHERE cpf_aluno = ?";
        try (Connection con = ConexaoDAO.conexaoBD();
             PreparedStatement pstm = con.prepareStatement(sql)) {
            pstm.setString(1, cpf);
            try (ResultSet rs = pstm.executeQuery()) {
                if (rs.next()) {
                    AlunoDTO aluno = new AlunoDTO();
                    aluno.setCpfAluno(rs.getString("cpf_aluno"));
                    aluno.setNome(rs.getString("nome"));
                    aluno.setDataNascimento(rs.getDate("data_nascimento"));
                    return aluno;
                }
            }
        }
        return null;
    }

    public boolean atualizarAluno(AlunoDTO aluno) throws SQLException {
        String sql = "UPDATE Aluno SET nome = ?, data_nascimento = ? WHERE cpf_aluno = ?";
        try (Connection con = ConexaoDAO.conexaoBD();
             PreparedStatement pstm = con.prepareStatement(sql)) {
            pstm.setString(1, aluno.getNome());
            pstm.setDate(2, aluno.getDataNascimento());
            pstm.setString(3, aluno.getCpfAluno());
            return pstm.executeUpdate() > 0;
        }
    }

    public boolean deletarAluno(String cpf) throws SQLException {
        String sql = "DELETE FROM Aluno WHERE cpf_aluno = ?";
        try (Connection con = ConexaoDAO.conexaoBD();
             PreparedStatement pstm = con.prepareStatement(sql)) {
            pstm.setString(1, cpf);
            return pstm.executeUpdate() > 0;
        }
    }
}
