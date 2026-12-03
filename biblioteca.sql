
SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";

-- Banco de dados: `biblioteca`
-- --------------------------------------------------------
--  Criações de tabelas
-- --------------------------------------------------------

-- Tabela `autor`
--
CREATE TABLE `autor` (
  `idautor` int(11) NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `nmautor` varchar(64) NOT NULL
)
ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;


-- Tabela `categoria`
--
CREATE TABLE `categoria` (
  `idcategoria` int(11) NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `dscategoria` varchar(64) NOT NULL
)
ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;


-- Tabela `livro`
--
CREATE TABLE `livro` (
  `cdlivro` int(11) NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `nmlivro` varchar(64) NOT NULL,
  `dtpublicacao` date NOT NULL,
  `idautor` int(11) NOT NULL,
  FOREIGN KEY(`idautor`) REFERENCES `autor`(`idautor`)
) 
ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;


-- Tabela `livro_categoria`
--
CREATE TABLE `livro_categoria` (
  `cdlivro` int(11) NOT NULL,
  `idcategoria` int(11) NOT NULL,
  PRIMARY KEY(`cdlivro`, `idcategoria`),
  FOREIGN KEY(`cdlivro`) REFERENCES `livro`(`cdlivro`),
  FOREIGN KEY(`idcategoria`) REFERENCES `categoria`(`idcategoria`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;


-- --------------------------------------------------------
--  Inserções de registros nas tabelas
-- --------------------------------------------------------

-- Registros de `autor`
--
INSERT INTO `autor` (`idautor`, `nmautor`)
  VALUES (NULL, 'Kamome Shirahama'),
          (NULL, 'Saka Mikami'),
          (NULL, 'Machado de Assis'),
          (NULL, 'Aluísio Azevedo'),
          (NULL, 'José de Alencar');
          (NULL, 'George Orwell'),
          (NULL, 'J. R. R. Tolkien'),
          (NULL, 'James Clear'),


-- Registros de `categoria`
--
INSERT INTO `categoria` (`idcategoria`, `dscategoria`)
  VALUES (NULL, 'Fantasia'),
        (NULL, 'Infanto-juvenil'),
        (NULL, 'Internacionais'),
        (NULL, 'Romance'),
        (NULL, 'Clássico'),
        (NULL, 'Auto-ajuda'),
        (NULL, 'Aventura');

-- Registros de `livro`
--
INSERT INTO `livro` (`cdlivro`, `nmlivro`, `dtpublicacao`, `idautor`)
  VALUES (NULL, 'Witch Hat Atelier Vol.1', '2017-01-23', 1),
  VALUES (NULL, 'The Fragrant Flower Blooms With Dignity', '2021-10-20', 2),
  VALUES (NULL, 'Dom Casmurro', '1899-12-01', 3),
  VALUES (NULL, 'Memórias Póstumas de Brás Cubas', '1881-01-01', 3),
  VALUES (NULL, 'O Cortiço', '1890-01-01', 4),
  VALUES (NULL, 'Iracema', '1865-09-26', 5),
  VALUES (NULL, '1984', '1949-06-08', 6),
  VALUES (NULL, 'A Revolução dos Bichos', '1945-08-17', 6),
  VALUES (NULL, 'O Senhor dos Anéis: A Sociedade do Anel', '1954-07-29', 7),
  VALUES (NULL, 'O Senhor dos Anéis: As Duas Torres', '1954-11-11', 7),
  VALUES (NULL, 'O Senhor dos Anéis: O Retorno do Rei', '1955-10-20', 7),
  VALUES (NULL, 'Hábitos Atômicos', '2018-10-16', 8);


-- Registros de `livro_categoria`
--
INSERT INTO `livro_categoria` (`cdlivro`, `idcategoria`)
  VALUES (1, 1),
        (1, 2),
        (1, 3),
        (3, 2),
        (3, 3),
        (4, 4),
        (4, 5),
        (5, 4),
        (5, 5),
        (6, 5),
        (7, 5),
        (8, 3),
        (8, 8),
        (9, 8),
        (9, 3),
        (10, 1),
        (10, 3),
        (10, 7),
        (11, 1),
        (11, 3),
        (11, 7),
        (12, 1),
        (12, 3),
        (12, 7),
        (13, 6),
        (13, 3);

COMMIT;