USE MusicHubTarde;
GO

-- =====================================================================
-- 1. USUARIOS
-- =====================================================================
-- 1: Administrador | 2..5: Ouvintes da tela de Listagem | 6..37: Artistas
INSERT INTO Usuario (Nome, Email, Senha, CaminhoFoto) VALUES
('Administrador MusicHub', 'admin@musichub.com', 'hash_admin_2026', '/img/users/admin.png'),
('Maria Silva', 'maria_silva@gmail.com', 'hash_maria_123', '/img/users/maria_silva.png'),
('João Neto', 'joaoneto00_@gmail.com', 'hash_joao_123', '/img/users/joao_neto.png'),
('Pedro Henrique', 'phenrique7@gmail.com', 'hash_pedro_123', '/img/users/pedro_henrique.png'),
('Julia Batista', 'juubatista@gmail.com', 'hash_julia_123', '/img/users/julia_batista.png'),
-- Artistas (precisam existir em Usuario -> Ouvinte -> Artista conforme o DDL)
('Pantera', 'pantera@musichub.com', 'hash_artista_06', '/img/artistas/pantera.jpg'),
('Linkin Park', 'linkinpark@musichub.com', 'hash_artista_07', '/img/artistas/linkin_park.jpg'),
('Avenged Sevenfold', 'avenged@musichub.com', 'hash_artista_08', '/img/artistas/avenged.jpg'),
('Iron Maiden', 'ironmaiden@musichub.com', 'hash_artista_09', '/img/artistas/iron_maiden.jpg'),
('Metallica', 'metallica@musichub.com', 'hash_artista_10', '/img/artistas/metallica.jpg'),
('Ozzy Ousborne', 'ozzy@musichub.com', 'hash_artista_11', '/img/artistas/ozzy.jpg'),
('Raça negra', 'racanegra@musichub.com', 'hash_artista_12', '/img/artistas/raca_negra.jpg'),
('Grupo revelação', 'revelacao@musichub.com', 'hash_artista_13', '/img/artistas/revelacao.jpg'),
('Fundo de quintal', 'fundodequintal@musichub.com', 'hash_artista_14', '/img/artistas/fundo_quintal.jpg'),
('Xande de pilares', 'xandedepilares@musichub.com', 'hash_artista_15', '/img/artistas/xande.jpg'),
('MC IG', 'mcig@musichub.com', 'hash_artista_16', '/img/artistas/mc_ig.jpg'),
('MC Ryan SP', 'mcryansp@musichub.com', 'hash_artista_17', '/img/artistas/mc_ryan_sp.jpg'),
('MC negão original', 'mcnegaooriginal@musichub.com', 'hash_artista_18', '/img/artistas/mc_negao.jpg'),
('MC meno K', 'mcmenok@musichub.com', 'hash_artista_19', '/img/artistas/mc_meno_k.jpg'),
('Drake', 'drake@musichub.com', 'hash_artista_20', '/img/artistas/drake.jpg'),
('Michael Jackson', 'michaeljackson@musichub.com', 'hash_artista_21', '/img/artistas/mj.jpg'),
('Deftones', 'deftones@musichub.com', 'hash_artista_22', '/img/artistas/deftones.jpg'),
('Tyler, The Creator', 'tyler@musichub.com', 'hash_artista_23', '/img/artistas/tyler.jpg'),
('Preta Gil', 'pretagil@musichub.com', 'hash_artista_24', '/img/artistas/preta_gil.jpg'),
('Toquinho', 'toquinho@musichub.com', 'hash_artista_25', '/img/artistas/toquinho.jpg'),
('The Rolling Stones', 'rollingstones@musichub.com', 'hash_artista_26', '/img/artistas/rolling_stones.jpg'),
('Coldplay', 'coldplay@musichub.com', 'hash_artista_27', '/img/artistas/coldplay.jpg'),
('MC Livinho', 'mclivinho@musichub.com', 'hash_artista_28', '/img/artistas/mc_livinho.jpg'),
('Menos é Mais', 'menosemais@musichub.com', 'hash_artista_29', '/img/artistas/menos_e_mais.jpg'),
('Bon jovi', 'bonjovi@musichub.com', 'hash_artista_30', '/img/artistas/bon_jovi.jpg'),
('BTS', 'bts@musichub.com', 'hash_artista_31', '/img/artistas/bts.jpg'),
('Marília Mendonça', 'mariliamendonca@musichub.com', 'hash_artista_32', '/img/artistas/marilia.jpg'),
('Orochi', 'orochi@musichub.com', 'hash_artista_33', '/img/artistas/orochi.jpg'),
('Péricles', 'pericles@musichub.com', 'hash_artista_34', '/img/artistas/pericles.jpg'),
('Henrique & Juliano', 'henriqueejuliano@musichub.com', 'hash_artista_35', '/img/artistas/henrique_juliano.jpg'),
('Panda', 'panda@musichub.com', 'hash_artista_36', '/img/artistas/panda.jpg'),
('Mc Jacaré', 'mcjacare@musichub.com', 'hash_artista_37', '/img/artistas/mc_jacare.jpg');
GO

-- =====================================================================
-- 2. ADMINISTRADOR
-- =====================================================================
INSERT INTO Administrador (IdAdmin, NIF, NivelAcesso) VALUES
(1, '82342640447', 'AdministradorGeral');
GO

-- =====================================================================
-- 3. OUVINTES
-- =====================================================================
INSERT INTO Ouvinte (IdOuvinte, Nome, Telefone, DataNascimento, CodVerifEmail, EmailVerificado) VALUES
(2, 'Maria Silva', '11982342640', '2001-04-15', 'MS2026', 1),
(3, 'João Neto', '11930878232', '1999-08-22', 'JN2026', 1),
(4, 'Pedro Henrique', '11964480791', '2002-01-10', 'PH2026', 1),
(5, 'Julia Batista', '11968490470', '2003-11-05', 'JB2026', 1),
-- Perfis base dos artistas
(6, 'Pantera', NULL, NULL, 'AR0006', 1),
(7, 'Linkin Park', NULL, NULL, 'AR0007', 1),
(8, 'Avenged Sevenfold', NULL, NULL, 'AR0008', 1),
(9, 'Iron Maiden', NULL, NULL, 'AR0009', 1),
(10, 'Metallica', NULL, NULL, 'AR0010', 1),
(11, 'Ozzy Ousborne', NULL, NULL, 'AR0011', 1),
(12, 'Raça negra', NULL, NULL, 'AR0012', 1),
(13, 'Grupo revelação', NULL, NULL, 'AR0013', 1),
(14, 'Fundo de quintal', NULL, NULL, 'AR0014', 1),
(15, 'Xande de pilares', NULL, NULL, 'AR0015', 1),
(16, 'MC IG', NULL, NULL, 'AR0016', 1),
(17, 'MC Ryan SP', NULL, NULL, 'AR0017', 1),
(18, 'MC negão original', NULL, NULL, 'AR0018', 1),
(19, 'MC meno K', NULL, NULL, 'AR0019', 1),
(20, 'Drake', NULL, NULL, 'AR0020', 1),
(21, 'Michael Jackson', NULL, NULL, 'AR0021', 1),
(22, 'Deftones', NULL, NULL, 'AR0022', 1),
(23, 'Tyler, The Creator', NULL, NULL, 'AR0023', 1),
(24, 'Preta Gil', NULL, NULL, 'AR0024', 1),
(25, 'Toquinho', NULL, NULL, 'AR0025', 1),
(26, 'The Rolling Stones', NULL, NULL, 'AR0026', 1),
(27, 'Coldplay', NULL, NULL, 'AR0027', 1),
(28, 'MC Livinho', NULL, NULL, 'AR0028', 1),
(29, 'Menos é Mais', NULL, NULL, 'AR0029', 1),
(30, 'Bon jovi', NULL, NULL, 'AR0030', 1),
(31, 'BTS', NULL, NULL, 'AR0031', 1),
(32, 'Marília Mendonça', NULL, NULL, 'AR0032', 1),
(33, 'Orochi', NULL, NULL, 'AR0033', 1),
(34, 'Péricles', NULL, NULL, 'AR0034', 1),
(35, 'Henrique & Juliano', NULL, NULL, 'AR0035', 1),
(36, 'Panda', NULL, NULL, 'AR0036', 1),
(37, 'Mc Jacaré', NULL, NULL, 'AR0037', 1);
GO

-- =====================================================================
-- 4. ARTISTAS
-- =====================================================================
INSERT INTO Artista (IdArtista, Nome, Descricao, CaminhoFoto) VALUES
(6, 'Pantera', 'Banda norte-americana de groove/heavy metal.', '/img/artistas/pantera.jpg'),
(7, 'Linkin Park', 'Banda norte-americana de rock alternativo e nu metal.', '/img/artistas/linkin_park.jpg'),
(8, 'Avenged Sevenfold', 'Banda norte-americana de heavy metal.', '/img/artistas/avenged.jpg'),
(9, 'Iron Maiden', 'Banda britânica pioneira do heavy metal.', '/img/artistas/iron_maiden.jpg'),
(10, 'Metallica', 'Banda norte-americana de thrash e heavy metal.', '/img/artistas/metallica.jpg'),
(11, 'Ozzy Ousborne', 'Vocalista e compositor britânico de heavy metal.', '/img/artistas/ozzy.jpg'),
(12, 'Raça negra', 'Grupo brasileiro de samba e pagode romântico.', '/img/artistas/raca_negra.jpg'),
(13, 'Grupo revelação', 'Grupo carioca de pagode e samba.', '/img/artistas/revelacao.jpg'),
(14, 'Fundo de quintal', 'Grupo tradicional de samba do Rio de Janeiro.', '/img/artistas/fundo_quintal.jpg'),
(15, 'Xande de pilares', 'Cantor e compositor brasileiro de samba e pagode.', '/img/artistas/xande.jpg'),
(16, 'MC IG', 'Cantor e compositor de funk paulista.', '/img/artistas/mc_ig.jpg'),
(17, 'MC Ryan SP', 'Cantor de funk de São Paulo.', '/img/artistas/mc_ryan_sp.jpg'),
(18, 'MC negão original', 'Cantor e compositor de funk.', '/img/artistas/mc_negao.jpg'),
(19, 'MC meno K', 'Cantor brasileiro de funk.', '/img/artistas/mc_meno_k.jpg'),
(20, 'Drake', 'Rapper, cantor e compositor canadense.', '/img/artistas/drake.jpg'),
(21, 'Michael Jackson', 'Cantor, compositor e dançarino norte-americano.', '/img/artistas/mj.jpg'),
(22, 'Deftones', 'Banda norte-americana de metal alternativo.', '/img/artistas/deftones.jpg'),
(23, 'Tyler, The Creator', 'Rapper e produtor musical norte-americano.', '/img/artistas/tyler.jpg'),
(24, 'Preta Gil', 'Cantora e apresentadora brasileira.', '/img/artistas/preta_gil.jpg'),
(25, 'Toquinho', 'Violonista, cantor e compositor brasileiro de MPB.', '/img/artistas/toquinho.jpg'),
(26, 'The Rolling Stones', 'Banda britânica de rock.', '/img/artistas/rolling_stones.jpg'),
(27, 'Coldplay', 'Banda britânica de pop rock e rock alternativo.', '/img/artistas/coldplay.jpg'),
(28, 'MC Livinho', 'Cantor e compositor brasileiro de funk.', '/img/artistas/mc_livinho.jpg'),
(29, 'Menos é Mais', 'Grupo brasileiro de pagode.', '/img/artistas/menos_e_mais.jpg'),
(30, 'Bon jovi', 'Banda norte-americana de hard rock.', '/img/artistas/bon_jovi.jpg'),
(31, 'BTS', 'Grupo sul-coreano de K-pop.', '/img/artistas/bts.jpg'),
(32, 'Marília Mendonça', 'Cantora e compositora brasileira de sertanejo.', '/img/artistas/marilia.jpg'),
(33, 'Orochi', 'Rapper e compositor brasileiro.', '/img/artistas/orochi.jpg'),
(34, 'Péricles', 'Cantor brasileiro de samba e pagode.', '/img/artistas/pericles.jpg'),
(35, 'Henrique & Juliano', 'Dupla brasileira de música sertaneja.', '/img/artistas/henrique_juliano.jpg'),
(36, 'Panda', 'Cantor brasileiro de sertanejo.', '/img/artistas/panda.jpg'),
(37, 'Mc Jacaré', 'Cantor brasileiro de funk.', '/img/artistas/mc_jacare.jpg');
GO

-- =====================================================================
-- 5. ALBUNS (IdMusica NULL inicialmente por conta da FK circular)
-- =====================================================================
INSERT INTO Album (IdArtista, IdMusica, Titulo, DataLancamento, Genero, CaminhoFoto) VALUES
(6,  NULL, 'Cowboys from hell', '1990-07-24', 'Heavy Metal', '/img/albuns/cowboys_from_hell.jpg'),
(7,  NULL, 'Hybrid Theory', '2000-10-24', 'Nu Metal', '/img/albuns/hybrid_theory.jpg'),
(8,  NULL, 'Hail to the king', '2013-08-23', 'Heavy Metal', '/img/albuns/hail_to_the_king.jpg'),
(9,  NULL, 'Piece of Mind', '1983-05-16', 'Heavy Metal', '/img/albuns/piece_of_mind.jpg'),
(10, NULL, 'Black Album', '1991-08-12', 'Heavy Metal', '/img/albuns/black_album.jpg'),
(11, NULL, 'No more tears', '1991-09-17', 'Heavy Metal', '/img/albuns/no_more_tears.jpg'),
(12, NULL, 'Raça negra', '1992-01-01', 'Pagode', '/img/albuns/raca_negra.jpg'),
(13, NULL, 'Grupo revelação', '2002-01-01', 'Pagode', '/img/albuns/grupo_revelacao.jpg'),
(14, NULL, 'Fundo de quintal', '1988-01-01', 'Samba', '/img/albuns/fundo_de_quintal.jpg'),
(16, NULL, 'Ninguém Tá Puro!', '2023-11-10', 'Funk', '/img/albuns/ninguem_ta_puro.jpg'),
(17, NULL, 'Posso até não te dar flores', '2024-03-15', 'Funk', '/img/albuns/posso_ate_nao_te_dar_flores.jpg'),
(18, NULL, 'Cuida do pet', '2025-01-20', 'Funk', '/img/albuns/cuida_do_pet.jpg'),
(19, NULL, 'Pra não esquecer de mim', '2024-07-10', 'Funk', '/img/albuns/pra_nao_esquecer_de_mim.jpg'),
(20, NULL, 'Views', '2016-04-29', 'Hip-Hop', '/img/albuns/views.jpg'),
(21, NULL, 'Thriller', '1982-11-30', 'Pop', '/img/albuns/thriller.jpg'),
(22, NULL, 'Saturday Night Wrist', '2006-10-31', 'Alternative Metal', '/img/albuns/saturday_night_wrist.jpg'),
(23, NULL, 'Flower Boy', '2017-07-21', 'Hip-Hop', '/img/albuns/flower_boy.jpg'),
(24, NULL, 'Prét-A-Porter', '2003-08-01', 'Pop / MPB', '/img/albuns/pret_a_porter.jpg'),
(25, NULL, 'Aquarela', '1983-01-01', 'MPB', '/img/albuns/aquarela.jpg'),
(26, NULL, 'Aftermath', '1966-04-15', 'Rock', '/img/albuns/aftermath.jpg'),
(27, NULL, 'Parachutes', '2000-07-10', 'Pop Rock', '/img/albuns/parachutes.jpg'),
(33, NULL, 'Vida Cara', '2022-11-16', 'Rap / Trap', '/img/albuns/vida_cara.jpg');
GO

-- =====================================================================
-- 6. MUSICAS
-- =====================================================================
INSERT INTO Musica (IdAlbum, IdArtista, Titulo, Duracao, Favorito, DataLancamento, Letra) VALUES
-- Playlist: Academia (1 a 6)
(1,    6,  'Cowboys from hell', '00:04:02', 0, '1990-07-24', NULL),
(2,    7,  'One step closer', '00:02:36', 0, '2000-10-24', NULL),
(3,    8,  'Hail to the king', '00:05:14', 0, '2013-08-23', NULL),
(4,    9,  'The Trooper', '00:04:12', 0, '1983-05-16', NULL),
(5,    10, 'Sad but true', '00:05:25', 0, '1991-08-12', NULL),
(6,    11, 'No more tears', '00:07:24', 0, '1991-09-17', NULL),
-- Playlist: Pagodinho na Praia (7 a 10)
(7,    12, 'Cheia de manias', '00:03:31', 0, '1992-01-01', NULL),
(8,    13, 'Deixa acontecer', '00:03:39', 0, '2002-01-01', NULL),
(9,    14, 'O show tem que continuar', '00:05:14', 0, '1988-01-01', NULL),
(NULL, 15, 'Coração radiante', '00:04:12', 0, '2014-01-01', NULL), -- "Sem albúm" na tela
-- Playlist: Funk de cria (11 a 14)
(10,   16, 'Noite Fria', '00:02:40', 1, '2023-11-10', NULL),
(11,   17, 'Posso até não te dar flores', '00:02:37', 0, '2024-03-15', NULL),
(12,   18, 'Cuida do pet', '00:07:39', 0, '2025-01-20', NULL),
(13,   19, 'Pra não esquecer de mim', '00:03:12', 0, '2024-07-10', NULL),
-- Músicas Favoritas / Início (15 a 19)
(14,   20, 'Hotling bling', '00:04:27', 1, '2016-04-29', NULL),
(15,   21, 'Billie jean', '00:04:52', 1, '1982-11-30', NULL),
(16,   22, 'Cherry waves', '00:05:52', 1, '2006-10-31', NULL),
(17,   23, 'See you again', '00:03:00', 1, '2017-07-21', NULL),
(18,   24, 'Sinais de fogo', '00:03:36', 1, '2003-08-01', NULL),
-- Playlist: Estudos (20 a 23; Cherry waves [17] e See you again [18] já cadastradas acima)
(5,    10, 'The Unforgiven', '00:06:27', 0, '1991-08-12', NULL),
(19,   25, 'Aquarela', '00:04:16', 0, '1983-01-01', NULL),
(20,   26, 'Paint it black', '00:03:46', 0, '1966-04-15', NULL),
(21,   27, 'Sparks', '00:03:36', 0, '2000-07-10', NULL),
-- Tela Buscar (Buscas recentes e Mais pesquisadas)
(NULL, 34, 'Melhor Eu Ir', '00:03:45', 0, '2015-05-01', NULL),
(NULL, 36, 'Eu Te Seguro', '00:03:18', 0, '2025-02-10', NULL),
(NULL, 35, 'Ele Quer Ser Eu', '00:02:55', 0, '2024-09-12', NULL),
(NULL, 37, 'Carnívoro', '00:03:10', 0, '2025-06-01', NULL);
GO

-- Atualizando a faixa principal de cada Álbum (FK circular)
UPDATE Album SET IdMusica = 1  WHERE IdAlbum = 1;
UPDATE Album SET IdMusica = 2  WHERE IdAlbum = 2;
UPDATE Album SET IdMusica = 3  WHERE IdAlbum = 3;
UPDATE Album SET IdMusica = 4  WHERE IdAlbum = 4;
UPDATE Album SET IdMusica = 5  WHERE IdAlbum = 5;
UPDATE Album SET IdMusica = 6  WHERE IdAlbum = 6;
UPDATE Album SET IdMusica = 7  WHERE IdAlbum = 7;
UPDATE Album SET IdMusica = 8  WHERE IdAlbum = 8;
UPDATE Album SET IdMusica = 9  WHERE IdAlbum = 9;
UPDATE Album SET IdMusica = 11 WHERE IdAlbum = 10;
UPDATE Album SET IdMusica = 12 WHERE IdAlbum = 11;
UPDATE Album SET IdMusica = 13 WHERE IdAlbum = 12;
UPDATE Album SET IdMusica = 14 WHERE IdAlbum = 13;
UPDATE Album SET IdMusica = 15 WHERE IdAlbum = 14;
UPDATE Album SET IdMusica = 16 WHERE IdAlbum = 15;
UPDATE Album SET IdMusica = 17 WHERE IdAlbum = 16;
UPDATE Album SET IdMusica = 18 WHERE IdAlbum = 17;
UPDATE Album SET IdMusica = 19 WHERE IdAlbum = 18;
UPDATE Album SET IdMusica = 21 WHERE IdAlbum = 19;
UPDATE Album SET IdMusica = 22 WHERE IdAlbum = 20;
UPDATE Album SET IdMusica = 23 WHERE IdAlbum = 21;
GO

-- =====================================================================
-- 7. ARTISTA_ALBUM
-- =====================================================================
INSERT INTO Artista_Album (IdArtista, IdAlbum) VALUES
(6, 1), (7, 2), (8, 3), (9, 4), (10, 5), (11, 6),
(12, 7), (13, 8), (14, 9), (16, 10), (17, 11), (18, 12),
(19, 13), (20, 14), (21, 15), (22, 16), (23, 17), (24, 18),
(25, 19), (26, 20), (27, 21), (33, 22);
GO

-- =====================================================================
-- 8. PLAYLISTS (Usuária Maria Silva - IdUsuario = 2)
-- =====================================================================
INSERT INTO Playlist (IdUsuario, IdMusica, Nome, CaminhoFoto) VALUES
(2, 1,  'Academia', '/img/playlists/academia.jpg'),
(2, 7,  'Pagodinho na Praia', '/img/playlists/pagodinho_praia.jpg'),
(2, 11, 'Funk de cria', '/img/playlists/funk_de_cria.jpg'),
(2, 20, 'Estudos', '/img/playlists/estudos.jpg');
GO

-- =====================================================================
-- 9. PLAYLIST_MUSICA
-- =====================================================================
INSERT INTO Playlist_Musica (IdPlaylist, IdMusica) VALUES
-- 1: Academia
(1, 1), (1, 2), (1, 3), (1, 4), (1, 5), (1, 6),
-- 2: Pagodinho na Praia
(2, 7), (2, 8), (2, 9), (2, 10),
-- 3: Funk de cria
(3, 11), (3, 12), (3, 13), (3, 14),
-- 4: Estudos
(4, 20), (4, 21), (4, 22), (4, 17), (4, 18), (4, 23);
GO

-- =====================================================================
-- 10. FAVORITO (6 músicas da tela "Músicas favoritas")
-- =====================================================================
INSERT INTO Favorito (IdMusica, IdUsuario) VALUES
(15, 2), -- Hotling bling
(16, 2), -- Billie jean
(11, 2), -- Noite Fria
(17, 2), -- Cherry waves
(18, 2), -- See you again
(19, 2); -- Sinais de fogo
GO

-- =====================================================================
-- 11. FAVORITO_MUSICA
-- =====================================================================
INSERT INTO Favorito_Musica (IdFavorito, IdMusica) VALUES
(1, 15),
(2, 16),
(3, 11),
(4, 17),
(5, 18),
(6, 19);
GO

-- =====================================================================
-- 12. HISTORICO (Reproduções e buscas recentes)
-- =====================================================================
INSERT INTO Historico (IdUsuario, IdMusica, DataReproducao) VALUES
(2, 15, '2025-05-14 10:20:00'),
(2, 16, '2025-08-17 15:40:00'),
(2, 11, '2025-10-26 19:05:00'),
(2, 17, '2025-12-31 22:10:00'),
(2, 18, '2026-01-25 14:30:00'),
(2, 19, '2026-02-04 18:15:00'),
(2, 27, '2026-12-06 21:00:00'),
(2, 24, '2026-12-06 21:10:00');
GO

-- =====================================================================
-- 13. ARTISTA SEGUIDO (Aba "Artistas" da Biblioteca - 6 artistas)
-- =====================================================================
INSERT INTO ArtistaSeguido (IdUsuario, IdArtista) VALUES
(2, 28), -- MC Livinho
(2, 29), -- Menos é Mais
(2, 30), -- Bon jovi
(2, 31), -- BTS
(2, 32), -- Marília Mendonça
(2, 33); -- Orochi
GO

-- =====================================================================
-- 14. ALTERANDO O CAMINHO FOTO DOS USUARIOS
-- =====================================================================

UPDATE Usuario SET CaminhoFoto = '/imgs/Icone perfil.svg' WHERE IdUsuario = 1; -- Administrador MusicHub
UPDATE Usuario SET CaminhoFoto = '/imgs/pantera.jpg' WHERE IdUsuario = 6; -- Pantera
UPDATE Usuario SET CaminhoFoto = '/imgs/linkin_park.jpg' WHERE IdUsuario = 7; -- Linkin Park
UPDATE Usuario SET CaminhoFoto = '/imgs/avenged.jpg' WHERE IdUsuario = 8; -- Avenged Sevenfold
UPDATE Usuario SET CaminhoFoto = '/imgs/iron_maiden.jpg' WHERE IdUsuario = 9; -- Iron Maiden
UPDATE Usuario SET CaminhoFoto = '/imgs/metallica.jpg' WHERE IdUsuario = 10; -- Metallica
UPDATE Usuario SET CaminhoFoto = '/imgs/ozzy.jpg' WHERE IdUsuario = 11; -- Ozzy Ousborne
UPDATE Usuario SET CaminhoFoto = '/imgs/raca_negra.jpg' WHERE IdUsuario = 12; -- Raça negra
UPDATE Usuario SET CaminhoFoto = '/imgs/revelacao.jpg' WHERE IdUsuario = 13; -- Grupo revelação
UPDATE Usuario SET CaminhoFoto = '/imgs/fundo_de_quintal.jpg' WHERE IdUsuario = 14; -- Fundo de quintal
UPDATE Usuario SET CaminhoFoto = '/imgs/xande.jpg' WHERE IdUsuario = 15; -- Xande de pilares
UPDATE Usuario SET CaminhoFoto = '/imgs/mc_ig.jpg' WHERE IdUsuario = 16; -- MC IG
UPDATE Usuario SET CaminhoFoto = '/imgs/mc_ryan_sp.jpg' WHERE IdUsuario = 17; -- MC Ryan SP
UPDATE Usuario SET CaminhoFoto = '/imgs/mc_negao.jpg' WHERE IdUsuario = 18; -- MC negão original
UPDATE Usuario SET CaminhoFoto = '/imgs/mc_meno_k.jpg' WHERE IdUsuario = 19; -- MC meno K
UPDATE Usuario SET CaminhoFoto = '/imgs/drake.jpg' WHERE IdUsuario = 20; -- Drake
UPDATE Usuario SET CaminhoFoto = '/imgs/mj.jpg' WHERE IdUsuario = 21; -- Michael Jackson
UPDATE Usuario SET CaminhoFoto = '/imgs/deftones.jpg' WHERE IdUsuario = 22; -- Deftones
UPDATE Usuario SET CaminhoFoto = '/imgs/tyler.jpg' WHERE IdUsuario = 23; -- Tyler, The Creator
UPDATE Usuario SET CaminhoFoto = '/imgs/preta_gil.jpg' WHERE IdUsuario = 24; -- Preta Gil
UPDATE Usuario SET CaminhoFoto = '/imgs/toquinho.jpg' WHERE IdUsuario = 25; -- Toquinho
UPDATE Usuario SET CaminhoFoto = '/imgs/rolling_stones.jpg' WHERE IdUsuario = 26; -- The Rolling Stones
UPDATE Usuario SET CaminhoFoto = '/imgs/coldplay.jpg' WHERE IdUsuario = 27; -- Coldplay
UPDATE Usuario SET CaminhoFoto = '/imgs/MC_Livinho.png' WHERE IdUsuario = 28; -- MC Livinho
UPDATE Usuario SET CaminhoFoto = '/imgs/menos_e_mais.jpg' WHERE IdUsuario = 29; -- Menos é Mais
UPDATE Usuario SET CaminhoFoto = '/imgs/Bon_Jovi.png' WHERE IdUsuario = 30; -- Bon jovi
UPDATE Usuario SET CaminhoFoto = '/imgs/BTS.png' WHERE IdUsuario = 31; -- BTS
UPDATE Usuario SET CaminhoFoto = '/imgs/Marilia_Mendonca.png' WHERE IdUsuario = 32; -- Marília Mendonça
UPDATE Usuario SET CaminhoFoto = '/imgs/orochi.jpg' WHERE IdUsuario = 33; -- Orochi
UPDATE Usuario SET CaminhoFoto = '/imgs/pericles.jpg' WHERE IdUsuario = 34; -- Péricles
UPDATE Usuario SET CaminhoFoto = '/imgs/henrique_juliano.jpg' WHERE IdUsuario = 35; -- Henrique & Juliano
UPDATE Usuario SET CaminhoFoto = '/imgs/panda.jpg' WHERE IdUsuario = 36; -- Panda
UPDATE Usuario SET CaminhoFoto = '/imgs/mc_jacare.jpg' WHERE IdUsuario = 37; -- Mc Jacaré


-- =====================================================================
-- 15. ALTERANDO O CAMINHO FOTO DOS ALBUNS E ARTISTAS
-- =====================================================================

UPDATE Album
SET CaminhoFoto = REPLACE(CaminhoFoto, '/img/albuns/', '/imgs/albuns/')
WHERE CaminhoFoto LIKE '/img/albuns/%';


UPDATE Artista
SET CaminhoFoto = REPLACE(CaminhoFoto, '/img/artistas/', '/imgs/artistas/')
WHERE CaminhoFoto LIKE '/img/artistas/%';
