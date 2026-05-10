-- 1. Limpieza: Borrar tablas en orden para evitar errores de llaves foráneas.
DROP TABLE IF EXISTS `propiedad_arrendada_RH`;
DROP TABLE IF EXISTS `propiedad_RH`;
DROP TABLE IF EXISTS `empleado_RH`;
DROP TABLE IF EXISTS `propietario_RH`;
DROP TABLE IF EXISTS `cliente_RH`;
DROP TABLE IF EXISTS `comuna_RH`;
DROP TABLE IF EXISTS `estado_civil_RH`;
DROP TABLE IF EXISTS `categoria_empleado_RH`;
DROP TABLE IF EXISTS `tipo_propiedad_RH`;

-- 2. Creacion de tablas independientes.
CREATE TABLE `categoria_empleado_RH` (
    `id_categoria_emp` int NOT NULL,
    `desc_categoria_emp` varchar(30) NOT NULL,
    PRIMARY KEY (`id_categoria_emp`)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci;

CREATE TABLE `comuna_RH` (
    `id_comuna` int NOT NULL,
    `nombre_comuna` varchar(30) NOT NULL,
    PRIMARY KEY (`id_comuna`)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci;

CREATE TABLE `estado_civil_RH` (
    `id_estcivil` int NOT NULL,
    `desc_estcivil` varchar(25) NOT NULL,
    PRIMARY KEY (`id_estcivil`)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci;

CREATE TABLE `tipo_propiedad_RH` (
    `id_tipo_propiedad` varchar(1) NOT NULL,
    `desc_tipo_propiedad` varchar(30) NOT NULL,
    PRIMARY KEY (`id_tipo_propiedad`)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci;

-- 3. Creacion de tablas dependientes.
CREATE TABLE `cliente_RH` (
    `numrut_cli` bigint NOT NULL,
    `dvrut_cli` varchar(1) NOT NULL,
    `appaterno_cli` varchar(15) NOT NULL,
    `apmaterno_cli` varchar(15) NOT NULL,
    `nombre_cli` varchar(25) NOT NULL,
    `direccion_cli` varchar(60) NOT NULL,
    `id_estcivil` int NOT NULL,
    `fonofijo_cli` varchar(15) NOT NULL,
    `celular_cli` varchar(15) DEFAULT NULL,
    `renta_cli` int NOT NULL,
    PRIMARY KEY (`numrut_cli`),
    CONSTRAINT `fk_cli_estcivil` FOREIGN KEY (`id_estcivil`) REFERENCES `estado_civil_RH` (`id_estcivil`)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci;

CREATE TABLE `propietario_RH` (
    `numrut_prop` bigint NOT NULL,
    `dvrut_prop` varchar(1) NOT NULL,
    `appaterno_prop` varchar(15) NOT NULL,
    `apmaterno_prop` varchar(15) NOT NULL,
    `nombre_prop` varchar(25) NOT NULL,
    `direccion_prop` varchar(60) NOT NULL,
    `id_estcivil` int NOT NULL,
    `fonofijo_prop` varchar(15) NOT NULL,
    `celular_prop` varchar(15) DEFAULT NULL,
    `id_comuna` int DEFAULT NULL,
    PRIMARY KEY (`numrut_prop`),
    CONSTRAINT `fk_prop_estcivil` FOREIGN KEY (`id_estcivil`) REFERENCES `estado_civil_RH` (`id_estcivil`),
    CONSTRAINT `fk_prop_comuna` FOREIGN KEY (`id_comuna`) REFERENCES `comuna_RH` (`id_comuna`)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci;

CREATE TABLE `empleado_RH` (
    `numrut_emp` bigint NOT NULL,
    `dvrut_emp` varchar(1) NOT NULL,
    `appaterno_emp` varchar(15) NOT NULL,
    `apmaterno_emp` varchar(15) NOT NULL,
    `nombre_emp` varchar(25) NOT NULL,
    `direccion_emp` varchar(60) NOT NULL,
    `id_estcivil` int NOT NULL,
    `fonofijo_emp` varchar(15) NOT NULL,
    `celular_emp` varchar(15) DEFAULT NULL,
    `fecnac_emp` date DEFAULT NULL,
    `fecing_emp` date NOT NULL,
    `sueldo_emp` int NOT NULL,
    `id_comuna` int DEFAULT NULL,
    `id_categoria_emp` int DEFAULT NULL,
    `numrut_supervisor` bigint DEFAULT NULL,
    PRIMARY KEY (`numrut_emp`),
    CONSTRAINT `fk_emp_estcivil` FOREIGN KEY (`id_estcivil`) REFERENCES `estado_civil_RH` (`id_estcivil`),
    CONSTRAINT `fk_emp_comuna` FOREIGN KEY (`id_comuna`) REFERENCES `comuna_RH` (`id_comuna`),
    CONSTRAINT `fk_emp_cat` FOREIGN KEY (`id_categoria_emp`) REFERENCES `categoria_empleado_RH` (`id_categoria_emp`)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci;

CREATE TABLE `propiedad_RH` (
    `nro_propiedad` int NOT NULL,
    `fecha_entrega_propiedad` date NOT NULL,
    `direccion_propiedad` varchar(60) NOT NULL,
    `superficie` decimal(8, 2) NOT NULL,
    `nro_dormitorios` int DEFAULT NULL,
    `nro_banos` int DEFAULT NULL,
    `valor_arriendo` int NOT NULL,
    `valor_gasto_comun` int DEFAULT NULL,
    `id_tipo_propiedad` varchar(1) NOT NULL,
    `id_comuna` int NOT NULL,
    `numrut_prop` bigint NOT NULL,
    `numrut_emp` bigint DEFAULT NULL,
    PRIMARY KEY (`nro_propiedad`),
    CONSTRAINT `fk_prop_tipo` FOREIGN KEY (`id_tipo_propiedad`) REFERENCES `tipo_propiedad_RH` (`id_tipo_propiedad`),
    CONSTRAINT `fk_prop_comuna_rel` FOREIGN KEY (`id_comuna`) REFERENCES `comuna_RH` (`id_comuna`),
    CONSTRAINT `fk_prop_propietario` FOREIGN KEY (`numrut_prop`) REFERENCES `propietario_RH` (`numrut_prop`),
    CONSTRAINT `fk_prop_empleado` FOREIGN KEY (`numrut_emp`) REFERENCES `empleado_RH` (`numrut_emp`)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci;

CREATE TABLE `propiedad_arrendada_RH` (
    `nro_propiedad` int NOT NULL,
    `fecini_arriendo` date NOT NULL,
    `fecter_arriendo` date DEFAULT NULL,
    `numrut_cli` bigint NOT NULL,
    PRIMARY KEY (`nro_propiedad`, `fecini_arriendo`),
    CONSTRAINT `fk_arr_propiedad` FOREIGN KEY (`nro_propiedad`) REFERENCES `propiedad_RH` (`nro_propiedad`),
    CONSTRAINT `fk_arr_cliente` FOREIGN KEY (`numrut_cli`) REFERENCES `cliente_RH` (`numrut_cli`)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci;