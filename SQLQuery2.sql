-- Criação da Base de Dados
CREATE DATABASE MusicHubTarde;
GO

USE MusicHubTarde;
GO

-- 1. Tabela Usuario
CREATE TABLE Usuario (
    IdUsuario INT IDENTITY(1,1) PRIMARY KEY,
    Nome VARCHAR(120) NOT NULL,
    Email VARCHAR(255) NOT NULL UNIQUE,
    Senha VARCHAR(255) NOT NULL, 
    DataCadastro DATE NOT NULL DEFAULT GETDATE(),
    CaminhoFoto VARCHAR(255) NULL
);
GO

-- 2. Tabela Administrador 
CREATE TABLE Administrador (
    IdAdmin INT PRIMARY KEY,
    NIF VARCHAR(20) NOT NULL UNIQUE,
    NivelAcesso VARCHAR(50) NOT NULL,
    CONSTRAINT FK_Administrador_Usuario FOREIGN KEY (IdAdmin) REFERENCES Usuario(IdUsuario)
);
GO

-- 3. Tabela Ouvinte
CREATE TABLE Ouvinte (
    IdOuvinte INT PRIMARY KEY,
    Nome VARCHAR(120) NOT NULL,
    Telefone VARCHAR(20) NULL,
    DataNascimento DATE NULL,
    CodVerifEmail VARCHAR(10) NULL,
    EmailVerificado BIT NOT NULL DEFAULT 0,
    CONSTRAINT FK_Ouvinte_Usuario FOREIGN KEY (IdOuvinte) REFERENCES Usuario(IdUsuario)
);
GO

-- 4. Tabela Artista 
CREATE TABLE Artista (
    IdArtista INT PRIMARY KEY,
    Nome VARCHAR(120) NOT NULL,
    Descricao VARCHAR(500) NULL,
    CaminhoFoto VARCHAR(255) NULL,
    CONSTRAINT FK_Artista_Ouvinte FOREIGN KEY (IdArtista) REFERENCES Ouvinte(IdOuvinte)
);
GO

-- 5. Tabela Album
CREATE TABLE Album (
    IdAlbum INT IDENTITY(1,1) PRIMARY KEY,
    IdArtista INT NOT NULL,
    IdMusica INT NULL,
    Titulo VARCHAR(120) NOT NULL,
    DataLancamento DATE NULL,
    Genero VARCHAR(50) NULL,
    CaminhoFoto VARCHAR(255) NULL,
    CONSTRAINT FK_Album_Artista FOREIGN KEY (IdArtista) REFERENCES Artista(IdArtista)
);
GO

-- 6. Tabela Musica
CREATE TABLE Musica (
    IdMusica INT IDENTITY(1,1) PRIMARY KEY,
    IdAlbum INT NULL,
    IdArtista INT NOT NULL,
    Titulo VARCHAR(150) NOT NULL,
    Duracao TIME NOT NULL,
    Favorito BIT NOT NULL DEFAULT 0,
    DataLancamento DATE NULL,
    Letra TEXT NULL,
    CONSTRAINT FK_Musica_Album FOREIGN KEY (IdAlbum) REFERENCES Album(IdAlbum),
    CONSTRAINT FK_Musica_Artista FOREIGN KEY (IdArtista) REFERENCES Artista(IdArtista)
);
GO

ALTER TABLE Album
ADD CONSTRAINT FK_Album_Musica FOREIGN KEY (IdMusica) REFERENCES Musica(IdMusica);
GO


CREATE TABLE Artista_Album (
    IdArtista INT NOT NULL,
    IdAlbum INT NOT NULL,
    PRIMARY KEY (IdArtista, IdAlbum),
    CONSTRAINT FK_ArtistaAlbum_Artista FOREIGN KEY (IdArtista) REFERENCES Artista(IdArtista),
    CONSTRAINT FK_ArtistaAlbum_Album FOREIGN KEY (IdAlbum) REFERENCES Album(IdAlbum)
);
GO

-- 8. Tabela Playlist
CREATE TABLE Playlist (
    IdPlaylist INT IDENTITY(1,1) PRIMARY KEY,
    IdUsuario INT NOT NULL,
    IdMusica INT NULL,
    Nome VARCHAR(120) NOT NULL,
    CaminhoFoto VARCHAR(255) NULL,
    DataCriacao DATETIME NOT NULL DEFAULT GETDATE(),
    CONSTRAINT FK_Playlist_Ouvinte FOREIGN KEY (IdUsuario) REFERENCES Ouvinte(IdOuvinte),
    CONSTRAINT FK_Playlist_Musica FOREIGN KEY (IdMusica) REFERENCES Musica(IdMusica)
);
GO


CREATE TABLE Playlist_Musica (
    IdPlaylist INT NOT NULL,
    IdMusica INT NOT NULL,
    PRIMARY KEY (IdPlaylist, IdMusica),
    CONSTRAINT FK_PlaylistMusica_Playlist FOREIGN KEY (IdPlaylist) REFERENCES Playlist(IdPlaylist),
    CONSTRAINT FK_PlaylistMusica_Musica FOREIGN KEY (IdMusica) REFERENCES Musica(IdMusica)
);
GO

-- 10. Tabela Favorito
CREATE TABLE Favorito (
    IdFavorito INT IDENTITY(1,1) PRIMARY KEY,
    IdMusica INT NOT NULL,
    IdUsuario INT NOT NULL,
    CONSTRAINT FK_Favorito_Musica FOREIGN KEY (IdMusica) REFERENCES Musica(IdMusica),
    CONSTRAINT FK_Favorito_Usuario FOREIGN KEY (IdUsuario) REFERENCES Usuario(IdUsuario)
);
GO

CREATE TABLE Favorito_Musica (
    IdFavorito INT NOT NULL,
    IdMusica INT NOT NULL,
    PRIMARY KEY (IdFavorito, IdMusica),
    CONSTRAINT FK_FavoritoMusica_Favorito FOREIGN KEY (IdFavorito) REFERENCES Favorito(IdFavorito),
    CONSTRAINT FK_FavoritoMusica_Musica FOREIGN KEY (IdMusica) REFERENCES Musica(IdMusica)
);
GO

-- 12. Tabela Historico
CREATE TABLE Historico (
    IdUsuario INT NOT NULL,
    IdMusica INT NOT NULL,
    DataReproducao DATETIME NOT NULL DEFAULT GETDATE(),
    PRIMARY KEY (IdUsuario, IdMusica, DataReproducao),
    CONSTRAINT FK_Historico_Ouvinte FOREIGN KEY (IdUsuario) REFERENCES Ouvinte(IdOuvinte),
    CONSTRAINT FK_Historico_Musica FOREIGN KEY (IdMusica) REFERENCES Musica(IdMusica)
);
GO

CREATE TABLE ArtistaSeguido (
    IdUsuario INT NOT NULL,
    IdArtista INT NOT NULL,

    PRIMARY KEY (IdUsuario, IdArtista),

    CONSTRAINT FK_ArtistaSeguido_Ouvinte
        FOREIGN KEY (IdUsuario)
        REFERENCES Ouvinte(IdOuvinte),

    CONSTRAINT FK_ArtistaSeguido_Artista
        FOREIGN KEY (IdArtista)
        REFERENCES Artista(IdArtista)
);
GO

CREATE TABLE BuscaRecente (
    IdBuscaRecente INT IDENTITY(1,1) PRIMARY KEY,
    IdUsuario INT NOT NULL,
    IdMusica INT NOT NULL,
    DataBusca DATETIME NOT NULL DEFAULT GETDATE(),
    CONSTRAINT FK_BuscaRecente_Usuario FOREIGN KEY (IdUsuario) REFERENCES Usuario(IdUsuario),
    CONSTRAINT FK_BuscaRecente_Musica FOREIGN KEY (IdMusica) REFERENCES Musica(IdMusica)
);
ALTER TABLE Musica ADD
    Bpm INT NULL,
    CaminhoAudio NVARCHAR(255) NULL,
    CaminhoCapa NVARCHAR(255) NULL,
    Descricao NVARCHAR(MAX) NULL,
    Genero NVARCHAR(100) NULL;
