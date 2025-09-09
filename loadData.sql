-- Poblar tipos de obras
INSERT INTO Tipo (nombre) VALUES
('Pintura'),
('Escultura');


-- Poblar regiones de Chile
INSERT INTO Region (nombre) VALUES
('Arica y Parinacota'),
('Tarapacá'),
('Antofagasta'),
('Atacama'),
('Coquimbo'),
('Valparaíso'),
('Metropolitana de Santiago'),
('O’Higgins'),
('Maule'),
('Ñuble'),
('Biobío'),
('La Araucanía'),
('Los Ríos'),
('Los Lagos'),
('Aysén'),
('Magallanes');


-- Poblar 4 comunas por región
INSERT INTO Comuna (nombre, region_id) VALUES ('Arica', (SELECT id FROM Region WHERE nombre = 'Arica y Parinacota'));
INSERT INTO Comuna (nombre, region_id) VALUES ('Camarones', (SELECT id FROM Region WHERE nombre = 'Arica y Parinacota'));
INSERT INTO Comuna (nombre, region_id) VALUES ('Putre', (SELECT id FROM Region WHERE nombre = 'Arica y Parinacota'));
INSERT INTO Comuna (nombre, region_id) VALUES ('General Lagos', (SELECT id FROM Region WHERE nombre = 'Arica y Parinacota'));

INSERT INTO Comuna (nombre, region_id) VALUES ('Iquique', (SELECT id FROM Region WHERE nombre = 'Tarapacá'));
INSERT INTO Comuna (nombre, region_id) VALUES ('Alto Hospicio', (SELECT id FROM Region WHERE nombre = 'Tarapacá'));
INSERT INTO Comuna (nombre, region_id) VALUES ('Pozo Almonte', (SELECT id FROM Region WHERE nombre = 'Tarapacá'));
INSERT INTO Comuna (nombre, region_id) VALUES ('Pica', (SELECT id FROM Region WHERE nombre = 'Tarapacá'));

INSERT INTO Comuna (nombre, region_id) VALUES ('Antofagasta', (SELECT id FROM Region WHERE nombre = 'Antofagasta'));
INSERT INTO Comuna (nombre, region_id) VALUES ('Mejillones', (SELECT id FROM Region WHERE nombre = 'Antofagasta'));
INSERT INTO Comuna (nombre, region_id) VALUES ('Taltal', (SELECT id FROM Region WHERE nombre = 'Antofagasta'));
INSERT INTO Comuna (nombre, region_id) VALUES ('Calama', (SELECT id FROM Region WHERE nombre = 'Antofagasta'));

INSERT INTO Comuna (nombre, region_id) VALUES ('Copiapó', (SELECT id FROM Region WHERE nombre = 'Atacama'));
INSERT INTO Comuna (nombre, region_id) VALUES ('Caldera', (SELECT id FROM Region WHERE nombre = 'Atacama'));
INSERT INTO Comuna (nombre, region_id) VALUES ('Tierra Amarilla', (SELECT id FROM Region WHERE nombre = 'Atacama'));
INSERT INTO Comuna (nombre, region_id) VALUES ('Vallenar', (SELECT id FROM Region WHERE nombre = 'Atacama'));

INSERT INTO Comuna (nombre, region_id) VALUES ('La Serena', (SELECT id FROM Region WHERE nombre = 'Coquimbo'));
INSERT INTO Comuna (nombre, region_id) VALUES ('Coquimbo', (SELECT id FROM Region WHERE nombre = 'Coquimbo'));
INSERT INTO Comuna (nombre, region_id) VALUES ('Ovalle', (SELECT id FROM Region WHERE nombre = 'Coquimbo'));
INSERT INTO Comuna (nombre, region_id) VALUES ('Illapel', (SELECT id FROM Region WHERE nombre = 'Coquimbo'));

INSERT INTO Comuna (nombre, region_id) VALUES ('Valparaíso', (SELECT id FROM Region WHERE nombre = 'Valparaíso'));
INSERT INTO Comuna (nombre, region_id) VALUES ('Viña del Mar', (SELECT id FROM Region WHERE nombre = 'Valparaíso'));
INSERT INTO Comuna (nombre, region_id) VALUES ('Quilpué', (SELECT id FROM Region WHERE nombre = 'Valparaíso'));
INSERT INTO Comuna (nombre, region_id) VALUES ('San Antonio', (SELECT id FROM Region WHERE nombre = 'Valparaíso'));

INSERT INTO Comuna (nombre, region_id) VALUES ('Santiago', (SELECT id FROM Region WHERE nombre = 'Metropolitana de Santiago'));
INSERT INTO Comuna (nombre, region_id) VALUES ('Puente Alto', (SELECT id FROM Region WHERE nombre = 'Metropolitana de Santiago'));
INSERT INTO Comuna (nombre, region_id) VALUES ('Maipú', (SELECT id FROM Region WHERE nombre = 'Metropolitana de Santiago'));
INSERT INTO Comuna (nombre, region_id) VALUES ('Las Condes', (SELECT id FROM Region WHERE nombre = 'Metropolitana de Santiago'));

INSERT INTO Comuna (nombre, region_id) VALUES ('Rancagua', (SELECT id FROM Region WHERE nombre = 'O’Higgins'));
INSERT INTO Comuna (nombre, region_id) VALUES ('San Fernando', (SELECT id FROM Region WHERE nombre = 'O’Higgins'));
INSERT INTO Comuna (nombre, region_id) VALUES ('Santa Cruz', (SELECT id FROM Region WHERE nombre = 'O’Higgins'));
INSERT INTO Comuna (nombre, region_id) VALUES ('Pichilemu', (SELECT id FROM Region WHERE nombre = 'O’Higgins'));

INSERT INTO Comuna (nombre, region_id) VALUES ('Talca', (SELECT id FROM Region WHERE nombre = 'Maule'));
INSERT INTO Comuna (nombre, region_id) VALUES ('Curicó', (SELECT id FROM Region WHERE nombre = 'Maule'));
INSERT INTO Comuna (nombre, region_id) VALUES ('Linares', (SELECT id FROM Region WHERE nombre = 'Maule'));
INSERT INTO Comuna (nombre, region_id) VALUES ('Cauquenes', (SELECT id FROM Region WHERE nombre = 'Maule'));

INSERT INTO Comuna (nombre, region_id) VALUES ('Chillán', (SELECT id FROM Region WHERE nombre = 'Ñuble'));
INSERT INTO Comuna (nombre, region_id) VALUES ('San Carlos', (SELECT id FROM Region WHERE nombre = 'Ñuble'));
INSERT INTO Comuna (nombre, region_id) VALUES ('Coihueco', (SELECT id FROM Region WHERE nombre = 'Ñuble'));
INSERT INTO Comuna (nombre, region_id) VALUES ('Quirihue', (SELECT id FROM Region WHERE nombre = 'Ñuble'));

INSERT INTO Comuna (nombre, region_id) VALUES ('Concepción', (SELECT id FROM Region WHERE nombre = 'Biobío'));
INSERT INTO Comuna (nombre, region_id) VALUES ('Talcahuano', (SELECT id FROM Region WHERE nombre = 'Biobío'));
INSERT INTO Comuna (nombre, region_id) VALUES ('Coronel', (SELECT id FROM Region WHERE nombre = 'Biobío'));
INSERT INTO Comuna (nombre, region_id) VALUES ('Los Ángeles', (SELECT id FROM Region WHERE nombre = 'Biobío'));

INSERT INTO Comuna (nombre, region_id) VALUES ('Temuco', (SELECT id FROM Region WHERE nombre = 'La Araucanía'));
INSERT INTO Comuna (nombre, region_id) VALUES ('Villarrica', (SELECT id FROM Region WHERE nombre = 'La Araucanía'));
INSERT INTO Comuna (nombre, region_id) VALUES ('Angol', (SELECT id FROM Region WHERE nombre = 'La Araucanía'));
INSERT INTO Comuna (nombre, region_id) VALUES ('Pucón', (SELECT id FROM Region WHERE nombre = 'La Araucanía'));

INSERT INTO Comuna (nombre, region_id) VALUES ('Valdivia', (SELECT id FROM Region WHERE nombre = 'Los Ríos'));
INSERT INTO Comuna (nombre, region_id) VALUES ('La Unión', (SELECT id FROM Region WHERE nombre = 'Los Ríos'));
INSERT INTO Comuna (nombre, region_id) VALUES ('Río Bueno', (SELECT id FROM Region WHERE nombre = 'Los Ríos'));
INSERT INTO Comuna (nombre, region_id) VALUES ('Panguipulli', (SELECT id FROM Region WHERE nombre = 'Los Ríos'));

INSERT INTO Comuna (nombre, region_id) VALUES ('Puerto Montt', (SELECT id FROM Region WHERE nombre = 'Los Lagos'));
INSERT INTO Comuna (nombre, region_id) VALUES ('Osorno', (SELECT id FROM Region WHERE nombre = 'Los Lagos'));
INSERT INTO Comuna (nombre, region_id) VALUES ('Castro', (SELECT id FROM Region WHERE nombre = 'Los Lagos'));
INSERT INTO Comuna (nombre, region_id) VALUES ('Ancud', (SELECT id FROM Region WHERE nombre = 'Los Lagos'));

INSERT INTO Comuna (nombre, region_id) VALUES ('Coyhaique', (SELECT id FROM Region WHERE nombre = 'Aysén'));
INSERT INTO Comuna (nombre, region_id) VALUES ('Puerto Aysén', (SELECT id FROM Region WHERE nombre = 'Aysén'));
INSERT INTO Comuna (nombre, region_id) VALUES ('Chile Chico', (SELECT id FROM Region WHERE nombre = 'Aysén'));
INSERT INTO Comuna (nombre, region_id) VALUES ('Cochrane', (SELECT id FROM Region WHERE nombre = 'Aysén'));

INSERT INTO Comuna (nombre, region_id) VALUES ('Punta Arenas', (SELECT id FROM Region WHERE nombre = 'Magallanes'));
INSERT INTO Comuna (nombre, region_id) VALUES ('Puerto Natales', (SELECT id FROM Region WHERE nombre = 'Magallanes'));
INSERT INTO Comuna (nombre, region_id) VALUES ('Porvenir', (SELECT id FROM Region WHERE nombre = 'Magallanes'));
INSERT INTO Comuna (nombre, region_id) VALUES ('Cabo de Hornos', (SELECT id FROM Region WHERE nombre = 'Magallanes'));


-- Poblar 2 galerías por comuna
DO $$
DECLARE
    c RECORD;
    i INT;
BEGIN
    FOR c IN SELECT id, nombre FROM Comuna LOOP
        FOR i IN 1..2 LOOP
            INSERT INTO Galeria (nombre, comuna_id)
            VALUES ('Galeria_' || c.id || '_' || i, c.id);
        END LOOP;
    END LOOP;
END$$;


-- Poblar 3 locales por galería
DO $$
DECLARE
    g RECORD;
    i INT;
BEGIN
    FOR g IN SELECT id FROM Galeria LOOP
        FOR i IN 1..3 LOOP
            INSERT INTO Local (comuna_id)
            VALUES ((SELECT comuna_id FROM Galeria WHERE id = g.id));
        END LOOP;
    END LOOP;
END$$;


-- Poblar 10 obras por local
DO $$
DECLARE
    l RECORD;
    i INT;
    v_tipo INT;
BEGIN
    FOR l IN SELECT id FROM Local LOOP
        FOR i IN 1..10 LOOP
            SELECT id INTO v_tipo FROM Tipo ORDER BY random() LIMIT 1;

            INSERT INTO Producto (nombre, peso, precio, tipo_id, local_id)
            VALUES (
                'Obra_' || l.id || '_' || i,
                (10 + trunc(random()*10)),        -- peso aleatorio
                (10000 + trunc(random()*100000)), -- precio aleatorio
                v_tipo,                           -- tipo aleatorio
                l.id
            );
        END LOOP;
    END LOOP;
END$$;


-- Poblar entre 15 y 25 empleados por galería
-- Crear secuencia para RUTs
CREATE SEQUENCE seq_rut START 10000000;

DO $$
DECLARE
    g RECORD;
    i INT;
    v_sueldo NUMERIC;
    v_genero CHAR(1);
    v_rut TEXT;
    v_nombre TEXT;
BEGIN
    FOR g IN SELECT id FROM Galeria LOOP
        -- Entre 15 y 25 empleados por galería
        FOR i IN 1..(15 + floor(random()*11)) LOOP
            -- Sueldo aleatorio entre 300000 y 500000
            v_sueldo := 300000 + floor(random() * 200001);
            -- Género aleatorio
            IF random() < 0.5 THEN
                v_genero := 'M';
            ELSE
                v_genero := 'F';
            END IF;
            -- RUT único basado en secuencia
            v_rut := nextval('seq_rut')::TEXT || '-' || (floor(random()*10))::TEXT;
            v_nombre := 'Empleado_' || g.id || '_' || i;
            INSERT INTO Empleado (rut, nombre, sueldo, genero, galeria_id)
            VALUES (v_rut, v_nombre, v_sueldo, v_genero, g.id);
        END LOOP;
    END LOOP;
END$$;


-- Convertir 4 de cada 10 empleados a vendedores
DO $$
DECLARE
    e RECORD;
BEGIN
    FOR e IN SELECT id FROM Empleado LOOP
        IF (e.id % 10) < 4 THEN  -- 4 de cada 10 empleados serán vendedores
            INSERT INTO Vendedor (empleado_id)
            VALUES (e.id);
        END IF;
    END LOOP;
END$$;


-- Poblar 100 clientes por comuna
DO $$
DECLARE
    c RECORD;
    i INT;
BEGIN
    FOR c IN SELECT id FROM Comuna LOOP
        FOR i IN 1..100 LOOP
            INSERT INTO Cliente (nombre) VALUES ('Cliente_' || c.id || '_' || i);
        END LOOP;
    END LOOP;
END$$;


-- Poblar 100 ventas por comuna
DO $$
DECLARE
    c RECORD;
    v_cliente INT;
    v_producto INT;
    v_vendedor INT;
    i INT;
    v_fecha DATE;
BEGIN
    FOR c IN SELECT id FROM Comuna LOOP
        FOR i IN 1..100 LOOP
            -- elegir cliente, producto y vendedor al azar
            SELECT id INTO v_cliente FROM Cliente ORDER BY random() LIMIT 1;
            SELECT id INTO v_producto FROM Producto ORDER BY random() LIMIT 1;
            SELECT id INTO v_vendedor FROM Vendedor ORDER BY random() LIMIT 1;

            -- generar fecha aleatoria entre 2018-01-01 y 2025-09-30
            SELECT timestamp '2018-01-01' + random() * (timestamp '2025-09-30' - timestamp '2018-01-01') INTO v_fecha;

            INSERT INTO Venta (fecha_venta, producto_id, vendedor_id, cliente_id)
            VALUES (v_fecha, v_producto, v_vendedor, v_cliente);
        END LOOP;
    END LOOP;
END$$;
