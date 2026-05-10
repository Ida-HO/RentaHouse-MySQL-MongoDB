-- 1. Mostrar cantidad de propiedades
SELECT COUNT(*) as total_propiedades FROM propiedad_RH;

---

-- 2. Filtrar propiedades por comuna 'Santiago (Centro)'
SELECT p.nro_propiedad, p.direccion_propiedad, c.nombre_comuna
FROM propiedad_RH p
JOIN comuna_RH c ON p.id_comuna = c.id_comuna
WHERE c.nombre_comuna = 'Santiago (Centro)';

---

-- 3. Listar clientes con estado civil 'Viudo'
SELECT c.nombre_cli, c.appaterno_cli, e.desc_estcivil
FROM cliente_RH c
JOIN estado_civil_RH e ON c.id_estcivil = e.id_estcivil
WHERE e.desc_estcivil = 'Viudo';