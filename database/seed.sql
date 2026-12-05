
-- =====================================================
-- Sistema de Banco de Dados - República DuBodi
-- Disciplina: Banco de Dados I - CSI602
-- Universidade Federal de Ouro Preto - UFOP
-- SGBD: PostgreSQL
-- Arquivo: seed.sql
-- =====================================================


-- =====================================================
-- 1. CADASTRO DOS QUARTOS
-- Dados reais da República DuBodi
-- =====================================================

INSERT INTO QUARTO
(nome_identificador, capacidade_maxima, descricao, comodidades)
VALUES
('Suíte 01', 3, 'Suíte compartilhada',
 'Banheiro privativo, Guarda-roupa, Cama, Mesa de Estudo');

INSERT INTO QUARTO
(nome_identificador, capacidade_maxima, descricao, comodidades)
VALUES
('Suíte 02', 1, 'Suíte individual',
 'Banheiro privativo, Guarda-roupa, Cama, Mesa de Estudo');

INSERT INTO QUARTO
(nome_identificador, capacidade_maxima, descricao, comodidades)
VALUES
('Quarto 01', 2, 'Quarto compartilhado',
 'Guarda-roupa, Cama, Mesa de Estudo');

INSERT INTO QUARTO
(nome_identificador, capacidade_maxima, descricao, comodidades)
VALUES
('Quarto 02', 1, 'Quarto individual',
 'Guarda-roupa, Cama, Mesa de Estudo');


-- =====================================================
-- 2. CADASTRO DOS MORADORES ATUAIS
-- Dados reais da República DuBodi
-- =====================================================

-- Falazada

INSERT INTO MORADOR
(nome_completo, apelido, curso, ano_ingresso,
 ano_saida, data_aceitacao, foto_url, status_hierarquia,
 periodo_ingresso, instituicao, cidade_origem, id_quarto)
VALUES
('Carlos Roberto', 'Falazada', 'Engenharia de Produção',
 2018, NULL, '2019-03-01', '/moradores/falazada.png',
 'Decano', '18.2', 'UFOP', 'Coronel Fabriciano - MG', 4);


-- Talibã

INSERT INTO MORADOR
(nome_completo, apelido, curso, ano_ingresso,
 ano_saida, data_aceitacao, foto_url, status_hierarquia,
 periodo_ingresso, instituicao, cidade_origem, id_quarto)
VALUES
('Luccas Carneiro', 'Talibã', 'Sistemas de Informação',
 2020, NULL, '2021-05-01', '/moradores/taliba.png',
 'Morador', '20.1', 'UFOP', 'Montes Claros - MG', 2);


-- Casado

INSERT INTO MORADOR
(nome_completo, apelido, curso, ano_ingresso,
 ano_saida, data_aceitacao, foto_url, status_hierarquia,
 periodo_ingresso, instituicao, cidade_origem, id_quarto)
VALUES
('Thiago Ker', 'Casado', 'Sistemas de Informação',
 2023, NULL, '2024-11-01', '/moradores/casado.jpeg',
 'Morador', '23.2', 'UFOP', 'Manhumirim - MG', 3);


-- Dory

INSERT INTO MORADOR
(nome_completo, apelido, curso, ano_ingresso,
 ano_saida, data_aceitacao, foto_url, status_hierarquia,
 periodo_ingresso, instituicao, cidade_origem, id_quarto)
VALUES
('Rafael Pereira', 'Dory', 'Sistemas de Informação',
 2024, NULL, '2025-08-01', '/moradores/dory.png',
 'Morador', '24.2', 'UFOP', 'Divinópolis - MG', 1);


-- Chorão

INSERT INTO MORADOR
(nome_completo, apelido, curso, ano_ingresso,
 ano_saida, data_aceitacao, foto_url, status_hierarquia,
 periodo_ingresso, instituicao, cidade_origem, id_quarto)
VALUES
('Davi Zanotti', 'Chorão', 'Sistemas de Informação',
 2025, NULL, '2026-08-01', '/moradores/chorao.jpeg',
 'Semi Bixo', '24.1', 'UFOP', 'Ipatinga - MG', 1);


-- =====================================================
-- 3. CADASTRO DOS EX-MORADORES
-- Dados fictícios para demonstração acadêmica
-- =====================================================

INSERT INTO MORADOR
(nome_completo, apelido, curso, ano_ingresso,
 ano_saida, data_aceitacao, foto_url, status_hierarquia,
 periodo_ingresso, instituicao, cidade_origem, id_quarto)
VALUES
('Ex-morador Teste 01', 'Veterano Teste 01',
 'Engenharia de Computação', 2015, 2020,
 '2016-03-01', NULL, 'Ex-morador',
 '15.1', 'UFOP', NULL, NULL);


INSERT INTO MORADOR
(nome_completo, apelido, curso, ano_ingresso,
 ano_saida, data_aceitacao, foto_url, status_hierarquia,
 periodo_ingresso, instituicao, cidade_origem, id_quarto)
VALUES
('Ex-morador Teste 02', 'Veterano Teste 02',
 'Sistemas de Informação', 2017, 2022,
 '2018-08-01', NULL, 'Ex-morador',
 '17.2', 'UFOP', NULL, NULL);


INSERT INTO MORADOR
(nome_completo, apelido, curso, ano_ingresso,
 ano_saida, data_aceitacao, foto_url, status_hierarquia,
 periodo_ingresso, instituicao, cidade_origem, id_quarto)
VALUES
('Ex-morador Teste 03', 'Veterano Teste 03',
 'Engenharia de Produção', 2019, 2024,
 '2020-03-01', NULL, 'Ex-morador',
 '19.1', 'UFOP', NULL, NULL);


-- =====================================================
-- 4. CADASTRO DAS CONTAS DE ACESSO
-- Contas fictícias para testes acadêmicos
-- Os hashes deverão ser definidos na etapa de login.
-- =====================================================

-- Conta 01: Morador administrador aprovado
-- Vinculada ao Decano Falazada

INSERT INTO CONTA_ACESSO
(nome_exibicao, email, senha_hash, tipo_conta,
 conta_aprovada, id_morador, id_aprovador)
VALUES
('Falazada', 'admin@dubodi.example',
 'HASH_PENDENTE', 'MORADOR', TRUE, 1, NULL);


-- Conta 02: Morador aguardando aprovação
-- Vinculada ao Dory

INSERT INTO CONTA_ACESSO
(nome_exibicao, email, senha_hash, tipo_conta,
 conta_aprovada, id_morador, id_aprovador)
VALUES
('Dory', 'dory@dubodi.example',
 'HASH_PENDENTE', 'MORADOR', FALSE, 4, NULL);


-- Conta 03: Visitante aprovado

INSERT INTO CONTA_ACESSO
(nome_exibicao, email, senha_hash, tipo_conta,
 conta_aprovada, id_morador, id_aprovador)
VALUES
('Visitante Teste', 'visitante@dubodi.example',
 'HASH_PENDENTE', 'VISITANTE', TRUE, NULL, NULL);


-- Conta 04: Ex-morador com conta comum

INSERT INTO CONTA_ACESSO
(nome_exibicao, email, senha_hash, tipo_conta,
 conta_aprovada, id_morador, id_aprovador)
VALUES
('Veterano Teste 01', 'veterano@dubodi.example',
 'HASH_PENDENTE', 'VISITANTE', TRUE, NULL, NULL);


-- Conta 05: Segundo morador aprovado
-- Vinculada ao Talibã e autorizada pelo Falazada

INSERT INTO CONTA_ACESSO
(nome_exibicao, email, senha_hash, tipo_conta,
 conta_aprovada, id_morador, id_aprovador)
VALUES
('Talibã', 'taliba@dubodi.example',
 'HASH_PENDENTE', 'MORADOR', TRUE, 2, 1);


-- =====================================================
-- 5. CADASTRO DOS EVENTOS
-- Fundação real e demais eventos fictícios para testes
-- =====================================================

-- Evento 01: Fundação da República
-- Informação real presente no site institucional

INSERT INTO EVENTO
(titulo, ano, descricao, tipo, aprovado,
 id_conta_criador, id_morador_moderador)
VALUES
('Fundação da República DuBodi', 2010,
 'A República DuBodi foi fundada em 18 de março de 2010.',
 'Fundação', TRUE, 1, NULL);


-- Evento 02: Exemplo fictício aprovado

INSERT INTO EVENTO
(titulo, ano, descricao, tipo, aprovado,
 id_conta_criador, id_morador_moderador)
VALUES
('[TESTE] Confraternização da República', 2024,
 'Evento fictício para testar o histórico da casa.',
 'Confraternização', TRUE, 1, NULL);


-- Evento 03: Exemplo fictício aprovado

INSERT INTO EVENTO
(titulo, ano, descricao, tipo, aprovado,
 id_conta_criador, id_morador_moderador)
VALUES
('[TESTE] Recepção de Calouros', 2026,
 'Evento fictício para demonstrar a recepção de estudantes.',
 'Recepção', TRUE, 5, NULL);


-- Evento 04: Exemplo fictício aguardando aprovação

INSERT INTO EVENTO
(titulo, ano, descricao, tipo, aprovado,
 id_conta_criador, id_morador_moderador)
VALUES
('[TESTE] Encontro de Ex-moradores', 2025,
 'Sugestão fictícia enviada por um ex-morador.',
 'Confraternização', FALSE, 4, NULL);


-- Evento 05: Exemplo fictício aguardando aprovação

INSERT INTO EVENTO
(titulo, ano, descricao, tipo, aprovado,
 id_conta_criador, id_morador_moderador)
VALUES
('[TESTE] Campeonato entre Repúblicas', 2026,
 'Sugestão fictícia enviada por um visitante.',
 'Esporte', FALSE, 3, NULL);


-- =====================================================
-- 6. CADASTRO DAS PARTICIPAÇÕES EM EVENTOS
-- Associações fictícias para testar o relacionamento N:M
-- =====================================================

-- Participantes do evento 02

INSERT INTO PARTICIPACAO_EVENTO
(id_morador, id_evento)
VALUES (1, 2);

INSERT INTO PARTICIPACAO_EVENTO
(id_morador, id_evento)
VALUES (2, 2);

INSERT INTO PARTICIPACAO_EVENTO
(id_morador, id_evento)
VALUES (3, 2);


-- Participantes do evento 03

INSERT INTO PARTICIPACAO_EVENTO
(id_morador, id_evento)
VALUES (1, 3);

INSERT INTO PARTICIPACAO_EVENTO
(id_morador, id_evento)
VALUES (2, 3);

INSERT INTO PARTICIPACAO_EVENTO
(id_morador, id_evento)
VALUES (3, 3);

INSERT INTO PARTICIPACAO_EVENTO
(id_morador, id_evento)
VALUES (4, 3);

INSERT INTO PARTICIPACAO_EVENTO
(id_morador, id_evento)
VALUES (5, 3);


-- Participantes do evento 04

INSERT INTO PARTICIPACAO_EVENTO
(id_morador, id_evento)
VALUES (6, 4);

INSERT INTO PARTICIPACAO_EVENTO
(id_morador, id_evento)
VALUES (7, 4);

INSERT INTO PARTICIPACAO_EVENTO
(id_morador, id_evento)
VALUES (8, 4);


-- =====================================================
-- 7. CADASTRO DOS DEPOIMENTOS
-- Dados fictícios para testar o livro de visitas
-- =====================================================

-- Depoimento 01: Aprovado

INSERT INTO DEPOIMENTO
(vinculo, mensagem, aprovado,
 id_conta_autor, id_morador_moderador)
VALUES
('Visitante',
 '[TESTE] Fui muito bem recebido pelos moradores da casa.',
 TRUE, 3, 1);


-- Depoimento 02: Aprovado

INSERT INTO DEPOIMENTO
(vinculo, mensagem, aprovado,
 id_conta_autor, id_morador_moderador)
VALUES
('Ex-Morador',
 '[TESTE] Guardo boas lembranças da época de república.',
 TRUE, 4, 2);


-- Depoimento 03: Pendente

INSERT INTO DEPOIMENTO
(vinculo, mensagem, aprovado,
 id_conta_autor, id_morador_moderador)
VALUES
('Visitante',
 '[TESTE] Gostaria de conhecer melhor a estrutura da casa.',
 FALSE, 3, NULL);


-- Depoimento 04: Pendente

INSERT INTO DEPOIMENTO
(vinculo, mensagem, aprovado,
 id_conta_autor, id_morador_moderador)
VALUES
('Ex-Morador',
 '[TESTE] Espero participar dos próximos encontros.',
 FALSE, 4, NULL);


-- =====================================================
-- 8. CADASTRO DOS INTERESSADOS EM VISITAS
-- Dados fictícios e telefones não destinados a contato
-- =====================================================

-- Interessado na Suíte 01

INSERT INTO INTERESSADO_VISITA
(nome_interessado, curso_pretendido, telefone_whatsapp,
 observacao, id_quarto_desejado)
VALUES
('Interessado Teste 01', 'Sistemas de Informação',
 '00000000001',
 'Registro fictício para testar interesse na suíte.', 1);


-- Interessado no Quarto 01

INSERT INTO INTERESSADO_VISITA
(nome_interessado, curso_pretendido, telefone_whatsapp,
 observacao, id_quarto_desejado)
VALUES
('Interessado Teste 02', 'Engenharia de Computação',
 '00000000002',
 'Registro fictício para testar interesse no quarto.', 3);


-- Interessado sem preferência de quarto

INSERT INTO INTERESSADO_VISITA
(nome_interessado, curso_pretendido, telefone_whatsapp,
 observacao, id_quarto_desejado)
VALUES
('Interessado Teste 03', 'Engenharia de Produção',
 '00000000003',
 'Registro fictício sem preferência de quarto.', NULL);


-- =====================================================
-- FIM DO POVOAMENTO DO BANCO DE DADOS
-- =====================================================
