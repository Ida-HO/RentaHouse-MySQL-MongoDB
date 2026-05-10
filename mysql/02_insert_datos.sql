-- ========================================================
-- 1. TABLAS MAESTRAS (No dependen de otras tablas)
-- ========================================================

-- Comunas
INSERT INTO `comuna_RH` (`id_comuna`, `nombre_comuna`) VALUES
(1, 'Las Condes'), (2, 'Providencia'), (3, 'Santiago'), (4, 'Ñuñoa'), (5, 'Vitacura'),
(80, 'Santiago (Centro)'), (81, 'Providencia Local'), (82, 'Las Condes'), (83, 'Ñuñoa'),
(84, 'Vitacura'), (85, 'La Reina'), (86, 'La Florida'), (87, 'Maipú'), (88, 'Lo Barnechea'),
(89, 'Macul'), (92, 'Peñalolén'), (94, 'Recoleta'), (95, 'Estación Central'), (97, 'Independencia'),
(98, 'La Cisterna'), (99, 'Quilicura'), (106, 'Cerrillos'), (107, 'Cerro Navia'), (108, 'La Granja'),
(118, 'Pirque'), (122, 'Buin'), (123, 'Paine'), (126, 'Colina');

-- Categorías de Empleado
INSERT INTO `categoria_empleado_RH` (`id_categoria_emp`, `desc_categoria_emp`) VALUES 
(1, 'Gerente'), (2, 'Supervisor'), (3, 'Ejecutivo de Arriendo'), (4, 'Auxiliar');

-- Tipos de Propiedad
INSERT INTO `tipo_propiedad_RH` (`id_tipo_propiedad`, `desc_tipo_propiedad`) VALUES
('A','Casa sin Amoblar'), ('B','Casa Amoblada'), ('C','Departamento sin Amoblar'),
('D','Departamento Amoblado'), ('E','Local Comercial'), ('F','Parcela sin Casa'),
('G','Parcela con Casa'), ('H','Sitio');

-- Estado Civil
INSERT INTO `estado_civil_RH` (`id_estcivil`, `desc_estcivil`) VALUES
(1,'Soltero'), (2,'Casado'), (3,'Separado'), (4,'Divorciado'), (5,'Viudo');

-- ========================================================
-- 2. TABLAS DE PERSONAS (Dependen de Maestras)
-- ========================================================

-- Clientes
INSERT INTO `cliente_RH` (`numrut_cli`, `dvrut_cli`, `appaterno_cli`, `apmaterno_cli`, `nombre_cli`, `direccion_cli`, `id_estcivil`, `fonofijo_cli`, `celular_cli`, `renta_cli`) VALUES 
(10639521,'0','UVAL','RIQUELME','MIGUEL','SAN PABLO 7545 B/2 DPTO. 12',5,'26439756','52710253',1300000),
(12871924,'0','VENEGAS','TORRES','JESSICA','GARCIA REYES Nº55C',5,'26817651','95596474',1300000),
(12610458,'8','BARTLAU','VARGAS','MACARENA','MARIA VIAL 8028',4,'25273848',NULL,1420000),
(14526736,'1','VALENZUELA','MONTOYA','ROSA','GENARO PRIETO 910 P/EL TRANQUE',5,'28503179','96469095',1400000),
(13057574,'1','CORNEJO','GONZALEZ','ALEJANDRO','CIENCIAS #8442 P/BIAUT',5,'25586841','72950789',1400000);
-- (Nota: He resumido los inserts por espacio, puedes añadir el resto siguiendo este formato)

-- Empleados (Incluye supervisor autoreferenciante)
INSERT INTO `empleado_RH` (`numrut_emp`, `dvrut_emp`, `appaterno_emp`, `apmaterno_emp`, `nombre_emp`, `direccion_emp`, `id_estcivil`, `fonofijo_emp`, `celular_emp`, `fecnac_emp`, `fecing_emp`, `sueldo_emp`, `id_comuna`, `id_categoria_emp`, `numrut_supervisor`) VALUES 
(11649964,'0','GALVEZ','CASTRO','MARTA','CLOVIS MONTERO 0260',1,'23417556','25273328',STR_TO_DATE('20121971','%d%m%Y'),STR_TO_DATE('11081994','%d%m%Y'),1515239,80,3,NULL),
(12113369,'4','ROMERO','DIAZ','NANCY','TENIENTE RAMON JIMENEZ 4753',4,'25631567','22623877',STR_TO_DATE('09061968','%d%m%Y'),STR_TO_DATE('31081989','%d%m%Y'),2710153,81,3,11649964),
(12456905,'1','CANALES','BASTIAS','JORGE','GENERAL CONCHA PEDREGAL #885',2,'27779827','27413395',STR_TO_DATE('21121957','%d%m%Y'),STR_TO_DATE('12081981','%d%m%Y'),2945675,81,3,11649964);

-- Propietarios
INSERT INTO `propietario_RH` (`numrut_prop`, `dvrut_prop`, `appaterno_prop`, `apmaterno_prop`, `nombre_prop`, `direccion_prop`, `id_estcivil`, `fonofijo_prop`, `celular_prop`, `id_comuna`) VALUES 
(12491094,'3','SAAVEDRA','VILLALOBOS','SERGIO','VIA 7 Nº1000 B/3 D/7',5,'22398244',NULL,82),
(12651346,'4','MUÑOZ','PEREZ','CLAUDIA','SANTA ISABEL 463','1','26359178','27412904',83),
(12116380,'5','BARAHONA','ORELLANA','JOSE','NTRA. SRA. 9508','2','22871051',NULL,82),
(12885975,'0','BARRIOS','MUÑOZ','BARBARA','PASAJE PUCON 5940',5,'22215104','26710430',82);

-- ========================================================
-- 3. TABLAS DE NEGOCIO (Dependen de Personas y Maestras)
-- ========================================================

-- Propiedades
INSERT INTO `propiedad_RH` (`nro_propiedad`, `fecha_entrega_propiedad`, `direccion_propiedad`, `superficie`, `nro_dormitorios`, `nro_banos`, `valor_arriendo`, `valor_gasto_comun`, `id_tipo_propiedad`, `id_comuna`, `numrut_prop`, `numrut_emp`) VALUES 
(1001, STR_TO_DATE('01/05/2000','%d/%m/%Y'), 'Serrano 275', 180, 6, 2, 1250000, NULL, 'A', 80, 12491094, 11649964),
(1002, STR_TO_DATE('15/12/2011','%d/%m/%Y'), 'Luis Matte 1477', 81, 4, 1, 240000, 40000, 'C', 81, 12491094, 12113369),
(1003, STR_TO_DATE('01/03/2016','%d/%m/%Y'), 'Vicuña Mackenna 945', 62, 4, 2, 350000, 70000, 'A', 82, 12651346, 12456905);

-- Propiedades Arrendadas (Historial)
INSERT INTO `propiedad_arrendada_RH` (`nro_propiedad`, `fecini_arriendo`, `fecter_arriendo`, `numrut_cli`) VALUES 
(1001, STR_TO_DATE('11082000','%d%m%Y'), STR_TO_DATE('31032005','%d%m%Y'), 12871924),
(1001, STR_TO_DATE('09082005','%d%m%Y'), STR_TO_DATE('28022026','%d%m%Y'), 12610458),
(1002, STR_TO_DATE('01022012','%d%m%Y'), NULL, 12871924);