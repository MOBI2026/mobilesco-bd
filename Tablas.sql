-- ==========================================
-- ERP MOBILESCO 
-- Base de datos: erp_mobilesco
-- Descripción: Estructura completa
-- ==========================================

START TRANSACTION;

-- ==========================================
-- 1. ELIMINAR TABLAS SI EXISTEN EN ORDEN CORRECTO (POR FK)
-- ==========================================

SET FOREIGN_KEY_CHECKS = 0;

DROP TABLE IF EXISTS `kardex`;
DROP TABLE IF EXISTS `detalle_compra`;
DROP TABLE IF EXISTS `compra`;
DROP TABLE IF EXISTS `refresh_tokens`;
DROP TABLE IF EXISTS `user_roles`;
DROP TABLE IF EXISTS `users`;
DROP TABLE IF EXISTS `empleados`;
DROP TABLE IF EXISTS `roles`;
DROP TABLE IF EXISTS `distribucion_costo`;
DROP TABLE IF EXISTS `costo_indirecto`;
DROP TABLE IF EXISTS `produccion_tiempo`;
DROP TABLE IF EXISTS `produccion_insumo`;
DROP TABLE IF EXISTS `produccion`;
DROP TABLE IF EXISTS `producto_operacion`;
DROP TABLE IF EXISTS `producto_insumo`;
DROP TABLE IF EXISTS `producto`;
DROP TABLE IF EXISTS `operacion`;
DROP TABLE IF EXISTS `centro_trabajo`;
DROP TABLE IF EXISTS `categoria`;
DROP TABLE IF EXISTS `linea_producto`;
DROP TABLE IF EXISTS `materiales`;
DROP TABLE IF EXISTS `unidad_medida`;
DROP TABLE IF EXISTS `proveedor`;
DROP TABLE IF EXISTS `variantes`;
DROP TABLE IF EXISTS `productos_base`;
DROP TABLE IF EXISTS `imagenes`;
DROP TABLE IF EXISTS `colores`;
DROP TABLE IF EXISTS `estilos`;
DROP TABLE IF EXISTS `familias`;
DROP TABLE IF EXISTS `lineas`;
DROP TABLE IF EXISTS `niveles`;
DROP TABLE IF EXISTS `tipos`;
DROP TABLE IF EXISTS `insumo`;

SET FOREIGN_KEY_CHECKS = 1;

-- ==========================================
-- 2. TABLAS CATÁLOGO (BASE)
-- ==========================================

-- Tabla: roles
CREATE TABLE `roles` (
    `id_rol` BIGINT NOT NULL AUTO_INCREMENT,
    `tx_nombre` VARCHAR(50) NOT NULL,
    PRIMARY KEY (`id_rol`),
    UNIQUE KEY `uk_rol_nombre` (`tx_nombre`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabla: empleados
CREATE TABLE `empleados` (
    `id_empleado` BIGINT NOT NULL AUTO_INCREMENT,
    `tx_nombre` VARCHAR(80) NOT NULL,
    `tx_apellido_paterno` VARCHAR(80) NOT NULL,
    `tx_apellido_materno` VARCHAR(80),
    `tx_telefono` VARCHAR(20),
    `tx_foto_url` VARCHAR(300),
    `fh_fecha_nacimiento` DATE,
    `fh_fecha_registro` DATETIME(6) NOT NULL,
    `es_activo` BIT(1) NOT NULL,
    PRIMARY KEY (`id_empleado`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabla: users
CREATE TABLE `users` (
    `id_usuario` BIGINT NOT NULL AUTO_INCREMENT,
    `tx_email` VARCHAR(190) NOT NULL,
    `tx_password_hash` VARCHAR(255) NOT NULL,
    `es_enabled` BIT(1) NOT NULL,
    `es_locked` BIT(1) NOT NULL,
    `fh_last_login` DATETIME(6),
    `fk_empleado_id` BIGINT,
    PRIMARY KEY (`id_usuario`),
    UNIQUE KEY `uk_usuario_email` (`tx_email`),
    UNIQUE KEY `uk_usuario_empleado` (`fk_empleado_id`),
    CONSTRAINT `fk_usuario_empleado` FOREIGN KEY (`fk_empleado_id`) 
        REFERENCES `empleados` (`id_empleado`) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabla: user_roles
CREATE TABLE `user_roles` (
    `fk_usuario_id` BIGINT NOT NULL,
    `fk_rol_id` BIGINT NOT NULL,
    PRIMARY KEY (`fk_usuario_id`, `fk_rol_id`),
    CONSTRAINT `fk_ur_usuario` FOREIGN KEY (`fk_usuario_id`) 
        REFERENCES `users` (`id_usuario`) ON DELETE CASCADE,
    CONSTRAINT `fk_ur_rol` FOREIGN KEY (`fk_rol_id`) 
        REFERENCES `roles` (`id_rol`) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabla: refresh_tokens
CREATE TABLE `refresh_tokens` (
    `id_token` BIGINT NOT NULL AUTO_INCREMENT,
    `tx_token_hash` VARCHAR(64) NOT NULL,
    `fh_expires_at` DATETIME(6) NOT NULL,
    `fh_revoked_at` DATETIME(6),
    `fk_usuario_id` BIGINT NOT NULL,
    `fk_replaced_by_id` BIGINT,
    PRIMARY KEY (`id_token`),
    UNIQUE KEY `uk_token_hash` (`tx_token_hash`),
    UNIQUE KEY `uk_replaced_by` (`fk_replaced_by_id`),
    CONSTRAINT `fk_token_usuario` FOREIGN KEY (`fk_usuario_id`) 
        REFERENCES `users` (`id_usuario`) ON DELETE CASCADE,
    CONSTRAINT `fk_token_replaced` FOREIGN KEY (`fk_replaced_by_id`) 
        REFERENCES `refresh_tokens` (`id_token`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ==========================================
-- 3. TABLAS DE PRODUCTOS Y CATÁLOGOS
-- ==========================================

-- Unidad de medida
CREATE TABLE `unidad_medida` (
    `id_unidad` BIGINT NOT NULL AUTO_INCREMENT,
    `tx_nombre` VARCHAR(100) NOT NULL,
    `tx_simbolo` VARCHAR(10) NOT NULL,
    `tx_tipo` VARCHAR(50),
    `es_activo` BIT(1) DEFAULT 1,
    `fh_fecha_registro` DATETIME(6) NOT NULL,
    PRIMARY KEY (`id_unidad`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Categoría
CREATE TABLE `categoria` (
    `id_categoria` BIGINT NOT NULL AUTO_INCREMENT,
    `tx_nombre` VARCHAR(100) NOT NULL,
    `tx_descripcion` VARCHAR(255),
    `es_activo` BIT(1) NOT NULL,
    `fh_fecha_registro` DATETIME(6) NOT NULL,
    `fh_fecha_actualizacion` DATETIME(6) NOT NULL,
    PRIMARY KEY (`id_categoria`),
    UNIQUE KEY `uk_categoria_nombre` (`tx_nombre`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Línea de producto
CREATE TABLE `linea_producto` (
    `id_linea` BIGINT NOT NULL AUTO_INCREMENT,
    `tx_nombre` VARCHAR(100) NOT NULL,
    `tx_descripcion` VARCHAR(255),
    `es_activo` BIT(1) NOT NULL,
    `fh_fecha_registro` DATETIME(6) NOT NULL,
    `fh_fecha_actualizacion` DATETIME(6) NOT NULL,
    PRIMARY KEY (`id_linea`),
    UNIQUE KEY `uk_linea_nombre` (`tx_nombre`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Materiales
CREATE TABLE `materiales` (
    `id_material` BIGINT NOT NULL AUTO_INCREMENT,
    `tx_nombre` VARCHAR(80) NOT NULL,
    `tx_descripcion` VARCHAR(255),
    `es_activo` BIT(1) DEFAULT 1,
    `fh_created_at` DATETIME(6),
    PRIMARY KEY (`id_material`),
    UNIQUE KEY `uk_material_nombre` (`tx_nombre`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Colores
CREATE TABLE `colores` (
    `id_color` BIGINT NOT NULL AUTO_INCREMENT,
    `tx_codigo` VARCHAR(10) NOT NULL,
    `tx_nombre` VARCHAR(30) NOT NULL,
    `tx_hex` VARCHAR(7),
    `es_activo` BIT(1) DEFAULT 1,
    `fh_created_at` DATETIME(6),
    PRIMARY KEY (`id_color`),
    UNIQUE KEY `uk_color_codigo` (`tx_codigo`),
    UNIQUE KEY `uk_color_nombre` (`tx_nombre`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Líneas (para jerarquía)
CREATE TABLE `lineas` (
    `id_linea` BIGINT NOT NULL AUTO_INCREMENT,
    `tx_codigo` VARCHAR(10) NOT NULL,
    `tx_nombre` VARCHAR(50) NOT NULL,
    `tx_descripcion` VARCHAR(255),
    `nu_orden` INT,
    `es_activo` BIT(1) DEFAULT 1,
    `fh_created_at` DATETIME(6),
    PRIMARY KEY (`id_linea`),
    UNIQUE KEY `uk_lineas_codigo` (`tx_codigo`),
    UNIQUE KEY `uk_lineas_nombre` (`tx_nombre`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Familias
CREATE TABLE `familias` (
    `id_familia` BIGINT NOT NULL AUTO_INCREMENT,
    `tx_codigo` VARCHAR(10) NOT NULL,
    `tx_nombre` VARCHAR(100) NOT NULL,
    `tx_descripcion` VARCHAR(255),
    `es_activo` BIT(1) DEFAULT 1,
    `fh_created_at` DATETIME(6),
    `fk_linea_id` BIGINT,
    PRIMARY KEY (`id_familia`),
    UNIQUE KEY `uk_familia_codigo` (`tx_codigo`),
    UNIQUE KEY `uk_familia_nombre` (`tx_nombre`),
    CONSTRAINT `fk_familia_linea` FOREIGN KEY (`fk_linea_id`) 
        REFERENCES `lineas` (`id_linea`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Estilos
CREATE TABLE `estilos` (
    `id_estilo` BIGINT NOT NULL AUTO_INCREMENT,
    `tx_nombre` VARCHAR(50) NOT NULL,
    `tx_descripcion` VARCHAR(255),
    `es_activo` BIT(1) DEFAULT 1,
    `fh_created_at` DATETIME(6),
    `fk_familia_id` BIGINT,
    PRIMARY KEY (`id_estilo`),
    UNIQUE KEY `uk_estilo_nombre` (`tx_nombre`),
    CONSTRAINT `fk_estilo_familia` FOREIGN KEY (`fk_familia_id`) 
        REFERENCES `familias` (`id_familia`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Niveles
CREATE TABLE `niveles` (
    `id_nivel` BIGINT NOT NULL AUTO_INCREMENT,
    `tx_codigo` VARCHAR(2) NOT NULL,
    `tx_nombre` VARCHAR(50) NOT NULL,
    `tx_descripcion` VARCHAR(255),
    `es_activo` BIT(1) DEFAULT 1,
    `fh_created_at` DATETIME(6),
    PRIMARY KEY (`id_nivel`),
    UNIQUE KEY `uk_nivel_codigo` (`tx_codigo`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tipos
CREATE TABLE `tipos` (
    `id_tipo` BIGINT NOT NULL AUTO_INCREMENT,
    `tx_nombre` VARCHAR(50) NOT NULL,
    `tx_descripcion` VARCHAR(255),
    `es_activo` BIT(1) DEFAULT 1,
    `fh_created_at` DATETIME(6),
    PRIMARY KEY (`id_tipo`),
    UNIQUE KEY `uk_tipo_nombre` (`tx_nombre`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Proveedor
CREATE TABLE `proveedor` (
    `id_proveedor` BIGINT NOT NULL AUTO_INCREMENT,
    `tx_razon_social` VARCHAR(255),
    `tx_rfc` VARCHAR(255),
    `tx_nombre` VARCHAR(255),
    `tx_apellido_paterno` VARCHAR(255),
    `tx_apellido_materno` VARCHAR(255),
    `tx_correo` VARCHAR(255),
    `tx_telefono` VARCHAR(255),
    `tx_calle` VARCHAR(255),
    `tx_numero_exterior` VARCHAR(255),
    `tx_numero_interior` VARCHAR(255),
    `tx_colonia` VARCHAR(255),
    `tx_ciudad` VARCHAR(255),
    `tx_estado` VARCHAR(255),
    `tx_codigo_postal` VARCHAR(255),
    `tx_tipo_insumo` ENUM('CARPINTERIA','HERRAJES','PINTURA','PLASTICOS','TAPICERIA'),
    `es_activo` BIT(1) DEFAULT 1,
    `fh_fecha_registro` DATE,
    `fh_fecha_ultimo_contacto` DATE,
    PRIMARY KEY (`id_proveedor`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Insumo
CREATE TABLE `insumo` (
    `id_insumo` BIGINT NOT NULL AUTO_INCREMENT,
    `tx_codigo` VARCHAR(150) NOT NULL,
    `tx_nombre` VARCHAR(150) NOT NULL,
    `tx_descripcion` VARCHAR(500),
    `tx_ubicacion` VARCHAR(255),
    `tx_columna` VARCHAR(255),
    `tx_fila` VARCHAR(255),
    `nu_stock_actual` DOUBLE NOT NULL,
    `nu_stock_minimo` DOUBLE,
    `nu_costo_cotizar` DOUBLE,
    `es_activo` BIT(1) NOT NULL,
    `fh_fecha_registro` DATETIME(6) NOT NULL,
    `fh_fecha_actualizacion` DATETIME(6) NOT NULL,
    `fk_unidad_medida_id` BIGINT NOT NULL,
    PRIMARY KEY (`id_insumo`),
    UNIQUE KEY `uk_insumo_nombre` (`tx_nombre`),
    CONSTRAINT `fk_insumo_unidad` FOREIGN KEY (`fk_unidad_medida_id`) 
        REFERENCES `unidad_medida` (`id_unidad`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ==========================================
-- 4. TABLAS DE PRODUCCIÓN Y OPERACIONES
-- ==========================================

-- Centro de trabajo
CREATE TABLE `centro_trabajo` (
    `id_centro` BIGINT NOT NULL AUTO_INCREMENT,
    `tx_codigo` VARCHAR(20) NOT NULL,
    `tx_nombre` VARCHAR(100) NOT NULL,
    `tx_descripcion` VARCHAR(255),
    `nu_capacidad_diaria` DOUBLE,
    `nu_horas_disponibles_dia` DOUBLE,
    `nu_costo_hora` DOUBLE NOT NULL,
    `tx_unidad_capacidad` VARCHAR(50),
    `es_activo` BIT(1) DEFAULT 1,
    `fh_fecha_registro` DATETIME(6) NOT NULL,
    `fh_fecha_actualizacion` DATETIME(6) NOT NULL,
    PRIMARY KEY (`id_centro`),
    UNIQUE KEY `uk_centro_codigo` (`tx_codigo`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Operación
CREATE TABLE `operacion` (
    `id_operacion` BIGINT NOT NULL AUTO_INCREMENT,
    `tx_codigo` VARCHAR(50) NOT NULL,
    `tx_nombre` VARCHAR(100) NOT NULL,
    `tx_descripcion` VARCHAR(500),
    `nu_tiempo_operacion` DOUBLE NOT NULL,
    `nu_costo_hora` DOUBLE,
    `nu_costo_minuto` DOUBLE,
    `es_activo` BIT(1) NOT NULL,
    `fh_fecha_registro` DATETIME(6) NOT NULL,
    `fh_fecha_actualizacion` DATETIME(6) NOT NULL,
    `fk_centro_trabajo_id` BIGINT NOT NULL,
    PRIMARY KEY (`id_operacion`),
    UNIQUE KEY `uk_operacion_codigo` (`tx_codigo`),
    CONSTRAINT `fk_operacion_centro` FOREIGN KEY (`fk_centro_trabajo_id`) 
        REFERENCES `centro_trabajo` (`id_centro`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Producto
CREATE TABLE `producto` (
    `id_producto` BIGINT NOT NULL AUTO_INCREMENT,
    `tx_sku` VARCHAR(50) NOT NULL,
    `tx_nombre` VARCHAR(200) NOT NULL,
    `tx_descripcion` VARCHAR(500),
    `tx_caracteristicas` VARCHAR(500),
    `tx_dimensiones` VARCHAR(100),
    `nu_peso_kg` DOUBLE,
    `es_activo` BIT(1) NOT NULL,
    `fh_fecha_registro` DATETIME(6) NOT NULL,
    `fh_fecha_actualizacion` DATETIME(6) NOT NULL,
    `fk_categoria_id` BIGINT,
    `fk_linea_id` BIGINT,
    `fk_material_id` BIGINT,
    PRIMARY KEY (`id_producto`),
    UNIQUE KEY `uk_producto_sku` (`tx_sku`),
    CONSTRAINT `fk_producto_categoria` FOREIGN KEY (`fk_categoria_id`) 
        REFERENCES `categoria` (`id_categoria`) ON DELETE SET NULL,
    CONSTRAINT `fk_producto_linea` FOREIGN KEY (`fk_linea_id`) 
        REFERENCES `linea_producto` (`id_linea`) ON DELETE SET NULL,
    CONSTRAINT `fk_producto_material` FOREIGN KEY (`fk_material_id`) 
        REFERENCES `materiales` (`id_material`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Productos Base (para variantes)
CREATE TABLE `productos_base` (
    `id_producto_base` BIGINT NOT NULL AUTO_INCREMENT,
    `tx_codigo` VARCHAR(30) NOT NULL,
    `tx_nombre` VARCHAR(200) NOT NULL,
    `tx_descripcion` VARCHAR(500),
    `es_activo` BIT(1) DEFAULT 1,
    `fh_created_at` DATETIME(6),
    `fh_updated_at` DATETIME(6),
    `fk_familia_id` BIGINT,
    PRIMARY KEY (`id_producto_base`),
    UNIQUE KEY `uk_producto_base_codigo` (`tx_codigo`),
    CONSTRAINT `fk_producto_base_familia` FOREIGN KEY (`fk_familia_id`) 
        REFERENCES `familias` (`id_familia`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Variantes
CREATE TABLE `variantes` (
    `id_variante` BIGINT NOT NULL AUTO_INCREMENT,
    `tx_sku` VARCHAR(30) NOT NULL,
    `tx_nombre` VARCHAR(200) NOT NULL,
    `tx_descripcion` VARCHAR(500),
    `es_activo` BIT(1) DEFAULT 1,
    `fh_created_at` DATETIME(6),
    `fh_updated_at` DATETIME(6),
    `fk_producto_base_id` BIGINT,
    `fk_color_id` BIGINT,
    `fk_nivel_id` BIGINT,
    PRIMARY KEY (`id_variante`),
    UNIQUE KEY `uk_variante_sku` (`tx_sku`),
    KEY `idx_variante_sku` (`tx_sku`),
    CONSTRAINT `fk_variante_producto_base` FOREIGN KEY (`fk_producto_base_id`) 
        REFERENCES `productos_base` (`id_producto_base`) ON DELETE CASCADE,
    CONSTRAINT `fk_variante_color` FOREIGN KEY (`fk_color_id`) 
        REFERENCES `colores` (`id_color`) ON DELETE SET NULL,
    CONSTRAINT `fk_variante_nivel` FOREIGN KEY (`fk_nivel_id`) 
        REFERENCES `niveles` (`id_nivel`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Imágenes
CREATE TABLE `imagenes` (
    `id_imagen` BIGINT NOT NULL AUTO_INCREMENT,
    `tx_url` VARCHAR(500) NOT NULL,
    `tx_alt_texto` VARCHAR(200),
    `nu_orden` INT,
    `es_principal` BIT(1) DEFAULT 0,
    `fh_created_at` DATETIME(6),
    `fk_variante_id` BIGINT,
    PRIMARY KEY (`id_imagen`),
    KEY `idx_imagen_variante` (`fk_variante_id`),
    KEY `idx_imagen_principal` (`es_principal`),
    CONSTRAINT `fk_imagen_variante` FOREIGN KEY (`fk_variante_id`) 
        REFERENCES `variantes` (`id_variante`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ==========================================
-- 5. TABLAS DE COMPRAS Y PROVEEDORES
-- ==========================================

-- Compra
CREATE TABLE `compra` (
    `id_compra` BIGINT NOT NULL AUTO_INCREMENT,
    `tx_folio` VARCHAR(50),
    `tx_numero_documento` VARCHAR(50),
    `tx_tipo_documento` VARCHAR(30),
    `tx_observaciones` VARCHAR(500),
    `tx_estado` VARCHAR(20),
    `nu_subtotal` DOUBLE,
    `nu_impuesto` DOUBLE,
    `nu_total` DOUBLE,
    `fh_fecha_compra` DATE NOT NULL,
    `fh_fecha_recepcion` DATE,
    `es_activo` BIT(1) NOT NULL,
    `fh_fecha_registro` DATETIME(6) NOT NULL,
    `fh_fecha_actualizacion` DATETIME(6) NOT NULL,
    `fk_proveedor_id` BIGINT NOT NULL,
    PRIMARY KEY (`id_compra`),
    CONSTRAINT `fk_compra_proveedor` FOREIGN KEY (`fk_proveedor_id`) 
        REFERENCES `proveedor` (`id_proveedor`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Detalle Compra
CREATE TABLE `detalle_compra` (
    `id_detalle` BIGINT NOT NULL AUTO_INCREMENT,
    `nu_cantidad` DOUBLE NOT NULL,
    `nu_cantidad_recibida` DOUBLE,
    `nu_factor_conversion` DOUBLE NOT NULL,
    `nu_precio_unitario` DOUBLE NOT NULL,
    `nu_subtotal` DOUBLE,
    `tx_observaciones` VARCHAR(255),
    `fh_fecha_registro` DATETIME(6) NOT NULL,
    `fh_fecha_actualizacion` DATETIME(6) NOT NULL,
    `fk_compra_id` BIGINT NOT NULL,
    `fk_insumo_id` BIGINT NOT NULL,
    `fk_unidad_compra_id` BIGINT NOT NULL,
    PRIMARY KEY (`id_detalle`),
    CONSTRAINT `fk_detalle_compra` FOREIGN KEY (`fk_compra_id`) 
        REFERENCES `compra` (`id_compra`) ON DELETE CASCADE,
    CONSTRAINT `fk_detalle_insumo` FOREIGN KEY (`fk_insumo_id`) 
        REFERENCES `insumo` (`id_insumo`),
    CONSTRAINT `fk_detalle_unidad_compra` FOREIGN KEY (`fk_unidad_compra_id`) 
        REFERENCES `unidad_medida` (`id_unidad`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ==========================================
-- 6. TABLAS DE COSTOS
-- ==========================================

-- Costo Indirecto
CREATE TABLE `costo_indirecto` (
    `id_costo_indirecto` BIGINT NOT NULL AUTO_INCREMENT,
    `tx_codigo` VARCHAR(20) NOT NULL,
    `tx_nombre` VARCHAR(100) NOT NULL,
    `tx_descripcion` VARCHAR(255),
    `tx_tipo` ENUM('FIJO','VARIABLE') NOT NULL,
    `tx_base_distribucion` ENUM('COSTO_DIRECTO','HORAS_MAQUINA','HORAS_MOD','METROS_CUADRADOS','PESO','UNIDADES','VOLUMEN') NOT NULL,
    `nu_monto_mensual` DOUBLE,
    `nu_porcentaje_asignado` DOUBLE,
    `nu_tasa_variable` DOUBLE,
    `es_activo` BIT(1) DEFAULT 1,
    `fh_fecha_registro` DATETIME(6) NOT NULL,
    `fh_fecha_actualizacion` DATETIME(6) NOT NULL,
    PRIMARY KEY (`id_costo_indirecto`),
    UNIQUE KEY `uk_costo_indirecto_codigo` (`tx_codigo`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Distribución Costo
CREATE TABLE `distribucion_costo` (
    `id_distribucion` BIGINT NOT NULL AUTO_INCREMENT,
    `nu_anio` INT NOT NULL,
    `nu_mes` INT NOT NULL,
    `nu_base_calculo` DOUBLE,
    `nu_monto_asignado` DOUBLE NOT NULL,
    `nu_porcentaje_participacion` DOUBLE,
    `fh_fecha_registro` DATETIME(6) NOT NULL,
    `fk_costo_indirecto_id` BIGINT NOT NULL,
    `fk_producto_id` BIGINT NOT NULL,
    PRIMARY KEY (`id_distribucion`),
    UNIQUE KEY `uk_distribucion_mensual` (`fk_costo_indirecto_id`, `fk_producto_id`, `nu_anio`, `nu_mes`),
    CONSTRAINT `fk_distribucion_costo` FOREIGN KEY (`fk_costo_indirecto_id`) 
        REFERENCES `costo_indirecto` (`id_costo_indirecto`) ON DELETE CASCADE,
    CONSTRAINT `fk_distribucion_producto` FOREIGN KEY (`fk_producto_id`) 
        REFERENCES `producto` (`id_producto`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ==========================================
-- 7. TABLAS DE PRODUCCIÓN
-- ==========================================

-- Producción
CREATE TABLE `produccion` (
    `id_produccion` BIGINT NOT NULL AUTO_INCREMENT,
    `tx_folio` VARCHAR(50) NOT NULL,
    `tx_estado` VARCHAR(20),
    `tx_observaciones` VARCHAR(500),
    `nu_cantidad` INT NOT NULL,
    `nu_costo_total` DOUBLE,
    `nu_costo_unitario` DOUBLE,
    `es_activo` BIT(1) NOT NULL,
    `fh_fecha_produccion` DATE NOT NULL,
    `fh_fecha_inicio` DATETIME(6),
    `fh_fecha_fin` DATETIME(6),
    `fh_fecha_registro` DATETIME(6) NOT NULL,
    `fh_fecha_actualizacion` DATETIME(6) NOT NULL,
    `fk_producto_id` BIGINT NOT NULL,
    PRIMARY KEY (`id_produccion`),
    UNIQUE KEY `uk_produccion_folio` (`tx_folio`),
    CONSTRAINT `fk_produccion_producto` FOREIGN KEY (`fk_producto_id`) 
        REFERENCES `producto` (`id_producto`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Producción Insumo
CREATE TABLE `produccion_insumo` (
    `id_prod_insumo` BIGINT NOT NULL AUTO_INCREMENT,
    `nu_cantidad_teorica` DOUBLE NOT NULL,
    `nu_cantidad_real` DOUBLE NOT NULL,
    `nu_costo_unitario` DOUBLE NOT NULL,
    `nu_costo_total` DOUBLE NOT NULL,
    `fh_fecha_registro` DATETIME(6) NOT NULL,
    `fk_produccion_id` BIGINT NOT NULL,
    `fk_insumo_id` BIGINT NOT NULL,
    PRIMARY KEY (`id_prod_insumo`),
    CONSTRAINT `fk_prodinsumo_produccion` FOREIGN KEY (`fk_produccion_id`) 
        REFERENCES `produccion` (`id_produccion`) ON DELETE CASCADE,
    CONSTRAINT `fk_prodinsumo_insumo` FOREIGN KEY (`fk_insumo_id`) 
        REFERENCES `insumo` (`id_insumo`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Producción Tiempo
CREATE TABLE `produccion_tiempo` (
    `id_prod_tiempo` BIGINT NOT NULL AUTO_INCREMENT,
    `nu_minutos_teoricos` DOUBLE NOT NULL,
    `nu_minutos_reales` DOUBLE NOT NULL,
    `nu_costo_minuto` DOUBLE NOT NULL,
    `nu_costo_total` DOUBLE NOT NULL,
    `fh_fecha_registro` DATETIME(6) NOT NULL,
    `fk_produccion_id` BIGINT NOT NULL,
    `fk_operacion_id` BIGINT NOT NULL,
    `fk_centro_trabajo_id` BIGINT,
    PRIMARY KEY (`id_prod_tiempo`),
    CONSTRAINT `fk_prodtiempo_produccion` FOREIGN KEY (`fk_produccion_id`) 
        REFERENCES `produccion` (`id_produccion`) ON DELETE CASCADE,
    CONSTRAINT `fk_prodtiempo_operacion` FOREIGN KEY (`fk_operacion_id`) 
        REFERENCES `operacion` (`id_operacion`),
    CONSTRAINT `fk_prodtiempo_centro` FOREIGN KEY (`fk_centro_trabajo_id`) 
        REFERENCES `centro_trabajo` (`id_centro`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ==========================================
-- 8. TABLAS DE LISTAS DE MATERIALES (BOM)
-- ==========================================

-- Producto Insumo (BOM)
CREATE TABLE `producto_insumo` (
    `id_bom` BIGINT NOT NULL AUTO_INCREMENT,
    `nu_cantidad` DOUBLE NOT NULL,
    `nu_desperdicio_porcentaje` DOUBLE,
    `tx_observaciones` VARCHAR(255),
    `fh_fecha_registro` DATETIME(6) NOT NULL,
    `fh_fecha_actualizacion` DATETIME(6) NOT NULL,
    `fk_producto_id` BIGINT NOT NULL,
    `fk_insumo_id` BIGINT NOT NULL,
    PRIMARY KEY (`id_bom`),
    UNIQUE KEY `uk_producto_insumo` (`fk_producto_id`, `fk_insumo_id`),
    CONSTRAINT `fk_bom_producto` FOREIGN KEY (`fk_producto_id`) 
        REFERENCES `producto` (`id_producto`) ON DELETE CASCADE,
    CONSTRAINT `fk_bom_insumo` FOREIGN KEY (`fk_insumo_id`) 
        REFERENCES `insumo` (`id_insumo`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Producto Operación (Ruta de producción)
CREATE TABLE `producto_operacion` (
    `id_prod_op` BIGINT NOT NULL AUTO_INCREMENT,
    `nu_orden` INT NOT NULL,
    `nu_cantidad` INT NOT NULL,
    `nu_tiempo_total` DOUBLE,
    `nu_importe_actividad` DOUBLE,
    `tx_observaciones` VARCHAR(500),
    `es_activo` BIT(1) NOT NULL,
    `fh_fecha_registro` DATETIME(6) NOT NULL,
    `fh_fecha_actualizacion` DATETIME(6) NOT NULL,
    `fk_producto_id` BIGINT NOT NULL,
    `fk_operacion_id` BIGINT NOT NULL,
    PRIMARY KEY (`id_prod_op`),
    UNIQUE KEY `uk_producto_operacion` (`fk_producto_id`, `fk_operacion_id`),
    CONSTRAINT `fk_prodop_producto` FOREIGN KEY (`fk_producto_id`) 
        REFERENCES `producto` (`id_producto`) ON DELETE CASCADE,
    CONSTRAINT `fk_prodop_operacion` FOREIGN KEY (`fk_operacion_id`) 
        REFERENCES `operacion` (`id_operacion`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ==========================================
-- 9. TABLAS DE INVENTARIO (KARDEX)
-- ==========================================

-- Kardex
CREATE TABLE `kardex` (
    `id_kardex` BIGINT NOT NULL AUTO_INCREMENT,
    `tx_concepto` VARCHAR(30) NOT NULL,
    `tx_tipo` VARCHAR(10) NOT NULL,
    `tx_documento` VARCHAR(50),
    `tx_referencia` VARCHAR(100),
    `tx_observaciones` VARCHAR(255),
    `tx_usuario` VARCHAR(50),
    `nu_cantidad` DOUBLE NOT NULL,
    `nu_stock_anterior` DOUBLE NOT NULL,
    `nu_stock_nuevo` DOUBLE NOT NULL,
    `nu_costo_unitario` DOUBLE NOT NULL,
    `nu_costo_total` DOUBLE NOT NULL,
    `fh_fecha` DATETIME(6) NOT NULL,
    `fh_fecha_registro` DATETIME(6) NOT NULL,
    `fk_insumo_id` BIGINT NOT NULL,
    `fk_compra_id` BIGINT,
    `fk_produccion_id` BIGINT,
    `fk_ajuste_id` BIGINT,
    PRIMARY KEY (`id_kardex`),
    CONSTRAINT `fk_kardex_insumo` FOREIGN KEY (`fk_insumo_id`) 
        REFERENCES `insumo` (`id_insumo`),
    CONSTRAINT `fk_kardex_compra` FOREIGN KEY (`fk_compra_id`) 
        REFERENCES `compra` (`id_compra`) ON DELETE SET NULL,
    CONSTRAINT `fk_kardex_produccion` FOREIGN KEY (`fk_produccion_id`) 
        REFERENCES `produccion` (`id_produccion`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
