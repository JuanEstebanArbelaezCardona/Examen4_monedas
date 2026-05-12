CREATE DATABASE Monedas;

CREATE TABLE moneda (
    Id INT PRIMARY KEY,
    Moneda VARCHAR(100),
    Sigla VARCHAR(5),
    Simbolo VARCHAR(5),
    Emisor VARCHAR(100),
    Imagen BYTEA
);

CREATE TABLE pais (
    Id INT PRIMARY KEY,
    Pais VARCHAR(50),
    CodigoAlfa2 VARCHAR(5),
    CodigoAlfa3 VARCHAR(5),
    IdMoneda INT,
    Mapa BYTEA,
    Bandera BYTEA,
    CONSTRAINT fk_pais_moneda FOREIGN KEY (IdMoneda) REFERENCES moneda(Id)
);

CREATE TABLE cambiomoneda (
    IdMoneda INT,
    Fecha TIMESTAMP,
    Cambio FLOAT,
    PRIMARY KEY (IdMoneda, Fecha),
    CONSTRAINT fk_cambio_moneda FOREIGN KEY (IdMoneda) REFERENCES moneda(Id)
);

CREATE INDEX ixMoneda ON moneda (Id);
CREATE INDEX ixPais ON pais (Id);
CREATE INDEX ixCambioMoneda ON cambiomoneda (IdMoneda, Fecha);