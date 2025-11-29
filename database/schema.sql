CREATE DATABASE IF NOT EXISTS CentroDefensaDigital;
USE CentroDefensaDigital;

CREATE TABLE TBL_CATEGORIA (
    ID_Categoria INT NOT NULL AUTO_INCREMENT,
    Nombre_Categoria VARCHAR(50) NOT NULL UNIQUE,
    PRIMARY KEY (ID_Categoria)
);

CREATE TABLE TBL_ALERTA (
    ID_Alerta INT NOT NULL AUTO_INCREMENT,
    ID_Categoria INT NOT NULL, 
    Titulo_Corto VARCHAR(150) NOT NULL,
    Contenido_Detalle TEXT NOT NULL,
    Fuente_Oficial VARCHAR(50) NOT NULL,
    Fecha_Publicacion DATE NOT NULL,
    Es_Activa TINYINT(1) DEFAULT 1, 
    
    PRIMARY KEY (ID_Alerta),
    
    FOREIGN KEY (ID_Categoria) REFERENCES TBL_CATEGORIA(ID_Categoria)
    ON DELETE CASCADE
);