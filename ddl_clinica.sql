
-- TABLA MEDICOS

CREATE TABLE medicos (
    id SERIAL PRIMARY KEY,
    nombre_completo VARCHAR(150) NOT NULL,
    especialidad VARCHAR(100) NOT NULL,
    numero_licencia VARCHAR(50) UNIQUE NOT NULL
);

-- TABLA PACIENTES

CREATE TABLE pacientes (
    id SERIAL PRIMARY KEY,
    nombre_completo VARCHAR(150) NOT NULL,
    fecha_nacimiento DATE NOT NULL,
    telefono VARCHAR(20),
    numero_documento VARCHAR(50) UNIQUE NOT NULL
);


-- TABLA CITAS

CREATE TABLE citas (
    id SERIAL PRIMARY KEY,
    medico_id INT NOT NULL,
    paciente_id INT NOT NULL,
    fecha_hora TIMESTAMP NOT NULL,
    motivo TEXT,
    estado VARCHAR(20) NOT NULL,

    CONSTRAINT fk_medico
        FOREIGN KEY (medico_id)
        REFERENCES medicos(id),

    CONSTRAINT fk_paciente
        FOREIGN KEY (paciente_id)
        REFERENCES pacientes(id)
);


-- VALIDACION DE ESTADO

ALTER TABLE citas
ADD CONSTRAINT chk_estado
CHECK (estado IN ('pendiente', 'completada', 'cancelada'));