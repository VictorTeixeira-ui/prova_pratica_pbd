-- MODELAGEM FÍSICA E ESTRUTURA
CREATE TABLE tb_estudante (
    codigo_estudante INT PRIMARY KEY,
    nome_completo VARCHAR(120) NOT NULL,
    ra_matricula VARCHAR(20) UNIQUE NOT NULL
);

CREATE TABLE tb_docente (
    codigo_docente INT PRIMARY KEY,
    nome_docente VARCHAR(120) NOT NULL
);

CREATE TABLE tb_turma_letiva (
    codigo_turma INT PRIMARY KEY,
    semestre_letivo VARCHAR(10) NOT NULL,
    sigla_turma VARCHAR(20) NOT NULL
);

-- Aqui a matéria recebe as chaves estrangeiras de docente e turma (1:N)
CREATE TABLE tb_materia (
    codigo_materia INT PRIMARY KEY,
    titulo_materia VARCHAR(100) NOT NULL,
    fk_docente INT NOT NULL,
    fk_turma INT NOT NULL,
    FOREIGN KEY (fk_docente) REFERENCES tb_docente(codigo_docente),
    FOREIGN KEY (fk_turma) REFERENCES tb_turma_letiva(codigo_turma)
);

-- Tabela associativa resolvendo o relacionamento N:M entre Estudante e Matéria
CREATE TABLE tb_alocacao_aluno (
    fk_estudante INT,
    fk_materia INT,
    nota_obtida DECIMAL(5,2),
    PRIMARY KEY (fk_estudante, fk_materia),
    FOREIGN KEY (fk_estudante) REFERENCES tb_estudante(codigo_estudante),
    FOREIGN KEY (fk_materia) REFERENCES tb_materia(codigo_materia)
);


-- OTIMIZAÇÃO DE BANCO (Item E da Prova)

-- Criando índices para acelerar as consultas exigidas nos relatórios frequentes
CREATE INDEX idx_nome_materia ON tb_materia(titulo_materia);
CREATE INDEX idx_nota_alocacao ON tb_alocacao_aluno(nota_obtida);

-- INSERÇÃO DE DADOS (Cenário diferente)
INSERT INTO tb_estudante (codigo_estudante, nome_completo, ra_matricula) VALUES
(10, 'Lucas Peixoto', 'RA9001'),
(20, 'Camila Rocha', 'RA9002'),
(30, 'Fernando Souza', 'RA9003');

INSERT INTO tb_docente (codigo_docente, nome_docente) VALUES
(1, 'Prof. Marcos Silva'),
(2, 'Profa. Aline Castro');

INSERT INTO tb_turma_letiva (codigo_turma, semestre_letivo, sigla_turma) VALUES
(100, '2026.1', 'T-NOITE-A'),
(200, '2026.1', 'T-NOITE-B');

INSERT INTO tb_materia (codigo_materia, titulo_materia, fk_docente, fk_turma) VALUES
(501, 'Engenharia de Software', 1, 100),
(502, 'Banco de Dados', 2, 100),
(503, 'Estrutura de Dados', 1, 200);

INSERT INTO tb_alocacao_aluno (fk_estudante, fk_materia, nota_obtida) VALUES
(10, 501, 9.50),
(10, 502, 8.00),
(20, 501, 7.50),
(30, 503, 8.80),
(30, 502, 9.10);

-- CONSULTA DE DESEMPENHO (Item D da Prova)
SELECT 
    E.nome_completo AS "Nome do Aluno",
    M.titulo_materia AS "Disciplina Cursada",
    D.nome_docente AS "Professor",
    A.nota_obtida AS "Média Final"
FROM tb_alocacao_aluno A
INNER JOIN tb_estudante E ON A.fk_estudante = E.codigo_estudante
INNER JOIN tb_materia M ON A.fk_materia = M.codigo_materia
INNER JOIN tb_docente D ON M.fk_docente = D.codigo_docente
ORDER BY E.nome_completo ASC, A.nota_obtida DESC;