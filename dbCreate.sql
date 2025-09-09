CREATE TABLE Region (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL
);

CREATE TABLE Comuna (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    region_id INT REFERENCES Region(id)
);

CREATE TABLE Tipo (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL
);

CREATE TABLE Local (
    id SERIAL PRIMARY KEY,
    comuna_id INT REFERENCES Comuna(id)
);

CREATE TABLE Producto (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    peso NUMERIC(10,2),
    precio NUMERIC(10,2),
    tipo_id INT REFERENCES Tipo(id),
    local_id INT REFERENCES Local(id)
);

CREATE TABLE Galeria (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    comuna_id INT REFERENCES Comuna(id)
);

CREATE TABLE Empleado (
    id SERIAL PRIMARY KEY,
    rut VARCHAR(12) UNIQUE,
    nombre VARCHAR(100) NOT NULL,
    sueldo NUMERIC(10,2),
    genero CHAR(1),
    galeria_id INT REFERENCES Galeria(id)
);

CREATE TABLE Vendedor (
    id SERIAL PRIMARY KEY,
    empleado_id INT REFERENCES Empleado(id)
);

CREATE TABLE Cliente (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL
);

CREATE TABLE Venta (
    id SERIAL PRIMARY KEY,
    fecha_venta DATE NOT NULL,
    producto_id INT REFERENCES Producto(id),
    vendedor_id INT REFERENCES Vendedor(id),
    cliente_id INT REFERENCES Cliente(id)
);
