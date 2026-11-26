-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 26/11/2026 às 05:51
-- Versão do servidor: 10.11.16-MariaDB
-- Versão do PHP: 8.5.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `loja_tcg`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `chaveamento_torneio`
--

CREATE TABLE `chaveamento_torneio` (
  `id` int(11) NOT NULL,
  `torneio_id` int(11) NOT NULL,
  `rodada` int(11) NOT NULL,
  `mesa` int(11) NOT NULL,
  `jogador1_id` int(11) DEFAULT NULL,
  `jogador2_id` int(11) DEFAULT NULL,
  `vencedor_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `chaveamento_torneio`
--

INSERT INTO `chaveamento_torneio` (`id`, `torneio_id`, `rodada`, `mesa`, `jogador1_id`, `jogador2_id`, `vencedor_id`) VALUES
(1, 2, 1, 1, 2, 3, 2),
(2, 2, 1, 2, 1, 4, 1),
(3, 2, 2, 1, 2, 1, 2),
(4, 3, 1, 1, 2, 1, 1),
(5, 3, 1, 2, 3, 4, 4),
(6, 3, 2, 1, 1, 4, 4),
(7, 4, 1, 1, 4, 3, NULL),
(8, 4, 1, 2, 2, 1, NULL),
(9, 5, 1, 1, 1, 4, 1),
(10, 5, 1, 2, 5, 3, 5),
(11, 5, 1, 3, 2, NULL, 2),
(12, 5, 2, 1, 1, 5, 1),
(13, 5, 2, 2, 2, NULL, 2),
(14, 5, 3, 1, 1, 2, 1);

-- --------------------------------------------------------

--
-- Estrutura para tabela `clientes`
--

CREATE TABLE `clientes` (
  `id` int(11) NOT NULL,
  `nome` varchar(150) NOT NULL,
  `cpf` varchar(14) NOT NULL,
  `telefone` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `data_nascimento` date DEFAULT NULL,
  `pontos_fidelidade` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `clientes`
--

INSERT INTO `clientes` (`id`, `nome`, `cpf`, `telefone`, `email`, `data_nascimento`, `pontos_fidelidade`) VALUES
(1, 'Gabriel Henrique Machado Rodrigues', '549.575.028.46', '+55 (15) 9 9631-7003', 'gabriel3t5g@gmail.com', '2005-09-02', 3),
(2, 'Pedro Pontes', '656.615.499-25', '+19 (51) 98415-1954', 'PedroP01.@gmail.com', '2009-12-15', 9),
(3, 'angelo', '546.516.191-19', '+59 (19) 51951-9199', 'AngeloDefante@gmail.com', '1995-05-12', 9),
(4, 'Diego', '191.912.631-95', '+15 (91) 51919-4623', 'dicareca@gmail.com', '1990-07-06', 9),
(5, 'severino', '549.575.028-46', '(61) 51512-3161', 'sever@gmail.com', '2005-12-12', 3);

-- --------------------------------------------------------

--
-- Estrutura para tabela `compras_fornecedor`
--

CREATE TABLE `compras_fornecedor` (
  `id` int(11) NOT NULL,
  `fornecedor_id` int(11) NOT NULL,
  `data_compra` timestamp NULL DEFAULT current_timestamp(),
  `valor_total` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `compras_fornecedor`
--

INSERT INTO `compras_fornecedor` (`id`, `fornecedor_id`, `data_compra`, `valor_total`) VALUES
(1, 1, '2026-11-19 00:18:44', 0.20),
(2, 2, '2026-11-26 04:27:51', 1.44);

-- --------------------------------------------------------

--
-- Estrutura para tabela `fornecedores`
--

CREATE TABLE `fornecedores` (
  `id` int(11) NOT NULL,
  `nome_empresa` varchar(150) NOT NULL,
  `contato` varchar(100) DEFAULT NULL,
  `telefone` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `fornecedores`
--

INSERT INTO `fornecedores` (`id`, `nome_empresa`, `contato`, `telefone`, `email`) VALUES
(1, 'Panini', 'jorginho', '+55 (18) 9 9984-5671', 'paninicards@gmail.com'),
(2, 'teste 3', 'biros', '(51) 65161-6161', 'dfaasdfawsdfasfsaf');

-- --------------------------------------------------------

--
-- Estrutura para tabela `historico_estoque`
--

CREATE TABLE `historico_estoque` (
  `id` int(11) NOT NULL,
  `produto_id` int(11) NOT NULL,
  `tipo_movimento` varchar(20) NOT NULL,
  `quantidade` int(11) NOT NULL,
  `motivo` varchar(100) DEFAULT NULL,
  `data_movimento` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `historico_estoque`
--

INSERT INTO `historico_estoque` (`id`, `produto_id`, `tipo_movimento`, `quantidade`, `motivo`, `data_movimento`) VALUES
(1, 1, 'ENTRADA', 8, 'Cadastro Inicial', '2026-11-18 23:49:35'),
(2, 1, 'SAIDA', 8, 'Reposição / Ajuste', '2026-11-18 23:56:01'),
(3, 1, 'ENTRADA', 10, 'Reposição / Ajuste', '2026-11-18 23:56:19'),
(4, 1, 'SAIDA', 1, 'Venda #1', '2026-11-19 00:07:26'),
(5, 1, 'SAIDA', 3, 'Venda #2', '2026-11-19 00:08:21'),
(6, 1, 'SAIDA', 4, 'Venda #3', '2026-11-19 00:08:31'),
(7, 1, 'ENTRADA', 30, 'Reposição / Ajuste', '2026-11-19 00:09:17'),
(8, 1, 'SAIDA', 10, 'Venda #4', '2026-11-19 00:09:45'),
(9, 1, 'ENTRADA', 60, 'Reposição / Ajuste', '2026-11-19 00:10:57'),
(10, 1, 'SAIDA', 80, 'Venda #5', '2026-11-19 00:11:38'),
(11, 1, 'ENTRADA', 1, 'Compra Fornecedor #1', '2026-11-19 00:18:44'),
(12, 1, 'ENTRADA', 2, 'Reposição / Ajuste', '2026-11-19 02:29:59'),
(13, 1, 'ENTRADA', 1, 'Reposição / Ajuste', '2026-11-19 02:30:04'),
(14, 2, 'ENTRADA', 7, 'Cadastro Inicial', '2026-11-26 03:06:09'),
(15, 2, 'ENTRADA', 12, 'sla', '2026-11-26 03:31:35'),
(16, 2, 'SAIDA', 16, 'sla', '2026-11-26 03:39:31'),
(17, 1, 'ENTRADA', 12, 'Compra Fornecedor #2', '2026-11-26 04:27:51'),
(18, 2, 'SAIDA', 2, 'Venda #24', '2026-11-26 04:41:56'),
(19, 1, 'SAIDA', 1, 'Venda #25', '2026-11-26 04:48:22');

-- --------------------------------------------------------

--
-- Estrutura para tabela `inscricoes_torneio`
--

CREATE TABLE `inscricoes_torneio` (
  `id` int(11) NOT NULL,
  `torneio_id` int(11) NOT NULL,
  `cliente_id` int(11) NOT NULL,
  `pontos_partida` int(11) DEFAULT 0,
  `colocacao` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `inscricoes_torneio`
--

INSERT INTO `inscricoes_torneio` (`id`, `torneio_id`, `cliente_id`, `pontos_partida`, `colocacao`) VALUES
(1, 1, 1, 3, NULL),
(2, 2, 1, 3, NULL),
(3, 2, 2, 6, 1),
(4, 2, 4, 0, NULL),
(5, 2, 3, 0, NULL),
(6, 3, 3, 0, NULL),
(7, 3, 4, 6, 1),
(8, 3, 1, 3, NULL),
(9, 3, 2, 0, NULL),
(10, 4, 2, 0, NULL),
(11, 4, 1, 0, NULL),
(12, 4, 4, 0, NULL),
(13, 4, 3, 0, NULL),
(14, 5, 1, 9, 1),
(15, 5, 3, 0, NULL),
(16, 5, 4, 0, NULL),
(17, 5, 2, 0, NULL),
(18, 5, 5, 3, NULL);

-- --------------------------------------------------------

--
-- Estrutura para tabela `itens_compra`
--

CREATE TABLE `itens_compra` (
  `id` int(11) NOT NULL,
  `compra_id` int(11) NOT NULL,
  `produto_id` int(11) NOT NULL,
  `quantidade` int(11) NOT NULL,
  `custo_unitario` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `itens_compra`
--

INSERT INTO `itens_compra` (`id`, `compra_id`, `produto_id`, `quantidade`, `custo_unitario`) VALUES
(1, 1, 1, 1, 0.20),
(2, 2, 1, 12, 0.12);

-- --------------------------------------------------------

--
-- Estrutura para tabela `itens_venda`
--

CREATE TABLE `itens_venda` (
  `id` int(11) NOT NULL,
  `venda_id` int(11) NOT NULL,
  `produto_id` int(11) NOT NULL,
  `quantidade` int(11) NOT NULL,
  `preco_unitario` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `itens_venda`
--

INSERT INTO `itens_venda` (`id`, `venda_id`, `produto_id`, `quantidade`, `preco_unitario`) VALUES
(1, 1, 1, 1, 0.30),
(2, 2, 1, 3, 0.30),
(3, 3, 1, 4, 0.30),
(4, 4, 1, 10, 0.30),
(5, 5, 1, 80, 0.30),
(6, 24, 2, 2, 0.30),
(7, 25, 1, 1, 0.30);

-- --------------------------------------------------------

--
-- Estrutura para tabela `produtos`
--

CREATE TABLE `produtos` (
  `id` int(11) NOT NULL,
  `nome` varchar(150) NOT NULL,
  `tipo` varchar(50) NOT NULL,
  `jogo` varchar(50) DEFAULT NULL,
  `colecao_edicao` varchar(100) DEFAULT NULL,
  `numero_carta` varchar(20) DEFAULT NULL,
  `idioma` varchar(30) DEFAULT NULL,
  `estado_conservacao` varchar(30) DEFAULT NULL,
  `preco_venda` decimal(10,2) NOT NULL,
  `quantidade_estoque` int(11) NOT NULL DEFAULT 0,
  `estoque_minimo` int(11) NOT NULL DEFAULT 5,
  `imagem_path` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `produtos`
--

INSERT INTO `produtos` (`id`, `nome`, `tipo`, `jogo`, `colecao_edicao`, `numero_carta`, `idioma`, `estado_conservacao`, `preco_venda`, `quantidade_estoque`, `estoque_minimo`, `imagem_path`) VALUES
(1, 'Fraxure', 'Carta', 'Pokemon', 'Fábulas Nebulosas', '(045/064)', 'Portugues', 'Lightly Played (LP)', 0.30, 17, 5, 'C:\\Users\\gabri\\Downloads\\fraxure bd.jpg'),
(2, 'axew', 'Carta', 'Pokemon', NULL, NULL, 'Portugues', 'Lightly Played', 0.30, 1, 4, NULL);

-- --------------------------------------------------------

--
-- Estrutura para tabela `torneios`
--

CREATE TABLE `torneios` (
  `id` int(11) NOT NULL,
  `nome_evento` varchar(150) NOT NULL,
  `jogo` varchar(50) NOT NULL,
  `data_hora` datetime NOT NULL,
  `limite_participantes` int(11) NOT NULL,
  `taxa_inscricao` decimal(10,2) DEFAULT 0.00,
  `premiacao` text DEFAULT NULL,
  `status` varchar(30) DEFAULT 'Aberto'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `torneios`
--

INSERT INTO `torneios` (`id`, `nome_evento`, `jogo`, `data_hora`, `limite_participantes`, `taxa_inscricao`, `premiacao`, `status`) VALUES
(1, 'PRE-RELEASE REINADO DELTA', 'Pokemon', '2026-11-25 14:00:00', 16, 20.00, 'Boosters + Playmat', 'Finalizado'),
(2, 'Pre-release fogo fantasmagorico', 'Pokemon', '2026-11-26 14:00:00', 4, 20.00, 'Boosters + Playmat', 'Finalizado'),
(3, 'cabaçada', 'Pokemon', '2026-11-25 14:00:00', 8, 20.00, 'Boosters + Playmat', 'Finalizado'),
(4, 'abulubebe', 'Pokemon', '2026-11-25 14:00:00', 8, 20.00, 'Boosters + Playmat', 'Em Andamento'),
(5, 'teste 5', 'Pokémon TCG', '2027-05-12 18:15:00', 8, 30.00, 'mousepad', 'Finalizado');

-- --------------------------------------------------------

--
-- Estrutura para tabela `vendas`
--

CREATE TABLE `vendas` (
  `id` int(11) NOT NULL,
  `cliente_id` int(11) DEFAULT NULL,
  `data_venda` timestamp NULL DEFAULT current_timestamp(),
  `valor_total` decimal(10,2) NOT NULL,
  `desconto` decimal(10,2) DEFAULT 0.00,
  `forma_pagamento` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `vendas`
--

INSERT INTO `vendas` (`id`, `cliente_id`, `data_venda`, `valor_total`, `desconto`, `forma_pagamento`) VALUES
(1, 1, '2026-11-19 00:07:26', 0.30, 0.00, 'Dinheiro'),
(2, NULL, '2026-11-19 00:08:21', 0.90, 0.00, 'Dinheiro'),
(3, NULL, '2026-11-19 00:08:31', 1.20, 0.00, 'Dinheiro'),
(4, 1, '2026-11-19 00:09:45', 3.00, 0.00, 'Dinheiro'),
(5, 1, '2026-11-19 00:11:38', 24.00, 0.00, 'Cartao Debito'),
(6, 1, '2026-11-19 00:23:18', 20.00, 0.00, 'Dinheiro'),
(7, 1, '2026-11-19 00:33:15', 20.00, 0.00, 'Pix'),
(8, 2, '2026-11-19 00:33:38', 20.00, 0.00, 'Dinheiro'),
(9, 4, '2026-11-19 00:33:45', 20.00, 0.00, 'Cartao Debito'),
(10, 3, '2026-11-19 00:33:51', 20.00, 0.00, 'Cartao Credito'),
(11, 3, '2026-11-25 01:26:49', 20.00, 0.00, 'Pix'),
(12, 4, '2026-11-25 01:26:53', 20.00, 0.00, 'Pix'),
(13, 1, '2026-11-25 01:26:56', 20.00, 0.00, 'Pix'),
(14, 2, '2026-11-25 01:26:59', 20.00, 0.00, 'Pix'),
(15, 2, '2026-11-25 04:19:50', 20.00, 0.00, 'Pix'),
(16, 1, '2026-11-25 04:19:53', 20.00, 0.00, 'Pix'),
(17, 4, '2026-11-25 04:19:56', 20.00, 0.00, 'Pix'),
(18, 3, '2026-11-25 04:19:59', 20.00, 0.00, 'Pix'),
(19, 1, '2026-11-26 04:12:12', 30.00, 0.00, 'PIX'),
(20, 3, '2026-11-26 04:12:18', 30.00, 0.00, 'PIX'),
(21, 4, '2026-11-26 04:12:21', 30.00, 0.00, 'PIX'),
(22, 2, '2026-11-26 04:12:25', 30.00, 0.00, 'PIX'),
(23, 5, '2026-11-26 04:12:29', 30.00, 0.00, 'PIX'),
(24, 3, '2026-11-26 04:41:56', 0.60, 0.00, 'PIX'),
(25, 4, '2026-11-26 04:48:22', 0.30, 0.00, 'PIX');

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `chaveamento_torneio`
--
ALTER TABLE `chaveamento_torneio`
  ADD PRIMARY KEY (`id`),
  ADD KEY `torneio_id` (`torneio_id`),
  ADD KEY `jogador1_id` (`jogador1_id`),
  ADD KEY `jogador2_id` (`jogador2_id`),
  ADD KEY `vencedor_id` (`vencedor_id`);

--
-- Índices de tabela `clientes`
--
ALTER TABLE `clientes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `cpf` (`cpf`);

--
-- Índices de tabela `compras_fornecedor`
--
ALTER TABLE `compras_fornecedor`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fornecedor_id` (`fornecedor_id`);

--
-- Índices de tabela `fornecedores`
--
ALTER TABLE `fornecedores`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `historico_estoque`
--
ALTER TABLE `historico_estoque`
  ADD PRIMARY KEY (`id`),
  ADD KEY `produto_id` (`produto_id`);

--
-- Índices de tabela `inscricoes_torneio`
--
ALTER TABLE `inscricoes_torneio`
  ADD PRIMARY KEY (`id`),
  ADD KEY `torneio_id` (`torneio_id`),
  ADD KEY `cliente_id` (`cliente_id`);

--
-- Índices de tabela `itens_compra`
--
ALTER TABLE `itens_compra`
  ADD PRIMARY KEY (`id`),
  ADD KEY `compra_id` (`compra_id`),
  ADD KEY `produto_id` (`produto_id`);

--
-- Índices de tabela `itens_venda`
--
ALTER TABLE `itens_venda`
  ADD PRIMARY KEY (`id`),
  ADD KEY `venda_id` (`venda_id`),
  ADD KEY `produto_id` (`produto_id`);

--
-- Índices de tabela `produtos`
--
ALTER TABLE `produtos`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `torneios`
--
ALTER TABLE `torneios`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `vendas`
--
ALTER TABLE `vendas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `cliente_id` (`cliente_id`);

--
-- AUTO_INCREMENT para tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `chaveamento_torneio`
--
ALTER TABLE `chaveamento_torneio`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT de tabela `clientes`
--
ALTER TABLE `clientes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de tabela `compras_fornecedor`
--
ALTER TABLE `compras_fornecedor`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de tabela `fornecedores`
--
ALTER TABLE `fornecedores`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de tabela `historico_estoque`
--
ALTER TABLE `historico_estoque`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT de tabela `inscricoes_torneio`
--
ALTER TABLE `inscricoes_torneio`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT de tabela `itens_compra`
--
ALTER TABLE `itens_compra`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de tabela `itens_venda`
--
ALTER TABLE `itens_venda`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT de tabela `produtos`
--
ALTER TABLE `produtos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de tabela `torneios`
--
ALTER TABLE `torneios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de tabela `vendas`
--
ALTER TABLE `vendas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- Restrições para tabelas despejadas
--

--
-- Restrições para tabelas `chaveamento_torneio`
--
ALTER TABLE `chaveamento_torneio`
  ADD CONSTRAINT `chaveamento_torneio_ibfk_1` FOREIGN KEY (`torneio_id`) REFERENCES `torneios` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `chaveamento_torneio_ibfk_2` FOREIGN KEY (`jogador1_id`) REFERENCES `clientes` (`id`),
  ADD CONSTRAINT `chaveamento_torneio_ibfk_3` FOREIGN KEY (`jogador2_id`) REFERENCES `clientes` (`id`),
  ADD CONSTRAINT `chaveamento_torneio_ibfk_4` FOREIGN KEY (`vencedor_id`) REFERENCES `clientes` (`id`);

--
-- Restrições para tabelas `compras_fornecedor`
--
ALTER TABLE `compras_fornecedor`
  ADD CONSTRAINT `compras_fornecedor_ibfk_1` FOREIGN KEY (`fornecedor_id`) REFERENCES `fornecedores` (`id`);

--
-- Restrições para tabelas `historico_estoque`
--
ALTER TABLE `historico_estoque`
  ADD CONSTRAINT `historico_estoque_ibfk_1` FOREIGN KEY (`produto_id`) REFERENCES `produtos` (`id`);

--
-- Restrições para tabelas `inscricoes_torneio`
--
ALTER TABLE `inscricoes_torneio`
  ADD CONSTRAINT `inscricoes_torneio_ibfk_1` FOREIGN KEY (`torneio_id`) REFERENCES `torneios` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `inscricoes_torneio_ibfk_2` FOREIGN KEY (`cliente_id`) REFERENCES `clientes` (`id`);

--
-- Restrições para tabelas `itens_compra`
--
ALTER TABLE `itens_compra`
  ADD CONSTRAINT `itens_compra_ibfk_1` FOREIGN KEY (`compra_id`) REFERENCES `compras_fornecedor` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `itens_compra_ibfk_2` FOREIGN KEY (`produto_id`) REFERENCES `produtos` (`id`);

--
-- Restrições para tabelas `itens_venda`
--
ALTER TABLE `itens_venda`
  ADD CONSTRAINT `itens_venda_ibfk_1` FOREIGN KEY (`venda_id`) REFERENCES `vendas` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `itens_venda_ibfk_2` FOREIGN KEY (`produto_id`) REFERENCES `produtos` (`id`);

--
-- Restrições para tabelas `vendas`
--
ALTER TABLE `vendas`
  ADD CONSTRAINT `vendas_ibfk_1` FOREIGN KEY (`cliente_id`) REFERENCES `clientes` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
