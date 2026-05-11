-- EJERCICIO LEFT JOIN
SELECT m.nombre_completo, c.fecha_hora, c.estado
FROM medicos m
LEFT JOIN citas c ON m.id = c.medico_id;

-- EJERCICIO RIGHT JOIN
SELECT p.nombre_completo, c.fecha_hora, c.estado
FROM citas c
RIGHT JOIN pacientes p ON c.paciente_id = p.id;

-- EJERCICIO GROUP BY medico
SELECT m.nombre_completo, COUNT(c.id) AS total_citas
FROM medicos m
LEFT JOIN citas c ON m.id = c.medico_id
GROUP BY m.nombre_completo;

-- EJERCICIO GROUP BY estado
SELECT estado, COUNT(*) FROM citas GROUP BY estado;

-- EJERCICIO LIMIT
SELECT * FROM citas LIMIT 1;

-- EJERCICIO OFFSET
SELECT * FROM citas LIMIT 1 OFFSET 1;