CREATE DATABASE IF NOT EXISTS gestao_escolar_web
CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE gestao_escolar_web;

CREATE TABLE IF NOT EXISTS Curso (
    cod_curso INT AUTO_INCREMENT PRIMARY KEY,
    nome_curso VARCHAR(100) NOT NULL,
    carga_horaria INT NOT NULL
);

CREATE TABLE IF NOT EXISTS Aluno (
    cpf_aluno VARCHAR(11) PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    data_nascimento DATE NOT NULL
);

CREATE TABLE IF NOT EXISTS Telefone (
    id_telefone INT AUTO_INCREMENT PRIMARY KEY,
    num_telefone VARCHAR(20) NOT NULL,
    cpf_aluno VARCHAR(11),
    CONSTRAINT fk_telefone_aluno FOREIGN KEY (cpf_aluno)
        REFERENCES Aluno(cpf_aluno)
        ON UPDATE CASCADE ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS Endereco (
    id_endereco INT AUTO_INCREMENT PRIMARY KEY,
    logradouro VARCHAR(150) NOT NULL,
    bairro VARCHAR(100) NOT NULL,
    complemento VARCHAR(100),
    numero INT,
    cep VARCHAR(9) NOT NULL,
    cidade VARCHAR(100) NOT NULL,
    estado VARCHAR(50) NOT NULL,
    cpf_aluno VARCHAR(11),
    CONSTRAINT fk_endereco_aluno FOREIGN KEY (cpf_aluno)
        REFERENCES Aluno(cpf_aluno)
        ON UPDATE CASCADE ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS Matricula (
    cod_matricula INT AUTO_INCREMENT PRIMARY KEY,
    situacao VARCHAR(50) NOT NULL,
    ira INT NOT NULL,
    data_ingresso DATETIME NOT NULL,
    data_conclusao DATETIME,
    cpf_aluno VARCHAR(11),
    cod_curso INT,
    CONSTRAINT fk_matricula_aluno FOREIGN KEY (cpf_aluno)
        REFERENCES Aluno(cpf_aluno)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_matricula_curso FOREIGN KEY (cod_curso)
        REFERENCES Curso(cod_curso)
        ON UPDATE CASCADE ON DELETE RESTRICT
);

INSERT INTO Curso (nome_curso, carga_horaria)
SELECT 'Informática Básica', 80
WHERE NOT EXISTS (SELECT 1 FROM Curso WHERE nome_curso = 'Informática Básica');

INSERT INTO Curso (nome_curso, carga_horaria)
SELECT 'Desenvolvimento Web', 120
WHERE NOT EXISTS (SELECT 1 FROM Curso WHERE nome_curso = 'Desenvolvimento Web');
