# Gestão Escolar Web

Projeto acadêmico Java Web baseado no roteiro de Projeto Web com Java do IFPI.

## Tecnologias
- Java 8 ou superior
- Maven
- Apache Tomcat 9
- MySQL 8
- JSP, JDBC, HTML e CSS

## 1. Criar o banco

Abra o MySQL Workbench e execute todo o arquivo `database/gestao_escolar_web.sql`.

## 2. Configurar a conexão

Abra `src/main/java/br/com/ifpi/dao/ConexaoDAO.java` e ajuste:
- URL, caso seu MySQL use outra porta;
- usuário;
- senha.

O projeto vem configurado para `root`, senha `aluno`, porta `3306`, seguindo o exemplo do material. Não deixe essa senha em um sistema publicado.

## 3. Abrir e executar

1. Abra a pasta do projeto no IntelliJ IDEA como projeto Maven.
2. Aguarde o Maven baixar as dependências.
3. Configure o Apache Tomcat 9 no IntelliJ (ou copie o WAR gerado para `tomcat/webapps`).
4. Execute `mvn clean package`.
5. Implante `target/gestao-escolar-web.war` no Tomcat 9.
6. Inicie o Tomcat e acesse `http://localhost:8080/gestao-escolar-web/`.

Se usar Smart Tomcat no IntelliJ, selecione a pasta do projeto como deployment directory e informe o context path `/gestao-escolar-web`.

## Funcionalidades
- Cadastro, listagem/pesquisa, edição e exclusão de cursos.
- Cadastro, listagem/pesquisa, edição e exclusão de alunos.
- Validação básica dos campos e consultas preparadas com `PreparedStatement`.
- Banco com as tabelas Curso, Aluno, Telefone, Endereco e Matricula.

## Observação sobre o modelo
O CPF é a chave primária de Aluno e, por isso, é informado no cadastro. O código do curso é `AUTO_INCREMENT` e é gerado pelo MySQL. As tabelas auxiliares Telefone, Endereco e Matricula seguem o modelo relacional apresentado no material; o CRUD solicitado nesta entrega é de Curso e Aluno.
