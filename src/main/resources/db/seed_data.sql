-- ============================================================================
-- SCRIPT DE DATOS DE PRUEBA -- VIVIGO BACKEND (Azure SQL Server)
-- ============================================================================
-- Password para todos los usuarios: 123456
-- Hash BCrypt: $2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy
-- ============================================================================

-- ============================================
-- 1. USUARIOS (PK manual: UUID string)
-- ============================================
INSERT INTO dbo.usuario (id, nombre, email, contrasena, telefono, rol, fecha_nacimiento, foto, creado_en, estado, es_anfitrion)
VALUES
('a1b2c3d4-e5f6-7890-abcd-ef1234567890', N'Carlos López',     'carlos@email.com',     '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', '3001112233', 'Anfitrion',  '1985-03-15', NULL, SYSDATETIME(), 'ACTIVO', 1),
('b2c3d4e5-f6a7-8901-bcde-f12345678901', N'María García',     'maria@email.com',      '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', '3002223344', 'Anfitrion',  '1990-07-22', NULL, SYSDATETIME(), 'ACTIVO', 1),
('c3d4e5f6-a7b8-9012-cdef-123456789012', N'Juan Pérez',       'juan@email.com',       '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', '3003334455', 'Huesped',    '1995-11-10', NULL, SYSDATETIME(), 'ACTIVO', 0),
('d4e5f6a7-b8c9-0123-defa-234567890123', N'Ana Martínez',     'ana@email.com',        '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', '3004445566', 'Huesped',    '1992-05-30', NULL, SYSDATETIME(), 'ACTIVO', 0),
('0bcd1600-e201-4d3a-9e85-2ece9d5e2933', N'Usuario Prueba',   'test@email.com',       '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', '3005556677', 'Huesped',    '1993-08-12', NULL, SYSDATETIME(), 'ACTIVO', 0);

-- ============================================
-- 2. PERFILES ANFITRION
-- ============================================
SET IDENTITY_INSERT dbo.perfil_anfitrion ON;

INSERT INTO dbo.perfil_anfitrion (id, sobre_mi, documento_legal, usuario_id)
VALUES
(1, N'Anfitrión con más de 5 años de experiencia. Me encanta recibir huéspedes y compartir los mejores lugares de mi ciudad.', 'documento_carlos.pdf', 'a1b2c3d4-e5f6-7890-abcd-ef1234567890'),
(2, N'Encantada de ofrecer espacios acogedores para tus vacaciones. Me aseguro de que cada huésped tenga una estancia inolvidable.', 'documento_maria.pdf',   'b2c3d4e5-f6a7-8901-bcde-f12345678901');

SET IDENTITY_INSERT dbo.perfil_anfitrion OFF;

-- ============================================
-- 3. ALOJAMIENTOS
--    Columnas embedidas de Direccion:
--    ciudad, direccion, latitud, longitud
-- ============================================
SET IDENTITY_INSERT dbo.alojamiento ON;

INSERT INTO dbo.alojamiento (id, titulo, descripcion, ciudad, direccion, latitud, longitud, max_huespedes, creado_en, precio_por_noche, anfitrion_id, estado, promedio_calificaciones, numero_calificaciones)
VALUES
(1, N'Casa Campestre en Armenia',      N'Hermosa casa campestre con piscina privada, amplio jardín y zona de parrilla. Ideal para familias y grupos grandes. Capacidad para 8 personas.', 'ARMENIA',       N'Calle 10 # 15-30, Barrio Jardín', 4.5339, -75.6811, 8, SYSDATETIME(), 180000.0, 'a1b2c3d4-e5f6-7890-abcd-ef1234567890', 'ACTIVO', 4.8, 10),
(2, N'Apartamento en Medellín',        N'Moderno apartamento en El Poblado, cerca de centros comerciales, restaurantes y vida nocturna. Totalmente amoblado con acabados de lujo.',             'MEDELLIN',      N'Cra 43A # 8-50, Edificio Verde',    6.2415, -75.5769, 4, SYSDATETIME(), 250000.0, 'a1b2c3d4-e5f6-7890-abcd-ef1234567890', 'ACTIVO', 4.5, 8),
(3, N'Finca Ecoturística en Villavicencio', N'Finca rodeada de naturaleza, ideal para desconectarte. Incluye senderos ecológicos, piscina natural y zona de camping.', 'VILLAVICIENCIO', N'Vereda La Germanía, Km 12',         4.1245, -73.6034, 10, SYSDATETIME(), 320000.0, 'b2c3d4e5-f6a7-8901-bcde-f12345678901', 'ACTIVO', NULL, NULL);

SET IDENTITY_INSERT dbo.alojamiento OFF;

-- ============================================
-- 4. IMAGENES DE ALOJAMIENTOS (ElementCollection)
-- ============================================
INSERT INTO dbo.alojamiento_imagenes (alojamiento_id, imagenes)
VALUES
(1, 'https://res.cloudinary.com/vivigo/image/upload/casa_armenia_1.jpg'),
(1, 'https://res.cloudinary.com/vivigo/image/upload/casa_armenia_2.jpg'),
(1, 'https://res.cloudinary.com/vivigo/image/upload/casa_armenia_3.jpg'),
(2, 'https://res.cloudinary.com/vivigo/image/upload/apto_medellin_1.jpg'),
(2, 'https://res.cloudinary.com/vivigo/image/upload/apto_medellin_2.jpg'),
(3, 'https://res.cloudinary.com/vivigo/image/upload/finca_villavo_1.jpg'),
(3, 'https://res.cloudinary.com/vivigo/image/upload/finca_villavo_2.jpg');

-- ============================================
-- 5. SERVICIOS DE ALOJAMIENTOS (ElementCollection)
--    Servicio enum: PISCINA=0, DESAYUNO=1, AIRE_ACONDICIONADO=2, WIFI=3, ESTACIONAMIENTO=4
--    Sin @Enumerated(STRING) -> se almacena como ordinal (SMALLINT)
-- ============================================
INSERT INTO dbo.alojamiento_servicios (alojamiento_id, servicios)
VALUES
(1, 0),  -- PISCINA
(1, 3),  -- WIFI
(1, 4),  -- ESTACIONAMIENTO
(2, 3),  -- WIFI
(2, 2),  -- AIRE_ACONDICIONADO
(3, 0),  -- PISCINA
(3, 3),  -- WIFI
(3, 4),  -- ESTACIONAMIENTO
(3, 1);  -- DESAYUNO

-- ============================================
-- 6. RESERVAS
-- ============================================
SET IDENTITY_INSERT dbo.reserva ON;

INSERT INTO dbo.reserva (id, fecha_entrada, fecha_salida, creado_en, cantidad_huespedes, precio, estado, alojamiento_id, huesped_id, stripe_payment_intent_id, pago_estado, stripe_precio_en_centavos)
VALUES
(1, '2026-06-01', '2026-06-05', SYSDATETIME(), 4,  720000.0, 'CONFIRMADA', 1, 'c3d4e5f6-a7b8-9012-cdef-123456789012', 'pi_3NxAAAA1111BBBB', 'CAPTURADO',   72000000),
(2, '2026-06-15', '2026-06-18', SYSDATETIME(), 2,  750000.0, 'COMPLETADA', 2, 'd4e5f6a7-b8c9-0123-defa-234567890123', 'pi_3NxAAAA2222CCCC', 'CAPTURADO',   75000000),
(3, '2026-07-01', '2026-07-07', SYSDATETIME(), 6, 1920000.0, 'PENDIENTE',  3, 'c3d4e5f6-a7b8-9012-cdef-123456789012', NULL,                 'PENDIENTE',  NULL),
(4, '2026-05-10', '2026-05-12', SYSDATETIME(), 3,  360000.0, 'CANCELADA',  1, 'd4e5f6a7-b8c9-0123-defa-234567890123', 'pi_3NxAAAA3333DDDD', 'CANCELADO',  36000000),
(5, '2026-05-01', '2026-05-05', SYSDATETIME(), 2,  720000.0, 'COMPLETADA', 1, '0bcd1600-e201-4d3a-9e85-2ece9d5e2933', 'pi_3NxAAAA4444EEEE', 'CAPTURADO',   72000000);

SET IDENTITY_INSERT dbo.reserva OFF;

-- ============================================
-- 7. RESENAS
--    Columnas embedidas de Respuesta (SIN prefijo):
--    mensaje, respondido_en
-- ============================================
SET IDENTITY_INSERT dbo.resena ON;

INSERT INTO dbo.resena (id, calificacion, comentario, creado_en, usuario_id, alojamiento_id, mensaje, respondido_en)
VALUES
(1, 5.0, N'Excelente lugar, muy recomendado. La casa es hermosa y el anfitrión muy atento.', SYSDATETIME(), 'c3d4e5f6-a7b8-9012-cdef-123456789012', 1, N'¡Gracias Juan! Me alegra mucho que hayas disfrutado tu estadía. ¡Te esperamos de vuelta!', SYSDATETIME()),
(2, 4.0, N'Muy buen apartamento, bien ubicado. Solo faltaron algunas cobijas extras.',      SYSDATETIME(), 'd4e5f6a7-b8c9-0123-defa-234567890123', 2, NULL, NULL),
(3, 5.0, N'La finca es espectacular, la comida deliciosa y la atención inmejorable.',       SYSDATETIME(), 'c3d4e5f6-a7b8-9012-cdef-123456789012', 3, N'Muchas gracias, Juan. Fue un placer recibirte. ¡Vuelve pronto!', SYSDATETIME());

SET IDENTITY_INSERT dbo.resena OFF;

-- ============================================
-- 8. CHATS
-- ============================================
SET IDENTITY_INSERT dbo.chat ON;

INSERT INTO dbo.chat (id, usuario1_id, usuario2_id, creado_en, activo)
VALUES
(1, 'c3d4e5f6-a7b8-9012-cdef-123456789012', 'a1b2c3d4-e5f6-7890-abcd-ef1234567890', SYSDATETIME(), 1);

SET IDENTITY_INSERT dbo.chat OFF;

-- ============================================
-- 9. MENSAJES
-- ============================================
SET IDENTITY_INSERT dbo.mensaje ON;

INSERT INTO dbo.mensaje (id, contenido, fecha_envio, leido, remitente_id, destinatario_id, chat_id)
VALUES
(1, N'Hola Carlos, me gustaría saber si la casa campestre está disponible para el puente de junio.', SYSDATETIME(), 0, 'c3d4e5f6-a7b8-9012-cdef-123456789012', 'a1b2c3d4-e5f6-7890-abcd-ef1234567890', 1),
(2, N'¡Hola Juan! Sí, está disponible. ¿Qué fecha exacta tienes pensada?',                          SYSDATETIME(), 0, 'a1b2c3d4-e5f6-7890-abcd-ef1234567890', 'c3d4e5f6-a7b8-9012-cdef-123456789012', 1),
(3, N'Perfecto, sería del 1 al 5 de junio. Voy a hacer la reserva ahora mismo.',                    SYSDATETIME(), 0, 'c3d4e5f6-a7b8-9012-cdef-123456789012', 'a1b2c3d4-e5f6-7890-abcd-ef1234567890', 1);

SET IDENTITY_INSERT dbo.mensaje OFF;

-- ============================================
-- 10. CODIGOS DE REINICIO CONTRASENA (opcional)
-- ============================================
SET IDENTITY_INSERT dbo.contrasena_codigo_reinicio ON;

INSERT INTO dbo.contrasena_codigo_reinicio (id, codigo, creado_en, usuario_id)
VALUES
(1, 'ABC123XYZ', SYSDATETIME(), 'c3d4e5f6-a7b8-9012-cdef-123456789012');

SET IDENTITY_INSERT dbo.contrasena_codigo_reinicio OFF;

-- ============================================================================
-- FIN DEL SCRIPT
-- ============================================================================
PRINT 'Datos de prueba insertados correctamente.';
GO
