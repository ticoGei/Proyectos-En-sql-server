Create database Segunda_Avance_proyecto_Registro_Universidad_version_2;


 use Segunda_Avance_proyecto_Registro_Universidad_version_2; 
 /*
 ,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,
 ,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,
 -------------------------------------------------------------------------------
 Proyecto de base de datos Registro Universidad se lleva a cabo para solucionar 
 necesidades de base de datos para la sana gestion de ingreso de 
 estudiantes en las carreras universitarias como los cursos de especialidades 
 tecnicas. 
 ,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,

 --------------------------------------------------------------------------------
 Indice database Registro_Universidad. 
 1.Creación de base de datos Registro_Universidad.
 2.La creacion de las tablas en la area de carreras universitarias. 
 3.Trigger. de la tabla detalle matricula Universidad.
 4.La creacion de las tablas en la area de carrera de especialidades Tecnicas.
 5.Descrripción por cada tabla realializada en este proyecto. 
 6.Mostrar cada tabla en diccionario de datos. 
 7.Tigger de la tabla Estudiante carrera especialidades tecnicas. 
 8.Comprobación de la creación de las tablas en carreras Universitarias. 
 9.Comprobación de la creación de las tablas en Especialidades Tecnicas. 
 10.Creacion de las funciones join enfocadoas en carreras Especialidades Tecnica.
 11.Funciones de almacenamiento  Insert, update, delete, select all, select por id
 12.Agrupaciones. 
 13.Agrupación por cantidad de estudeintes Universitarios. 
 14.Impuesto de valor Agregado mayor monto. 
 15.Promedio de total de matriculas canceladas. 
 16.Identifica estudiante con cantidades materias maticuladas mas matricula.
 17.Motos a cancelas mayores de Ciento cinuenta mil colones. 
 18.Mostos maximo y minimo de total a pagar con impuestos matricula Univesidad.
 19.Respaldo full de base de datos. 

 ----------------------------------------------------------------------------------
 */
 ---Creacion de tablas. 

 ------Creado tabla Estudiantes. 
 Create table Tab_estudiantes(
 Cedula int  primary key not null, 
 Nombre varchar(25),
 Primer_apellido varchar(30) not null,
 Segundo_apellido varchar(30) not null,
 Edad int not null,
 Nacionalidad varchar(80),
 Correo varchar(250) not null, 
 Dirrecion varchar(205) not null

 );
 select*from Tab_estudiantes
 ---Tabla profesores---

 Create table Tab_profesores(
 Cedula_profesor int Primary key not null,
 Nombre_Profesor varchar(50) not null, 
 profesor_primer_apellido varchar(60) not null, 
 Profesor_segundo_apellido varchar(60) not null, 
 Edad_profesor int not null, 
 Nacionalidad_profesor varchar(80) not null,
 correo_profesor varchar(80) not null, 
 Direccion_Profesor varchar(200) not null
 );
 -----tabla carreras---.

 Create table Tab_Carreras(
 ID_carrera int primary key not null,
 Carrera varchar(75) not null


 );
 -----crear tabla Tab_Materias-----
 create table Tab_materias(
 ID_materia int primary key not null,
 materia varchar(90) not null,
 Requisitos varchar(263) not null,
 Precio_materia float(25),
 Precio_matricula float not null,
 horario varchar(120) not null
 
 )
 select*from Tab_materias
 ----Tabla detalle matricula-----
 Create table Detalle_carrera_materias(
 Id_detalle_matricula int primary key not null,
 cedula int not null,
 Nombre varchar(80)not null,
 ID_carrera int not null,
 Carrera varchar(120)not null,
 ID_materia int  not null,
 Materia varchar(80) not null,
 Precio_materia float(25),
 total_pagar_Materias float not null,
 Precio_matricula float not null,
 Total_pagar_sin_Impuestos float not null,
 total_Impuestos float not null, 
 Cedula_profesor int not null, 
 Nombre_Profesor varchar(90)not null,
 horario varchar(90)not null,
 fecha DATETIME not null,
 FOREIGN KEY (Cedula) REFERENCES Tab_estudiantes(Cedula),
 FOREIGN KEY (ID_carrera) REFERENCES Tab_Carreras(ID_carrera),
 FOREIGN KEY (ID_materia) REFERENCES Tab_materias(ID_materia),
 FOREIGN KEY (Cedula_profesor ) REFERENCES Tab_profesores(Cedula_profesor),
 )
 Create table Tab_Auditoria_matricula(
 IdAuditoria_Detalle_carrera_matricula int primary key Identity(1,1),
 Id_detalle_matricula_Afectado int not null,
 Operacion varchar(90),
 cedula_Afectada int not null,
 Nombre_Afectada varchar(80)not null,
 ID_carrera_Afectada int not null,
 Carrera_Afectada varchar(120)not null,
 ID_materia_Afectada int  not null,
 Materia_Afectada varchar(80) not null,
 Precio_materia_Afectada float(25),
 total_pagar_Materias_Afectada float not null,
 Precio_matricula_Afectada float not null,
 Total_pagar_sin_Impuestos_Afectada float not null,
 total_Impuestos_Afectada float not null, 
 Cedula_profesor_Afectada int not null, 
 Nombre_Profesor_Afectada varchar(90)not null,
 horario_Afectada varchar(90)not null,
 fecha_Afectada DATETIME not null,
 UsuarioCambio VARCHAR(100) DEFAULT SUSER_SNAME(), -- Usuario que hizo el cambio
 FechaCambio DATETIME DEFAULT GETDATE()

 );
 select*from Tab_Auditoria_matricula

 ---trigger de la tabla Detalle matricula Universidad.
 CREATE TRIGGER Tab_Auditoria_matricula_2
ON Detalle_carrera_materias
AFTER INSERT, UPDATE, DELETE
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @Usuario VARCHAR(100) = SUSER_SNAME();
    DECLARE @Fecha   DATETIME    = GETDATE();

    ----------------------------------------------------------------
    -- 1) INSERTS  -> registrar la fila nueva (operacion = 'INSERT')
    ----------------------------------------------------------------
    IF EXISTS(SELECT 1 FROM inserted) AND NOT EXISTS(SELECT 1 FROM deleted)
    BEGIN
        INSERT INTO Tab_Auditoria_matricula
        (
            Id_detalle_matricula_Afectado,
            Operacion,
            cedula_Afectada,
            Nombre_Afectada,
            ID_carrera_Afectada,
            Carrera_Afectada,
            ID_materia_Afectada,
            Materia_Afectada,
            Precio_materia_Afectada,
            total_pagar_Materias_Afectada,
            Precio_matricula_Afectada,
            Total_pagar_sin_Impuestos_Afectada,
            total_Impuestos_Afectada,
            Cedula_profesor_Afectada,
            Nombre_Profesor_Afectada,
            horario_Afectada,
            fecha_Afectada,
            UsuarioCambio,
            FechaCambio
        )
        SELECT
            i.Id_detalle_matricula,
            'INSERT',
            i.cedula,
            i.nombre,
            i.ID_carrera,
            i.Carrera,
            i.ID_materia,
            i.materia,
            i.Precio_materia,
            i.total_pagar_Materias,
            i.Precio_matricula,
            i.Total_pagar_sin_Impuestos,
            i.total_Impuestos,
            i.Cedula_profesor,
            i.Nombre_Profesor,
            i.horario,
            i.fecha,
            @Usuario,
            @Fecha
        FROM inserted i;
    END

    ----------------------------------------------------------------
    -- 2) DELETES -> registrar la fila eliminada (operacion = 'DELETE')
    ----------------------------------------------------------------
    ELSE IF EXISTS(SELECT 1 FROM deleted) AND NOT EXISTS(SELECT 1 FROM inserted)
    BEGIN
        INSERT INTO Tab_Auditoria_matricula
        (
            Id_detalle_matricula_Afectado,
            Operacion,
            cedula_Afectada,
            Nombre_Afectada,
            ID_carrera_Afectada,
            Carrera_Afectada,
            ID_materia_Afectada,
            Materia_Afectada,
            Precio_materia_Afectada,
            total_pagar_Materias_Afectada,
            Precio_matricula_Afectada,
            Total_pagar_sin_Impuestos_Afectada,
            total_Impuestos_Afectada,
            Cedula_profesor_Afectada,
            Nombre_Profesor_Afectada,
            horario_Afectada,
            fecha_Afectada,
            UsuarioCambio,
            FechaCambio
        )
        SELECT
            d.Id_detalle_matricula,
            'DELETE',
            d.cedula,
            d.nombre,
            d.ID_carrera,
            d.Carrera,
            d.ID_materia,
            d.materia,
            d.Precio_materia,
            d.total_pagar_Materias,
            d.Precio_matricula,
            d.Total_pagar_sin_Impuestos,
            d.total_Impuestos,
            d.Cedula_profesor,
            d.Nombre_Profesor,
            d.horario,
            d.fecha,
            @Usuario,
            @Fecha
        FROM deleted d;
    END

    ----------------------------------------------------------------
    -- 3) UPDATES -> registrar dos filas por cada fila modificada:
    --    a) valores antiguos  -> Operacion = 'UPDATE_OLD'
    --    b) valores nuevos    -> Operacion = 'UPDATE_NEW'
    ----------------------------------------------------------------
    ELSE IF EXISTS(SELECT 1 FROM inserted) AND EXISTS(SELECT 1 FROM deleted)
    BEGIN
        -- A. Insertar valores antiguos (deleted)
        INSERT INTO Tab_Auditoria_matricula
        (
            Id_detalle_matricula_Afectado,
            Operacion,
            cedula_Afectada,
            Nombre_Afectada,
            ID_carrera_Afectada,
            Carrera_Afectada,
            ID_materia_Afectada,
            Materia_Afectada,
            Precio_materia_Afectada,
            total_pagar_Materias_Afectada,
            Precio_matricula_Afectada,
            Total_pagar_sin_Impuestos_Afectada,
            total_Impuestos_Afectada,
            Cedula_profesor_Afectada,
            Nombre_Profesor_Afectada,
            horario_Afectada,
            fecha_Afectada,
            UsuarioCambio,
            FechaCambio
        )
        SELECT
            d.Id_detalle_matricula,
            'UPDATE_OLD',
            d.cedula,
            d.nombre,
            d.ID_carrera,
            d.Carrera,
            d.ID_materia,
            d.materia,
            d.Precio_materia,
            d.total_pagar_Materias,
            d.Precio_matricula,
            d.Total_pagar_sin_Impuestos,
            d.total_Impuestos,
            d.Cedula_profesor,
            d.Nombre_Profesor,
            d.horario,
            d.fecha,
            @Usuario,
            @Fecha
        FROM deleted d;

        -- B. Insertar valores nuevos (inserted)
        INSERT INTO Tab_Auditoria_matricula
        (
            Id_detalle_matricula_Afectado,
            Operacion,
            cedula_Afectada,
            Nombre_Afectada,
            ID_carrera_Afectada,
            Carrera_Afectada,
            ID_materia_Afectada,
            Materia_Afectada,
            Precio_materia_Afectada,
            total_pagar_Materias_Afectada,
            Precio_matricula_Afectada,
            Total_pagar_sin_Impuestos_Afectada,
            total_Impuestos_Afectada,
            Cedula_profesor_Afectada,
            Nombre_Profesor_Afectada,
            horario_Afectada,
            fecha_Afectada,
            UsuarioCambio,
            FechaCambio
        )
        SELECT
            i.Id_detalle_matricula,
            'UPDATE_NEW',
            i.cedula,
            i.nombre,
            i.ID_carrera,
            i.Carrera,
            i.ID_materia,
            i.materia,
            i.Precio_materia,
            i.total_pagar_Materias,
            i.Precio_matricula,
            i.Total_pagar_sin_Impuestos,
            i.total_Impuestos,
            i.Cedula_profesor,
            i.Nombre_Profesor,
            i.horario,
            i.fecha,
            @Usuario,
            @Fecha
        FROM inserted i;
    END

END
GO

-----Crear Operaciones de registros. 
----Insert


INSERT INTO Detalle_carrera_materias (
    Id_detalle_matricula, Cedula, Nombre, ID_carrera, Carrera, 
    ID_materia, Materia, Precio_materia, Total_pagar_Materias, 
    Precio_matricula, Total_pagar_sin_Impuestos, Total_Impuestos,
    Cedula_profesor, Nombre_Profesor, Horario, Fecha
)
VALUES

---UPDATE 
UPDATE Detalle_carrera_materias
set Nombre_Profesor='Pedro'
where Cedula=1024;

--ELIMINAR
DELETE FROM Detalle_carrera_materias
WHERE cedula = 1025;



--(31, 1001, 'Juan Gómez Ramírez', 1, 'Ingeniería en Sistemas', 201, 'Programación I', 50000, 50000, 20000, (50000+20000), (50000+20000)*0.13, 101, 'Carlos Gómez', '2025-03-03 08:00', GETDATE())




---fin del trigger 
 


 ------Creado tabla Estudiantes. 
 Create table Tab_estudiantes_tecnicos(
 Cedula_Estudiente_Especialidad_tecnica int  primary key not null, 
 Nombre varchar(25),
 Primer_apellido_Estudiente_Especialidad_tecnica varchar(30) not null,
 Segundo_apellido_Estudiente_Especialidad_tecnica varchar(30) not null,
 Edad_Estudiente_Especialidad_tecnica int not null,
 Nacionalidad_Estudiente_Especialidad_tecnica varchar(80),
 Correo_Estudiente_Especialidad_tecnica varchar(250) not null, 
 Dirrecion_Estudiente_Especialidad_tecnica varchar(205) not null
 )

 ---trigger de la tabla Tab_estudiante_tecnicos
Create table Auditoria_Tab_Estudiantes_tecnicos(
Auditoria_Indentificador int primary key identity(1,1) not null,
Cedula_Estudiente_Especialidad_tecnica int not null,
Operacion varchar(90) not null,
Descripcion_movimiento varchar(max),
Usaurio_Responsable varchar(100) default suser_sname(),
Fecha_Evento datetime default getdate()


)
create trigger Auditoria_Tab_Estudiantes_tecnico
on Tab_estudiantes_tecnicos
after insert, update, delete 
as 
begin 
	set nocount on;
    Declare @Cedula_estudiante_anterior int;
    Declare @Nombre_anterior varchar;
    Declare @Primer_apellido varchar;
    Declare @SegundoApellido varchar;
    Declare @Edad int;
    Declare @Nacionalidad varchar;
    Declare @correo varchar;
    Declare @Direccion varchar;
    Declare @Descripcion varchar(max);


	-- ==========================================================
    -- 1. Lógica para INSERCIÓN (Usando la tabla 'Inserted')
    -- ==========================================================

	if exists (select 1 from inserted) and not exists(select 1 from deleted) 
	begin
		select @Cedula_estudiante_anterior= Cedula_Estudiente_Especialidad_tecnica from Inserted;
		set @Descripcion = 'Producto insertado: ' +   (SELECT Nombre FROM Inserted) + 
                           ' | Primer Apellido: ' + CAST((SELECT Primer_apellido_Estudiente_Especialidad_tecnica FROM Inserted) AS VARCHAR) + 
                           ' | Segundo Apellido: ' + CAST((SELECT Segundo_apellido_Estudiente_Especialidad_tecnica FROM Inserted) AS VARCHAR) + 
                           ' | Edad: ' + CAST((SELECT Edad_Estudiente_Especialidad_tecnica FROM Inserted) AS VARCHAR) + 
                           ' | Nacionalidad: ' + CAST((SELECT Nacionalidad_Estudiente_Especialidad_tecnica FROM Inserted) AS VARCHAR) + 
                           ' | Correo: ' + CAST((SELECT Correo_Estudiente_Especialidad_tecnica FROM Inserted) AS VARCHAR) + 
                           ' | Dirección: ' + CAST((SELECT Dirrecion_Estudiente_Especialidad_tecnica  FROM Inserted) AS VARCHAR);
      
		insert into Auditoria_Tab_Estudiantes_tecnicos(Cedula_Estudiente_Especialidad_tecnica, operacion, Descripcion_movimiento )
		values (@Cedula_estudiante_anterior, 'INSERT', @Descripcion)

	end 
-- ==========================================================
    -- 2. Lógica para ELIMINACIÓN (Usando la tabla 'Deleted')
    -- ==========================================================
	else if exists(select 1 from deleted) and not exists (select 1 from inserted)
	begin
		set @Descripcion = 'Registro de Estudiante Eliminado: ' +   (SELECT Nombre FROM Inserted) + 
                           ' | Primer Apellido: ' + CAST((SELECT Primer_apellido_Estudiente_Especialidad_tecnica FROM Inserted) AS VARCHAR) + 
                           ' | Segundo Apellido: ' + CAST((SELECT Segundo_apellido_Estudiente_Especialidad_tecnica FROM Inserted) AS VARCHAR) + 
                           ' | Edad: ' + CAST((SELECT Edad_Estudiente_Especialidad_tecnica FROM Inserted) AS VARCHAR) + 
                           ' | Nacionalidad: ' + CAST((SELECT Nacionalidad_Estudiente_Especialidad_tecnica FROM Inserted) AS VARCHAR) + 
                           ' | Correo: ' + CAST((SELECT Correo_Estudiente_Especialidad_tecnica FROM Inserted) AS VARCHAR) + 
                           ' | Dirección: ' + CAST((SELECT Dirrecion_Estudiente_Especialidad_tecnica  FROM Inserted) AS VARCHAR);
      

			
			
			insert into Auditoria_Tab_Estudiantes_tecnicos(Cedula_Estudiente_Especialidad_tecnica, operacion, Descripcion_movimiento )
		values (@Cedula_estudiante_anterior, 'DELETE', @Descripcion)
	end 

    -- ==========================================================
    -- 3. Lógica para ACTUALIZACIÓN (Usando 'Inserted' y 'Deleted')
    -- ==========================================================
	else if exists(select 1 from inserted) and exists(select 1 from deleted)
	begin
		select @Cedula_estudiante_anterior = Cedula_Estudiente_Especialidad_tecnica from inserted;
		-- construir la descripción nueva. Inserted y Deleted 
		set @descripcion = 'Campos Actualizados';

--> nombre Estudiante 
		if (select Nombre from inserted) <> (select Nombre from deleted)
		begin 
			set @descripcion = @descripcion + + ' | Nombre: ' + (SELECT Nombre FROM Deleted) 
				+ ' -> ' + (SELECT Nombre FROM Inserted);
		end 
        --nombre Estudiante 
		if (select Primer_apellido_Estudiente_Especialidad_tecnica from inserted) <> (select Primer_apellido_Estudiente_Especialidad_tecnica from deleted)
		begin 
			set @descripcion = @descripcion + + ' | Primer Apellido: ' + (SELECT Primer_apellido_Estudiente_Especialidad_tecnica FROM Deleted) 
				+ ' -> ' + (SELECT Primer_apellido_Estudiente_Especialidad_tecnica FROM Inserted);
		end 
        if (select Primer_apellido_Estudiente_Especialidad_tecnica from inserted) <> (select Primer_apellido_Estudiente_Especialidad_tecnica from deleted)
		begin 
			set @descripcion = @descripcion + + ' | Segundo Apellido: ' + (SELECT Segundo_apellido_Estudiente_Especialidad_tecnica FROM Deleted) 
				+ ' -> ' + (SELECT Segundo_apellido_Estudiente_Especialidad_tecnica FROM Inserted);
		end 
        if (select Edad_Estudiente_Especialidad_tecnica from inserted) <> (select Edad_Estudiente_Especialidad_tecnica from deleted)
		begin 
			SET @Descripcion = @Descripcion + ' | Edad: ' + CAST((SELECT Edad_Estudiente_Especialidad_tecnica FROM Deleted) AS VARCHAR) 
			+ ' -> ' + CAST((SELECT Edad_Estudiente_Especialidad_tecnica FROM Inserted) AS VARCHAR);
		end 
        if (select Nacionalidad_Estudiente_Especialidad_tecnica from inserted) <> (select Nacionalidad_Estudiente_Especialidad_tecnica from deleted)
		begin 
			set @descripcion = @descripcion + + ' | Nacionalidad: ' + (SELECT Nacionalidad_Estudiente_Especialidad_tecnica FROM Deleted) 
				+ ' -> ' + (SELECT Nacionalidad_Estudiente_Especialidad_tecnica FROM Inserted);
        end
        if (select Correo_Estudiente_Especialidad_tecnica from inserted) <> (select Correo_Estudiente_Especialidad_tecnica from deleted)
		begin 
			set @descripcion = @descripcion + + ' | Correo: ' + (SELECT Correo_Estudiente_Especialidad_tecnica FROM Deleted) 
				+ ' -> ' + (SELECT Correo_Estudiente_Especialidad_tecnica FROM Inserted);
        end
        if (select Dirrecion_Estudiente_Especialidad_tecnica from inserted) <> (select Dirrecion_Estudiente_Especialidad_tecnica from deleted)
		begin 
			set @descripcion = @descripcion + + ' | : ' + (SELECT Dirrecion_Estudiente_Especialidad_tecnica FROM Deleted) 
				+ ' -> ' + (SELECT Dirrecion_Estudiente_Especialidad_tecnica FROM Inserted);
        end
        if @descripcion <> 'Campos Actualizados'
		begin
        insert into Auditoria_Tab_Estudiantes_tecnicos(Cedula_Estudiente_Especialidad_tecnica, operacion, Descripcion_movimiento )
		values (@Cedula_estudiante_anterior, 'UPDATE', @Descripcion)

        end
   end
  end
  ---Insertar

  INSERT INTO Tab_estudiantes_tecnicos
(Cedula_Estudiente_Especialidad_tecnica, Nombre, Primer_apellido_Estudiente_Especialidad_tecnica,
Segundo_apellido_Estudiente_Especialidad_tecnica, Edad_Estudiente_Especialidad_tecnica, Nacionalidad_Estudiente_Especialidad_tecnica,
Correo_Estudiente_Especialidad_tecnica, Dirrecion_Estudiente_Especialidad_tecnica)
VALUES
(1027,'Juan','Perez','Lopez',20,'Costarricense','juan.perez@correo.com','San José')


SELECT * FROM Auditoria_Tab_Estudiantes_tecnicos ORDER BY Cedula_Estudiente_Especialidad_tecnica;


----Update---
update Tab_estudiantes_tecnicos
set Edad_Estudiente_Especialidad_tecnica=25
where Cedula_Estudiente_Especialidad_tecnica=1026;



----Eliminar
DELETE FROM Tab_estudiantes_tecnicos
WHERE Cedula_Estudiente_Especialidad_tecnica= 1012;

select*from Tab_estudiantes_tecnicos

 ---Fin del trigger tab_Estudiante_tecnicos



 ---Creacion tabla profesores especialidades Tecnicas---
 Create table Tab_profesores_Especialidades_Tecnicas(
 Cedula_profesor_Especialidades_Tecnicas int Primary key not null,
 Nombre_Profesor_Especialidades_Tecnicas varchar(50) not null, 
 profesor_primer_apellido_Especialidades_Tecnicas varchar(60) not null, 
 Profesor_segundo_apellido_Especialidades_Tecnicas varchar(60) not null, 
 Edad_profesor_Especialidades_Tecnicas int not null, 
 Nacionalidad_profesor_Especialidades_Tecnicas varchar(80) not null,
 correo_profesor_Especialidades_Tecnicas varchar(80) not null, 
 Direccion_Profesor_Especialidades_Tecnicas varchar(200) not null
 );

 ---Creación tabla Especialidades Tecnicas---
 Create table Carreras_Tecnicas(
 ID_Carrera_Tecnica int Primary key not null,
 Especialidad_Tecnica varchar(90) not null, 
 )
 
 ---Creacion tabla materias_Especialidades tecnicas---
 Create table Materias_Especialidades_Tecnicas(
 Id_Materia_especialidad_Tecnica int primary key not null, 
 Materia_especialidad varchar(90) not null,
 Requisitos varchar(90) not null,
 Monto_por_Materia float not null,
 Matricula_Especialidad float not null, 
 Horario datetime not null, 

 )

 CREATE TABLE Detalle_matricula_Carreras_Tecnicas(
    Id_detalle_matricula_Tecnica INT PRIMARY KEY NOT NULL,
    Cedula_Estudiente_Especialidad_tecnica INT NOT NULL,
    Nombre_Estudiante_Tecnico VARCHAR(80) NOT NULL,
    ID_Carrera_Tecnica INT NOT NULL,
    Especialidad_Tecnica VARCHAR(120) NOT NULL,
    Id_Materia_especialidad_Tecnica INT NOT NULL,
    Materia_Especialidad_Tecnica VARCHAR(90) NOT NULL,
    Precio_Materia_Tecnica FLOAT(25),
    Total_Pagar_Materias_Tecnicas FLOAT NOT NULL,
    Precio_Matricula_Tecnica FLOAT NOT NULL,
    Total_Pagar_sin_Impuestos_Tecnica FLOAT NOT NULL,
    Total_Impuestos_Tecnica FLOAT NOT NULL,
    Cedula_profesor_Especialidades_Tecnicas INT NOT NULL,
    Nombre_Profesor_Especialidad_Tecnica VARCHAR(90) NOT NULL,
    Horario_Materia_Tecnica VARCHAR(90) NOT NULL,
    Fecha_Matricula_Tecnica DATETIME NOT NULL,
    FOREIGN KEY (Cedula_Estudiente_Especialidad_tecnica) REFERENCES Tab_estudiantes_tecnicos(Cedula_Estudiente_Especialidad_tecnica),
    FOREIGN KEY (ID_Carrera_Tecnica) REFERENCES Carreras_Tecnicas(ID_Carrera_Tecnica),
    FOREIGN KEY (Id_Materia_especialidad_Tecnica) REFERENCES Materias_Especialidades_Tecnicas(Id_Materia_especialidad_Tecnica),
    FOREIGN KEY (Cedula_profesor_Especialidades_Tecnicas) REFERENCES Tab_profesores_Especialidades_Tecnicas(Cedula_profesor_Especialidades_Tecnicas)
);
--Parte de Descripcion y diccionario de datos.----

---Cometario de la tabla Tab_estudiantes.---
Exec sp_addextendedproperty 
	@name = N'MS_Description',
	@value = N'Lista de Estudiantes de estudiates activos',
	@Level0type = N'SCHEMA',
	@Level0name = N'dbo',
	@Level1type = N'TABLE',
	@Level1name = N'Tab_estudiantes'

---Descripción la primera columna cedula.---
EXEC sp_addextendedproperty 
    @name = N'MS_Description', 
    @value = N'Identificador único cedula de estudiante. Es la clave primaria (PK).',
    @level0type = N'SCHEMA', 
    @level0name = N'dbo', 
    @level1type = N'TABLE', 
    @level1name = N'Tab_estudiantes', 
    @level2type = N'COLUMN', 
    @level2name = N'Cedula';
---Descripción Segunda Columna nombre del estudiante.---
EXEC sp_addextendedproperty 
    @name = N'MS_Description', 
    @value = N'Descripción de Nombre Del estudiante. tipo de dato varchar.',
    @level0type = N'SCHEMA', 
    @level0name = N'dbo', 
    @level1type = N'TABLE', 
    @level1name = N'Tab_estudiantes', 
    @level2type = N'COLUMN', 
    @level2name = N'Nombre';

---Descripción Tercera Columna Primer Apellido del estudiante.---
EXEC sp_addextendedproperty 
    @name = N'MS_Description', 
    @value = N'Identificador Primer apellido de Estudiante tipo de dato varchar',
    @level0type = N'SCHEMA', 
    @level0name = N'dbo', 
    @level1type = N'TABLE', 
    @level1name = N'Tab_estudiantes', 
    @level2type = N'COLUMN', 
    @level2name = N'Primer_apellido';
---Descripción Cuarta Columna segundo Apellido del estudiante.---
EXEC sp_addextendedproperty 
    @name = N'MS_Description', 
    @value = N'Identificador Segundo apellido de Estudiante tipo dato varchar',
    @level0type = N'SCHEMA', 
    @level0name = N'dbo', 
    @level1type = N'TABLE', 
    @level1name = N'Tab_estudiantes', 
    @level2type = N'COLUMN', 
    @level2name = N'Segundo_apellido';

     ---Descripción quinta columna edad del estudiante.---
EXEC sp_addextendedproperty 
    @name = N'MS_Description', 
    @value = N'Identificador de la Edad del Estudiante tipo de dato int',
    @level0type = N'SCHEMA', 
    @level0name = N'dbo', 
    @level1type = N'TABLE', 
    @level1name = N'Tab_estudiantes', 
    @level2type = N'COLUMN', 
    @level2name = N'Edad';
---Descripcion de la sexta columna edad tipo de dato int---
EXEC sp_addextendedproperty 
    @name = N'MS_Description', 
    @value = N'Identificador Nacionalidad de estudiante tipo de dato varchar',
    @level0type = N'SCHEMA', 
    @level0name = N'dbo', 
    @level1type = N'TABLE', 
    @level1name = N'Tab_estudiantes', 
    @level2type = N'COLUMN', 
    @level2name = N'Nacionalidad';

    ---Descripción septima columna Correo del estudiante.---
EXEC sp_addextendedproperty 
    @name = N'MS_Description', 
    @value = N'Identificador correo Del estudiante tipo varchar',
    @level0type = N'SCHEMA', 
    @level0name = N'dbo', 
    @level1type = N'TABLE', 
    @level1name = N'Tab_estudiantes', 
    @level2type = N'COLUMN', 
    @level2name = N'Correo';

    ---Descripción optava Columna direccion de Estudiante tipo de dato varchar.---
EXEC sp_addextendedproperty 
    @name = N'MS_Description', 
    @value = N'Identificador Primer apellido de Estudiante Tipo dato Varchar',
    @level0type = N'SCHEMA', 
    @level0name = N'dbo', 
    @level1type = N'TABLE', 
    @level1name = N'Tab_estudiantes', 
    @level2type = N'COLUMN', 
    @level2name = N'Dirrecion';
---Fin de la Descripcion de la tabla Tab_estudiantes. 

---################################################################---

---Descripción de la tabla profesores.---
Exec sp_addextendedproperty 
	@name = N'MS_Description',
	@value = N'Lista de Profesores en planilla activos',
	@Level0type = N'SCHEMA',
	@Level0name = N'dbo',
	@Level1type = N'TABLE',
	@Level1name = N'Tab_profesores'

---Descripción la primera columna cedula  profesor.---
EXEC sp_addextendedproperty 
    @name = N'MS_Description', 
    @value = N'Identificador único cedula del Profesor. Es la clave primaria (PK).',
    @level0type = N'SCHEMA', 
    @level0name = N'dbo', 
    @level1type = N'TABLE', 
    @level1name = N'Tab_profesores', 
    @level2type = N'COLUMN', 
    @level2name = N'Cedula_profesor';
---Descripción Segunda Columna nombre del profesor.---
EXEC sp_addextendedproperty 
    @name = N'MS_Description', 
    @value = N'Descripción de Nombre Del Profesor. tipo de dato varchar.',
    @level0type = N'SCHEMA', 
    @level0name = N'dbo', 
    @level1type = N'TABLE', 
    @level1name = N'Tab_profesores', 
    @level2type = N'COLUMN', 
    @level2name = N'Nombre_Profesor';

---Descripción Tercera Columna Primer Apellido del Profesor.---
EXEC sp_addextendedproperty 
    @name = N'MS_Description', 
    @value = N'Identificador Primer apellido del profesor tipo de dato varchar',
    @level0type = N'SCHEMA', 
    @level0name = N'dbo', 
    @level1type = N'TABLE', 
    @level1name = N'Tab_profesores', 
    @level2type = N'COLUMN', 
    @level2name = N'profesor_primer_apellido';
---Descripción cuarta columna segundo Apellido del estudiante.---
EXEC sp_addextendedproperty 
    @name = N'MS_Description', 
    @value = N'Identificador Segundo apellido del profesor tipo dato varchar',
    @level0type = N'SCHEMA', 
    @level0name = N'dbo', 
    @level1type = N'TABLE', 
    @level1name = N'Tab_profesores', 
    @level2type = N'COLUMN', 
    @level2name = N'Profesor_segundo_apellido';

     ---Descripción quinta columna edad del Profesor.---
EXEC sp_addextendedproperty 
    @name = N'MS_Description', 
    @value = N'Identificador de la Edad del Profesor tipo de dato int',
    @level0type = N'SCHEMA', 
    @level0name = N'dbo', 
    @level1type = N'TABLE', 
    @level1name = N'Tab_profesores', 
    @level2type = N'COLUMN', 
    @level2name = N'Edad_profesor';
---Descripción sexta columna Nacionalidad del Profesor
EXEC sp_addextendedproperty 
    @name = N'MS_Description', 
    @value = N'Identificador Nacionalidad del profesor tipo de dato varchar',
    @level0type = N'SCHEMA', 
    @level0name = N'dbo', 
    @level1type = N'TABLE', 
    @level1name = N'Tab_profesores', 
    @level2type = N'COLUMN', 
    @level2name = N'Nacionalidad_profesor';

    ---Descripción sextima Columna correo del profesor.---
EXEC sp_addextendedproperty 
    @name = N'MS_Description', 
    @value = N'Identificador correo Del profesor tipo de dato varchar',
    @level0type = N'SCHEMA', 
    @level0name = N'dbo', 
    @level1type = N'TABLE', 
    @level1name = N'Tab_profesores', 
    @level2type = N'COLUMN', 
    @level2name = N'correo_profesor';

    ---Descripción optava Columna direccion de profesoior tipo de dato varchar.---
EXEC sp_addextendedproperty 
    @name = N'MS_Description', 
    @value = N'Identificador la direccion del profesor Tipo dato Varchar',
    @level0type = N'SCHEMA', 
    @level0name = N'dbo', 
    @level1type = N'TABLE', 
    @level1name = N'Tab_profesores', 
    @level2type = N'COLUMN', 
    @level2name = N'Direccion_Profesor';


--##################################################################################--
--Fin de la descripcion de la tabla profesor----

-----Descripcion de la tabla carreras----------

Exec sp_addextendedproperty 
	@name = N'MS_Description',
	@value = N'Lista de carreras Universidad Santa Marisa',
	@Level0type = N'SCHEMA',
	@Level0name = N'dbo',
	@Level1type = N'TABLE',
	@Level1name = N'Tab_Carreras'

---Descripción primera columna de ID_carrera.---
EXEC sp_addextendedproperty 
    @name = N'MS_Description', 
    @value = N'Identificador ID_carrera. llave primaria tipo de dato int',
    @level0type = N'SCHEMA', 
    @level0name = N'dbo', 
    @level1type = N'TABLE', 
    @level1name = N'Tab_Carreras', 
    @level2type = N'COLUMN', 
    @level2name = N'ID_carrera';

---Descripción segunda columna de carrera.---
EXEC sp_addextendedproperty 
    @name = N'MS_Description', 
    @value = N'Identificador carrera universitaria tipo de dato varchar',
    @level0type = N'SCHEMA', 
    @level0name = N'dbo', 
    @level1type = N'TABLE', 
    @level1name = N'Tab_Carreras', 
    @level2type = N'COLUMN', 
    @level2name = N'Carrera';

---###############################################################################---
---Fin de la descripcion tabla carreras---

---Descripcion tabla materias---
Exec sp_addextendedproperty 
	@name = N'MS_Description',
	@value = N'Lista de materias Universidad Santa Marisa',
	@Level0type = N'SCHEMA',
	@Level0name = N'dbo',
	@Level1type = N'TABLE',
	@Level1name = N'Tab_materias'

---Descripcion primera columna ID_materia---
EXEC sp_addextendedproperty 
    @name = N'MS_Description', 
    @value = N'Identificador ID_materia universitaria  llave primaria tipo de dato int',
    @level0type = N'SCHEMA', 
    @level0name = N'dbo', 
    @level1type = N'TABLE', 
    @level1name = N'Tab_materias', 
    @level2type = N'COLUMN', 
    @level2name = N'ID_materia';

---Descripcion segunda columna materia---
EXEC sp_addextendedproperty 
    @name = N'MS_Description', 
    @value = N'Identificador nombre de la materia tipo de dato varchar',
    @level0type = N'SCHEMA', 
    @level0name = N'dbo', 
    @level1type = N'TABLE', 
    @level1name = N'Tab_materias', 
    @level2type = N'COLUMN', 
    @level2name = N'materia';
---Descripcion de la tercera colunna requisitos---

EXEC sp_addextendedproperty 
    @name = N'MS_Description', 
    @value = N'Identificador de Requisitos para los estudiante tipo de dato varchar',
    @level0type = N'SCHEMA', 
    @level0name = N'dbo', 
    @level1type = N'TABLE', 
    @level1name = N'Tab_materias', 
    @level2type = N'COLUMN', 
    @level2name = N'Requisitos';
---Descripción de la cuarta columna precio por materia---
EXEC sp_addextendedproperty 
    @name = N'MS_Description', 
    @value = N'Identificador del precio por materia para el estudiante tipo de dato varchar',
    @level0type = N'SCHEMA', 
    @level0name = N'dbo', 
    @level1type = N'TABLE', 
    @level1name = N'Tab_materias', 
    @level2type = N'COLUMN', 
    @level2name = N'Precio_materia';

---Descripción de la quinta columna precio de la matricula---
EXEC sp_addextendedproperty 
    @name = N'MS_Description', 
    @value = N'Identificador del precio por materia para el estudiante tipo de dato varchar',
    @level0type = N'SCHEMA', 
    @level0name = N'dbo', 
    @level1type = N'TABLE', 
    @level1name = N'Tab_materias', 
    @level2type = N'COLUMN', 
    @level2name = N'Precio_matricula';
---Descripción de la sexta columna horario materia---
EXEC sp_addextendedproperty 
    @name = N'MS_Description', 
    @value = N'Identificador del precio por materia para el estudiante tipo de dato varchar',
    @level0type = N'SCHEMA', 
    @level0name = N'dbo', 
    @level1type = N'TABLE', 
    @level1name = N'Tab_materias', 
    @level2type = N'COLUMN', 
    @level2name = N'Horario';

---##########################################################################################---
---Fin de la descripción de la tabla materias---

---Descripción tabla detalle matricula.---
Exec sp_addextendedproperty 
	@name = N'MS_Description',
	@value = N'Se Decribe el detalle de cada registro de materia por estudiante',
	@Level0type = N'SCHEMA',
	@Level0name = N'dbo',
	@Level1type = N'TABLE',
	@Level1name = N'Detalle_carrera_materias'

---Descripción de Id_detalle_matricula como llave primaria tipo de dato int---
EXEC sp_addextendedproperty 
    @name = N'MS_Description', 
    @value = N'Identificador de Id_detalle_matricula llave primaria ',
    @level0type = N'SCHEMA', 
    @level0name = N'dbo', 
    @level1type = N'TABLE', 
    @level1name = N'Detalle_carrera_materias', 
    @level2type = N'COLUMN', 
    @level2name = N'Id_detalle_matricula';

---Descripción de cedula del estudiante tipo de dato int---
EXEC sp_addextendedproperty 
    @name = N'MS_Description', 
    @value = N'Identifica por medio de la cedula al estudiante matricula tipo de dato int',
    @level0type = N'SCHEMA', 
    @level0name = N'dbo', 
    @level1type = N'TABLE', 
    @level1name = N'Detalle_carrera_materias', 
    @level2type = N'COLUMN', 
    @level2name = N'Cedula';

---Descripción del nombre del estudiante tipo de dato varchar---
EXEC sp_addextendedproperty 
    @name = N'MS_Description', 
    @value = N'Identifica al alumno matricula por su nombre tipo de dato varchar',
    @level0type = N'SCHEMA', 
    @level0name = N'dbo', 
    @level1type = N'TABLE', 
    @level1name = N'Detalle_carrera_materias', 
    @level2type = N'COLUMN', 
    @level2name = N'Nombre';

---Descripción de Id_carrera---
EXEC sp_addextendedproperty 
    @name = N'MS_Description', 
    @value = N'Identifica por ID_carrera tomada por el estudiante llave foranea tipo de dato int',
    @level0type = N'SCHEMA', 
    @level0name = N'dbo', 
    @level1type = N'TABLE', 
    @level1name = N'Detalle_carrera_materias', 
    @level2type = N'COLUMN', 
    @level2name = N'ID_carrera';

----Describe la carrera que se inscribe el estudiante---
EXEC sp_addextendedproperty 
    @name = N'MS_Description', 
    @value = N'Identifica la carrera tomada por el estudiante tipo de dato varchar',
    @level0type = N'SCHEMA', 
    @level0name = N'dbo', 
    @level1type = N'TABLE', 
    @level1name = N'Detalle_carrera_materias', 
    @level2type = N'COLUMN', 
    @level2name = N'Carrera';

----Describe la ID_materia escogida por el estudiante---
EXEC sp_addextendedproperty 
    @name = N'MS_Description', 
    @value = N'Identifica la materia tomada por el estudiante tipo de dato int llave foranea',
    @level0type = N'SCHEMA', 
    @level0name = N'dbo', 
    @level1type = N'TABLE', 
    @level1name = N'Detalle_carrera_materias', 
    @level2type = N'COLUMN', 
    @level2name = N'ID_materia';

----Describe la materia escogida por el estudiante---
EXEC sp_addextendedproperty 
    @name = N'MS_Description', 
    @value = N'Identifica la materia tomada por el estudiante tipo de dato varchar',
    @level0type = N'SCHEMA', 
    @level0name = N'dbo', 
    @level1type = N'TABLE', 
    @level1name = N'Detalle_carrera_materias', 
    @level2type = N'COLUMN', 
    @level2name = N'Materia';

---Descripción del precio de la materia tipo de dato float---
EXEC sp_addextendedproperty 
    @name = N'MS_Description', 
    @value = N'Precio individual de la materia tipo de dato float',
    @level0type = N'SCHEMA', 
    @level0name = N'dbo', 
    @level1type = N'TABLE', 
    @level1name = N'Detalle_carrera_materias', 
    @level2type = N'COLUMN', 
    @level2name = N'Precio_materia';

---Descripción del total a pagar por las materias tipo de dato float---
EXEC sp_addextendedproperty 
    @name = N'MS_Description', 
    @value = N'Total a pagar por las materias seleccionadas tipo de dato float',
    @level0type = N'SCHEMA', 
    @level0name = N'dbo', 
    @level1type = N'TABLE', 
    @level1name = N'Detalle_carrera_materias', 
    @level2type = N'COLUMN', 
    @level2name = N'Total_pagar_Materias';

---Descripción del precio de matrícula tipo de dato float---
EXEC sp_addextendedproperty 
    @name = N'MS_Description', 
    @value = N'Precio de matrícula tipo de dato float',
    @level0type = N'SCHEMA', 
    @level0name = N'dbo', 
    @level1type = N'TABLE', 
    @level1name = N'Detalle_carrera_materias', 
    @level2type = N'COLUMN', 
    @level2name = N'Precio_matricula';

---Descripción del total a pagar sin impuestos tipo de dato float---
EXEC sp_addextendedproperty 
    @name = N'MS_Description', 
    @value = N'Total a pagar sin incluir impuestos tipo de dato float',
    @level0type = N'SCHEMA', 
    @level0name = N'dbo', 
    @level1type = N'TABLE', 
    @level1name = N'Detalle_carrera_materias', 
    @level2type = N'COLUMN', 
    @level2name = N'Total_pagar_sin_Impuestos';

---Descripción del total de impuestos aplicados tipo de dato float---
EXEC sp_addextendedproperty 
    @name = N'MS_Description', 
    @value = N'Total de impuestos aplicados al pago tipo de dato float',
    @level0type = N'SCHEMA', 
    @level0name = N'dbo', 
    @level1type = N'TABLE', 
    @level1name = N'Detalle_carrera_materias', 
    @level2type = N'COLUMN', 
    @level2name = N'Total_Impuestos';

---Describe el profesor a cargo de la materia por medio de Cedula_profesor---
EXEC sp_addextendedproperty 
    @name = N'MS_Description', 
    @value = N'Identifica al profesor de cada materia por medio de Cedula_profesor llave foranea tipo int',
    @level0type = N'SCHEMA', 
    @level0name = N'dbo', 
    @level1type = N'TABLE', 
    @level1name = N'Detalle_carrera_materias', 
    @level2type = N'COLUMN', 
    @level2name = N'Cedula_profesor';

---Descripción del nombre del profesor a cargo de la materia---
EXEC sp_addextendedproperty 
    @name = N'MS_Description', 
    @value = N'Identifica al profesor de cada materia por medio de nombre tipo varchar',
    @level0type = N'SCHEMA', 
    @level0name = N'dbo', 
    @level1type = N'TABLE', 
    @level1name = N'Detalle_carrera_materias', 
    @level2type = N'COLUMN', 
    @level2name = N'Nombre_Profesor';

---Descripción del horario de cada materia cursada por el alumno---
EXEC sp_addextendedproperty 
    @name = N'MS_Description', 
    @value = N'Identifica el horario de cada materia por estudiante tipo varchar',
    @level0type = N'SCHEMA', 
    @level0name = N'dbo', 
    @level1type = N'TABLE', 
    @level1name = N'Detalle_carrera_materias', 
    @level2type = N'COLUMN', 
    @level2name = N'Horario';

---Descripción de la fecha de registro tipo de dato datetime---
EXEC sp_addextendedproperty 
    @name = N'MS_Description', 
    @value = N'Fecha en la que se realizó la matrícula o el registro del detalle tipo datetime',
    @level0type = N'SCHEMA', 
    @level0name = N'dbo', 
    @level1type = N'TABLE', 
    @level1name = N'Detalle_carrera_materias', 
    @level2type = N'COLUMN', 
    @level2name = N'Fecha';

---##########################################################################################--
---Fin de descripcion de detalle Matricula---

---Descripcion datos de las tablas Especiaidades tecnicas---

---Tabla profesores especialiddes tecnicas---
-- Descripción general de la tabla
EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Almacena los datos personales de los profesores de especialidades técnicas.',
    @level0type = N'SCHEMA', @level0name = N'dbo',
    @level1type = N'TABLE',  @level1name = N'Tab_profesores_Especialidades_Tecnicas';

-- Cedula_profesor_Especialidades_Tecnicas
EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Identificador único del profesor técnico (llave primaria). Tipo de dato INT.',
    @level0type = N'SCHEMA', @level0name = N'dbo',
    @level1type = N'TABLE',  @level1name = N'Tab_profesores_Especialidades_Tecnicas',
    @level2type = N'COLUMN', @level2name = N'Cedula_profesor_Especialidades_Tecnicas';

-- Nombre_Profesor_Especialidades_Tecnicas
EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Nombre del profesor de especialidad técnica. Tipo de dato VARCHAR(50).',
    @level0type = N'SCHEMA', @level0name = N'dbo',
    @level1type = N'TABLE',  @level1name = N'Tab_profesores_Especialidades_Tecnicas',
    @level2type = N'COLUMN', @level2name = N'Nombre_Profesor_Especialidades_Tecnicas';

-- profesor_primer_apellido_Especialidades_Tecnicas
EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Primer apellido del profesor técnico. Tipo de dato VARCHAR(60).',
    @level0type = N'SCHEMA', @level0name = N'dbo',
    @level1type = N'TABLE',  @level1name = N'Tab_profesores_Especialidades_Tecnicas',
    @level2type = N'COLUMN', @level2name = N'profesor_primer_apellido_Especialidades_Tecnicas';

-- Profesor_segundo_apellido_Especialidades_Tecnicas
EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Segundo apellido del profesor técnico. Tipo de dato VARCHAR(60).',
    @level0type = N'SCHEMA', @level0name = N'dbo',
    @level1type = N'TABLE',  @level1name = N'Tab_profesores_Especialidades_Tecnicas',
    @level2type = N'COLUMN', @level2name = N'Profesor_segundo_apellido_Especialidades_Tecnicas';

-- Edad_profesor_Especialidades_Tecnicas
EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Edad del profesor técnico. Tipo de dato INT.',
    @level0type = N'SCHEMA', @level0name = N'dbo',
    @level1type = N'TABLE',  @level1name = N'Tab_profesores_Especialidades_Tecnicas',
    @level2type = N'COLUMN', @level2name = N'Edad_profesor_Especialidades_Tecnicas';

-- Nacionalidad_profesor_Especialidades_Tecnicas
EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Nacionalidad del profesor técnico. Tipo de dato VARCHAR(80).',
    @level0type = N'SCHEMA', @level0name = N'dbo',
    @level1type = N'TABLE',  @level1name = N'Tab_profesores_Especialidades_Tecnicas',
    @level2type = N'COLUMN', @level2name = N'Nacionalidad_profesor_Especialidades_Tecnicas';

-- correo_profesor_Especialidades_Tecnicas
EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Dirección de correo electrónico del profesor técnico. Tipo de dato VARCHAR(80).',
    @level0type = N'SCHEMA', @level0name = N'dbo',
    @level1type = N'TABLE',  @level1name = N'Tab_profesores_Especialidades_Tecnicas',
    @level2type = N'COLUMN', @level2name = N'correo_profesor_Especialidades_Tecnicas';

-- Direccion_Profesor_Especialidades_Tecnicas
EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Dirección física del profesor técnico. Tipo de dato VARCHAR(200).',
    @level0type = N'SCHEMA', @level0name = N'dbo',
    @level1type = N'TABLE',  @level1name = N'Tab_profesores_Especialidades_Tecnicas',
    @level2type = N'COLUMN', @level2name = N'Direccion_Profesor_Especialidades_Tecnicas';


---Tabla Carreras tecnicas---
-- Descripción general de la tabla
EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Almacena las especialidades técnicas disponibles.',
    @level0type = N'SCHEMA', @level0name = N'dbo',
    @level1type = N'TABLE',  @level1name = N'Carreras_Tecnicas';

-- ID_Carrera_Tecnica
EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Identificador único de la carrera técnica. Tipo de dato INT.',
    @level0type = N'SCHEMA', @level0name = N'dbo',
    @level1type = N'TABLE',  @level1name = N'Carreras_Tecnicas',
    @level2type = N'COLUMN', @level2name = N'ID_Carrera_Tecnica';

-- Especialidad_Tecnica
EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Nombre de la especialidad técnica. Tipo de dato VARCHAR(90).',
    @level0type = N'SCHEMA', @level0name = N'dbo',
    @level1type = N'TABLE',  @level1name = N'Carreras_Tecnicas',
    @level2type = N'COLUMN', @level2name = N'Especialidad_Tecnica';

    --###############################################################
    --#Tabla Auditoria_Matricula                                    #
    --###############################################################

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Almacena los datos  de Auditoria Matricula Universidad.',
    @level0type = N'SCHEMA', @level0name = N'dbo',
    @level1type = N'TABLE',  @level1name = N'Tab_Auditoria_matricula';
--Descripcion  IdAuditoria_Detalle_carrera_matricula
EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Numero de Idetificador Detalle Auditoria Matricula tipo de dato varchar',
    @level0type = N'SCHEMA', @level0name = N'dbo',
    @level1type = N'TABLE',  @level1name = N'Tab_Auditoria_matricula',
    @level2type = N'COLUMN', @level2name = N'IdAuditoria_Detalle_carrera_matricula';
---Id_detalle_matricula_Afectado
EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Numero de Idetificador Detalle Auditoria Matricula tipo dato int',
    @level0type = N'SCHEMA', @level0name = N'dbo',
    @level1type = N'TABLE',  @level1name = N'Tab_Auditoria_matricula',
    @level2type = N'COLUMN', @level2name = N'Id_detalle_matricula_Afectado';
 ---Operacion
 EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Identifica tipo de funcion se guarda tipo varchar',
    @level0type = N'SCHEMA', @level0name = N'dbo',
    @level1type = N'TABLE',  @level1name = N'Tab_Auditoria_matricula',
    @level2type = N'COLUMN', @level2name = N'Operacion';

---cedula_Afectada---
EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Dato guardado cedula tipo de dato Int',
    @level0type = N'SCHEMA', @level0name = N'dbo',
    @level1type = N'TABLE',  @level1name = N'Tab_Auditoria_matricula',
    @level2type = N'COLUMN', @level2name = N'cedula_Afectada';
--Nombre_Afectada
EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Dato guardado nombre tipo de dato varchar',
    @level0type = N'SCHEMA', @level0name = N'dbo',
    @level1type = N'TABLE',  @level1name = N'Tab_Auditoria_matricula',
    @level2type = N'COLUMN', @level2name = N'Nombre_Afectada';
--- ID_carrera_Afectada
EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Dato guardado  ID_carrera_Afectada tipo de dato Int',
    @level0type = N'SCHEMA', @level0name = N'dbo',
    @level1type = N'TABLE',  @level1name = N'Tab_Auditoria_matricula',
    @level2type = N'COLUMN', @level2name = N'ID_carrera_Afectada';
--Carrera_Afectada
EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'nombre de la carrera tipo de dato varchar',
    @level0type = N'SCHEMA', @level0name = N'dbo',
    @level1type = N'TABLE',  @level1name = N'Tab_Auditoria_matricula',
    @level2type = N'COLUMN', @level2name = N'Carrera_Afectada';
--- ID_materia_Afectada
EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Dato de Id materia tipo de dato Int',
    @level0type = N'SCHEMA', @level0name = N'dbo',
    @level1type = N'TABLE',  @level1name = N'Tab_Auditoria_matricula',
    @level2type = N'COLUMN', @level2name = N'ID_materia_Afectada';
---  Materia_Afectada
EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Clasificación de materias por Nombre tipo varchar',
    @level0type = N'SCHEMA', @level0name = N'dbo',
    @level1type = N'TABLE',  @level1name = N'Tab_Auditoria_matricula',
    @level2type = N'COLUMN', @level2name = N'Materia_Afectada'
--- Precio_materia_Afectada
EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Clasificación de materias por Nombre tipo varchar',
    @level0type = N'SCHEMA', @level0name = N'dbo',
    @level1type = N'TABLE',  @level1name = N'Tab_Auditoria_matricula',
    @level2type = N'COLUMN', @level2name = N'Precio_materia_Afectada'
---total_pagar_Materias_Afectada.
EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Total a pagar Materias Matriculadas',
    @level0type = N'SCHEMA', @level0name = N'dbo',
    @level1type = N'TABLE',  @level1name = N'Tab_Auditoria_matricula',
    @level2type = N'COLUMN', @level2name = N'total_pagar_Materias_Afectada'
---Precio_matricula_Afectada
EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Total a pagar Materias Matriculadas',
    @level0type = N'SCHEMA', @level0name = N'dbo',
    @level1type = N'TABLE',  @level1name = N'Tab_Auditoria_matricula',
    @level2type = N'COLUMN', @level2name = N'Precio_matricula_Afectada'
---Total_pagar_sin_Impuestos_Afectada
EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Tptal a pagar sin impuesto tipo de dato float',
    @level0type = N'SCHEMA', @level0name = N'dbo',
    @level1type = N'TABLE',  @level1name = N'Tab_Auditoria_matricula',
    @level2type = N'COLUMN', @level2name = N'Total_pagar_sin_Impuestos_Afectada'
--- total_Impuestos_Afectada
 EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Total imputos a pagar tipo de datos float',
    @level0type = N'SCHEMA', @level0name = N'dbo',
    @level1type = N'TABLE',  @level1name = N'Tab_Auditoria_matricula',
    @level2type = N'COLUMN', @level2name = N'total_Impuestos_Afectada'

---Cedula_profesor_Afectada
EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Cedula del profesor tipo de dato varchar',
    @level0type = N'SCHEMA', @level0name = N'dbo',
    @level1type = N'TABLE',  @level1name = N'Tab_Auditoria_matricula',
    @level2type = N'COLUMN', @level2name = N'Cedula_profesor_Afectada'
--- Nombre_Profesor_Afectada
EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Nombre  del profesor tipo de dato varchar',
    @level0type = N'SCHEMA', @level0name = N'dbo',
    @level1type = N'TABLE',  @level1name = N'Tab_Auditoria_matricula',
    @level2type = N'COLUMN', @level2name = N'Nombre_Profesor_Afectada'
--- horario_Afectada
EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Horario de cusos tipo de dato varchar',
    @level0type = N'SCHEMA', @level0name = N'dbo',
    @level1type = N'TABLE',  @level1name = N'Tab_Auditoria_matricula',
    @level2type = N'COLUMN', @level2name = N'horario_Afectada'
---fecha_Afectada
EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Fecha de modificación tipo de dato datetime',
    @level0type = N'SCHEMA', @level0name = N'dbo',
    @level1type = N'TABLE',  @level1name = N'Tab_Auditoria_matricula',
    @level2type = N'COLUMN', @level2name = N' fecha_Afectada'
---UsuarioCambio
EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Este dato nos da el responsable de movimiento en la base de datos tipo dato DEFAULT SUSER_SNAME()',
    @level0type = N'SCHEMA', @level0name = N'dbo',
    @level1type = N'TABLE',  @level1name = N'Tab_Auditoria_matricula',
    @level2type = N'COLUMN', @level2name = N'UsuarioCambio'

--- FechaCambio
EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Fecha de de movimiento de la base de datos por el usuario tipo de dato DATETIME DEFAULT GETDATE',
    @level0type = N'SCHEMA', @level0name = N'dbo',
    @level1type = N'TABLE',  @level1name = N'Tab_Auditoria_matricula',
    @level2type = N'COLUMN', @level2name = N'FechaCambio'
---tabla materias especialidades tecnicas---
-- Descripción general de la tabla
EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Almacena las materias disponibles en las especialidades técnicas.',
    @level0type = N'SCHEMA', @level0name = N'dbo',
    @level1type = N'TABLE',  @level1name = N'Materias_Especialidades_Tecnicas';

-- Id_Materia_especialidad_Tecnica
EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Identificador único de la materia en la especialidad técnica. Tipo de dato INT.',
    @level0type = N'SCHEMA', @level0name = N'dbo',
    @level1type = N'TABLE',  @level1name = N'Materias_Especialidades_Tecnicas',
    @level2type = N'COLUMN', @level2name = N'Id_Materia_especialidad_Tecnica';

-- Materia_especialidad
EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Nombre de la materia de la especialidad técnica. Tipo de dato VARCHAR(90).',
    @level0type = N'SCHEMA', @level0name = N'dbo',
    @level1type = N'TABLE',  @level1name = N'Materias_Especialidades_Tecnicas',
    @level2type = N'COLUMN', @level2name = N'Materia_especialidad';

-- Requisitos
EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Materias previas requeridas para cursar la materia. Tipo de dato VARCHAR(90).',
    @level0type = N'SCHEMA', @level0name = N'dbo',
    @level1type = N'TABLE',  @level1name = N'Materias_Especialidades_Tecnicas',
    @level2type = N'COLUMN', @level2name = N'Requisitos';

-- Monto_por_Materia
EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Costo individual de la materia. Tipo de dato FLOAT.',
    @level0type = N'SCHEMA', @level0name = N'dbo',
    @level1type = N'TABLE',  @level1name = N'Materias_Especialidades_Tecnicas',
    @level2type = N'COLUMN', @level2name = N'Monto_por_Materia';

-- Matricula_Especialidad
EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Costo de matrícula de la especialidad técnica. Tipo de dato FLOAT.',
    @level0type = N'SCHEMA', @level0name = N'dbo',
    @level1type = N'TABLE',  @level1name = N'Materias_Especialidades_Tecnicas',
    @level2type = N'COLUMN', @level2name = N'Matricula_Especialidad';

-- Horario
EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Horario asignado para la materia técnica. Tipo de dato DATETIME.',
    @level0type = N'SCHEMA', @level0name = N'dbo',
    @level1type = N'TABLE',  @level1name = N'Materias_Especialidades_Tecnicas',
    @level2type = N'COLUMN', @level2name = N'Horario';

---Tabla detalle_maticula especialidades Tecnicas---
-- Descripción general de la tabla
EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Se describe el detalle de cada matrícula técnica de estudiante con materias, profesores y montos.',
    @level0type = N'SCHEMA', @level0name = N'dbo',
    @level1type = N'TABLE',  @level1name = N'Detalle_matricula_Carreras_Tecnicas';

-- Id_detalle_matricula_Tecnica
EXEC sp_addextendedproperty 
    @name = N'MS_Description', 
    @value = N'Identificador de la matrícula técnica (llave primaria) tipo de dato INT.',
    @level0type = N'SCHEMA', @level0name = N'dbo', 
    @level1type = N'TABLE',  @level1name = N'Detalle_matricula_Carreras_Tecnicas', 
    @level2type = N'COLUMN', @level2name = N'Id_detalle_matricula_Tecnica';

-- Cedula_Estudiente_Especialidad_tecnica
EXEC sp_addextendedproperty 
    @name = N'MS_Description', 
    @value = N'Identifica al estudiante técnico mediante su cédula (llave foránea) tipo de dato INT.',
    @level0type = N'SCHEMA', @level0name = N'dbo', 
    @level1type = N'TABLE',  @level1name = N'Detalle_matricula_Carreras_Tecnicas', 
    @level2type = N'COLUMN', @level2name = N'Cedula_Estudiente_Especialidad_tecnica';

-- Nombre_Estudiante_Tecnico
EXEC sp_addextendedproperty 
    @name = N'MS_Description', 
    @value = N'Nombre del estudiante técnico matriculado tipo de dato VARCHAR(80).',
    @level0type = N'SCHEMA', @level0name = N'dbo', 
    @level1type = N'TABLE',  @level1name = N'Detalle_matricula_Carreras_Tecnicas', 
    @level2type = N'COLUMN', @level2name = N'Nombre_Estudiante_Tecnico';

-- ID_Carrera_Tecnica
EXEC sp_addextendedproperty 
    @name = N'MS_Description', 
    @value = N'Identifica la especialidad técnica del estudiante (llave foránea) tipo de dato INT.',
    @level0type = N'SCHEMA', @level0name = N'dbo', 
    @level1type = N'TABLE',  @level1name = N'Detalle_matricula_Carreras_Tecnicas', 
    @level2type = N'COLUMN', @level2name = N'ID_Carrera_Tecnica';

-- Especialidad_Tecnica
EXEC sp_addextendedproperty 
    @name = N'MS_Description', 
    @value = N'Nombre de la especialidad técnica matriculada tipo de dato VARCHAR(120).',
    @level0type = N'SCHEMA', @level0name = N'dbo', 
    @level1type = N'TABLE',  @level1name = N'Detalle_matricula_Carreras_Tecnicas', 
    @level2type = N'COLUMN', @level2name = N'Especialidad_Tecnica';

-- Id_Materia_especialidad_Tecnica
EXEC sp_addextendedproperty 
    @name = N'MS_Description', 
    @value = N'Identificador de la materia técnica (llave foránea) tipo de dato INT.',
    @level0type = N'SCHEMA', @level0name = N'dbo', 
    @level1type = N'TABLE',  @level1name = N'Detalle_matricula_Carreras_Tecnicas', 
    @level2type = N'COLUMN', @level2name = N'Id_Materia_especialidad_Tecnica';

-- Materia_Especialidad_Tecnica
EXEC sp_addextendedproperty 
    @name = N'MS_Description', 
    @value = N'Nombre de la materia técnica matriculada tipo de dato VARCHAR(90).',
    @level0type = N'SCHEMA', @level0name = N'dbo', 
    @level1type = N'TABLE',  @level1name = N'Detalle_matricula_Carreras_Tecnicas', 
    @level2type = N'COLUMN', @level2name = N'Materia_Especialidad_Tecnica';

-- Precio_Materia_Tecnica
EXEC sp_addextendedproperty 
    @name = N'MS_Description', 
    @value = N'Precio individual de la materia técnica tipo de dato FLOAT(25).',
    @level0type = N'SCHEMA', @level0name = N'dbo', 
    @level1type = N'TABLE',  @level1name = N'Detalle_matricula_Carreras_Tecnicas', 
    @level2type = N'COLUMN', @level2name = N'Precio_Materia_Tecnica';

-- Total_Pagar_Materias_Tecnicas
EXEC sp_addextendedproperty 
    @name = N'MS_Description', 
    @value = N'Total a pagar por las materias técnicas tipo de dato FLOAT.',
    @level0type = N'SCHEMA', @level0name = N'dbo', 
    @level1type = N'TABLE',  @level1name = N'Detalle_matricula_Carreras_Tecnicas', 
    @level2type = N'COLUMN', @level2name = N'Total_Pagar_Materias_Tecnicas';

-- Precio_Matricula_Tecnica
EXEC sp_addextendedproperty 
    @name = N'MS_Description', 
    @value = N'Precio de la matrícula técnica tipo de dato FLOAT.',
    @level0type = N'SCHEMA', @level0name = N'dbo', 
    @level1type = N'TABLE',  @level1name = N'Detalle_matricula_Carreras_Tecnicas', 
    @level2type = N'COLUMN', @level2name = N'Precio_Matricula_Tecnica';

-- Total_Pagar_sin_Impuestos_Tecnica
EXEC sp_addextendedproperty 
    @name = N'MS_Description', 
    @value = N'Total a pagar sin impuestos (materias + matrícula) tipo de dato FLOAT.',
    @level0type = N'SCHEMA', @level0name = N'dbo', 
    @level1type = N'TABLE',  @level1name = N'Detalle_matricula_Carreras_Tecnicas', 
    @level2type = N'COLUMN', @level2name = N'Total_Pagar_sin_Impuestos_Tecnica';

-- Total_Impuestos_Tecnica
EXEC sp_addextendedproperty 
    @name = N'MS_Description', 
    @value = N'Monto de impuestos aplicados a la matrícula técnica tipo de dato FLOAT.',
    @level0type = N'SCHEMA', @level0name = N'dbo', 
    @level1type = N'TABLE',  @level1name = N'Detalle_matricula_Carreras_Tecnicas', 
    @level2type = N'COLUMN', @level2name = N'Total_Impuestos_Tecnica';

-- Cedula_profesor_Especialidades_Tecnicas
EXEC sp_addextendedproperty 
    @name = N'MS_Description', 
    @value = N'Cédula del profesor encargado de la materia técnica (llave foránea) tipo de dato INT.',
    @level0type = N'SCHEMA', @level0name = N'dbo', 
    @level1type = N'TABLE',  @level1name = N'Detalle_matricula_Carreras_Tecnicas', 
    @level2type = N'COLUMN', @level2name = N'Cedula_profesor_Especialidades_Tecnicas';

-- Nombre_Profesor_Especialidad_Tecnica
EXEC sp_addextendedproperty 
    @name = N'MS_Description', 
    @value = N'Nombre del profesor a cargo de la materia técnica tipo de dato VARCHAR(90).',
    @level0type = N'SCHEMA', @level0name = N'dbo', 
    @level1type = N'TABLE',  @level1name = N'Detalle_matricula_Carreras_Tecnicas', 
    @level2type = N'COLUMN', @level2name = N'Nombre_Profesor_Especialidad_Tecnica';

-- Horario_Materia_Tecnica
EXEC sp_addextendedproperty 
    @name = N'MS_Description', 
    @value = N'Horario asignado a la materia técnica tipo de dato VARCHAR(90).',
    @level0type = N'SCHEMA', @level0name = N'dbo', 
    @level1type = N'TABLE',  @level1name = N'Detalle_matricula_Carreras_Tecnicas', 
    @level2type = N'COLUMN', @level2name = N'Horario_Materia_Tecnica';

-- Fecha_Matricula_Tecnica
EXEC sp_addextendedproperty 
    @name = N'MS_Description', 
    @value = N'Fecha de matrícula técnica del estudiante tipo de dato DATETIME.',
    @level0type = N'SCHEMA', @level0name = N'dbo', 
    @level1type = N'TABLE',  @level1name = N'Detalle_matricula_Carreras_Tecnicas', 
    @level2type = N'COLUMN', @level2name = N'Fecha_Matricula_Tecnica';






---#########################################################################################---
---Mostrar cada tabla por contenidos de sus descripciones----

-----Descripcione  tabla estudiante carrera tecnicas-----

-- Descripción general de la tabla
EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Almacena los datos personales de los estudiantes inscritos en especialidades técnicas.',
    @level0type = N'SCHEMA', @level0name = N'dbo',
    @level1type = N'TABLE',  @level1name = N'Tab_estudiantes_tecnicos';

-- Cedula_Estudiente_Especialidad_tecnica
EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Identificador único del estudiante técnico (llave primaria). Tipo de dato INT.',
    @level0type = N'SCHEMA', @level0name = N'dbo',
    @level1type = N'TABLE',  @level1name = N'Tab_estudiantes_tecnicos',
    @level2type = N'COLUMN', @level2name = N'Cedula_Estudiente_Especialidad_tecnica';

-- Nombre
EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Nombre del estudiante técnico. Tipo de dato VARCHAR(25).',
    @level0type = N'SCHEMA', @level0name = N'dbo',
    @level1type = N'TABLE',  @level1name = N'Tab_estudiantes_tecnicos',
    @level2type = N'COLUMN', @level2name = N'Nombre';

-- Primer_apellido_Estudiente_Especialidad_tecnica
EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Primer apellido del estudiante técnico. Tipo de dato VARCHAR(30).',
    @level0type = N'SCHEMA', @level0name = N'dbo',
    @level1type = N'TABLE',  @level1name = N'Tab_estudiantes_tecnicos',
    @level2type = N'COLUMN', @level2name = N'Primer_apellido_Estudiente_Especialidad_tecnica';

-- Segundo_apellido_Estudiente_Especialidad_tecnica
EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Segundo apellido del estudiante técnico. Tipo de dato VARCHAR(30).',
    @level0type = N'SCHEMA', @level0name = N'dbo',
    @level1type = N'TABLE',  @level1name = N'Tab_estudiantes_tecnicos',
    @level2type = N'COLUMN', @level2name = N'Segundo_apellido_Estudiente_Especialidad_tecnica';

-- Edad_Estudiente_Especialidad_tecnica
EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Edad del estudiante técnico. Tipo de dato INT.',
    @level0type = N'SCHEMA', @level0name = N'dbo',
    @level1type = N'TABLE',  @level1name = N'Tab_estudiantes_tecnicos',
    @level2type = N'COLUMN', @level2name = N'Edad_Estudiente_Especialidad_tecnica';

-- Nacionalidad_Estudiente_Especialidad_tecnica
EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Nacionalidad del estudiante técnico. Tipo de dato VARCHAR(80).',
    @level0type = N'SCHEMA', @level0name = N'dbo',
    @level1type = N'TABLE',  @level1name = N'Tab_estudiantes_tecnicos',
    @level2type = N'COLUMN', @level2name = N'Nacionalidad_Estudiente_Especialidad_tecnica';

-- Correo_Estudiente_Especialidad_tecnica
EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Dirección de correo electrónico del estudiante técnico. Tipo de dato VARCHAR(250).',
    @level0type = N'SCHEMA', @level0name = N'dbo',
    @level1type = N'TABLE',  @level1name = N'Tab_estudiantes_tecnicos',
    @level2type = N'COLUMN', @level2name = N'Correo_Estudiente_Especialidad_tecnica';

-- Dirrecion_Estudiente_Especialidad_tecnica
EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Dirección física de residencia del estudiante técnico. Tipo de dato VARCHAR(205).',
    @level0type = N'SCHEMA', @level0name = N'dbo',
    @level1type = N'TABLE',  @level1name = N'Tab_estudiantes_tecnicos',
    @level2type = N'COLUMN', @level2name = N'Dirrecion_Estudiente_Especialidad_tecnica';



--############################################################################################
--# Descripción de tabla auditoria en Ingreso de Estudiantes Carrera Tecnicas                #
--#                                                                                          #
--############################################################################################
---Descripcion de la tabla. 
Exec sp_addextendedproperty 
	@name = N'MS_Description',
	@value = N'Lista de Estudiantes Auditoria de movimientos Sql',
	@Level0type = N'SCHEMA',
	@Level0name = N'dbo',
	@Level1type = N'TABLE',
	@Level1name = N'Auditoria_Tab_Estudiantes_tecnicos'
--Auditoria_Indentificador
    EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Auditoria_Indentificador tipo de dato int.',
    @level0type = N'SCHEMA', @level0name = N'dbo',
    @level1type = N'TABLE',  @level1name = N'Auditoria_Tab_Estudiantes_tecnicos',
    @level2type = N'COLUMN', @level2name = N'Auditoria_Indentificador';
--Cedula_Estudiente_Especialidad_tecnica
EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Cedula_Estudiente_Especialidad_tecnica tipo de dato int.',
    @level0type = N'SCHEMA', @level0name = N'dbo',
    @level1type = N'TABLE',  @level1name = N'Auditoria_Tab_Estudiantes_tecnicos',
    @level2type = N'COLUMN', @level2name = N'Cedula_Estudiente_Especialidad_tecnica';
--Operacion
EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Operacion tipo de dato varchar',
    @level0type = N'SCHEMA', @level0name = N'dbo',
    @level1type = N'TABLE',  @level1name = N'Auditoria_Tab_Estudiantes_tecnicos',
    @level2type = N'COLUMN', @level2name = N'Operacion'
--Descripcion_movimiento
EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Descripcion_movimiento dato varchar',
    @level0type = N'SCHEMA', @level0name = N'dbo',
    @level1type = N'TABLE',  @level1name = N'Auditoria_Tab_Estudiantes_tecnicos',
    @level2type = N'COLUMN', @level2name = N'Descripcion_movimiento'
--Usaurio_Responsable
EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Usaurio_Responsable tipo de dato varchar',
    @level0type = N'SCHEMA', @level0name = N'dbo',
    @level1type = N'TABLE',  @level1name = N'Auditoria_Tab_Estudiantes_tecnicos',
    @level2type = N'COLUMN', @level2name = N'Usaurio_Responsable'
--Fecha_Evento.
EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Fecha_Evento tipo de dato varchar',
    @level0type = N'SCHEMA', @level0name = N'dbo',
    @level1type = N'TABLE',  @level1name = N'Auditoria_Tab_Estudiantes_tecnicos',
    @level2type = N'COLUMN', @level2name = N'Fecha_Evento'


---##############################################################################
----Mostrar descripcion Tab_profesores---

SELECT
    c.name AS NombreColumna,
    ep.value AS Comentario
FROM sys.columns AS c
INNER JOIN sys.tables AS t ON c.object_id = t.object_id
LEFT JOIN sys.extended_properties AS ep ON ep.major_id = t.object_id 
                                       AND ep.minor_id = c.column_id 
                                       AND ep.name = 'MS_Description'
WHERE 
    t.name = 'Tab_profesores' 
    AND t.schema_id = SCHEMA_ID('dbo');
---##############################################################################
-----Mostrar descepcion de Tab_carreras---

SELECT
    c.name AS NombreColumna,
    ep.value AS Comentario
FROM sys.columns AS c
INNER JOIN sys.tables AS t ON c.object_id = t.object_id
LEFT JOIN sys.extended_properties AS ep ON ep.major_id = t.object_id 
                                       AND ep.minor_id = c.column_id 
                                       AND ep.name = 'MS_Description'
WHERE 
    t.name = 'Tab_Carreras' 
    AND t.schema_id = SCHEMA_ID('dbo');
---##############################################################################
---Mostrar descripcion tab_materias 

SELECT
    c.name AS NombreColumna,
    ep.value AS Comentario
FROM sys.columns AS c
INNER JOIN sys.tables AS t ON c.object_id = t.object_id
LEFT JOIN sys.extended_properties AS ep ON ep.major_id = t.object_id 
                                       AND ep.minor_id = c.column_id 
                                       AND ep.name = 'MS_Description'
WHERE 
    t.name = 'Tab_materias' 
    AND t.schema_id = SCHEMA_ID('dbo');
---##############################################################################
----Mostrar descripcion tabla detalle_matricula

SELECT
    c.name AS NombreColumna,
    ep.value AS Comentario
FROM sys.columns AS c
INNER JOIN sys.tables AS t ON c.object_id = t.object_id
LEFT JOIN sys.extended_properties AS ep ON ep.major_id = t.object_id 
                                       AND ep.minor_id = c.column_id 
                                       AND ep.name = 'MS_Description'
WHERE 
    t.name = 'Detalle_carrera_materias' 
    AND t.schema_id = SCHEMA_ID('dbo');
--##################################################################################
--Mostrar Descripcion tabla Auditoria detalle matricula


SELECT
    c.name AS NombreColumna,
    ep.value AS Comentario
FROM sys.columns AS c
INNER JOIN sys.tables AS t ON c.object_id = t.object_id
LEFT JOIN sys.extended_properties AS ep ON ep.major_id = t.object_id 
                                       AND ep.minor_id = c.column_id 
                                       AND ep.name = 'MS_Description'
WHERE 
    t.name = 'Tab_Auditoria_matricula' 
    AND t.schema_id = SCHEMA_ID('dbo');


---#####################################################################################
---# Mostras descripción de tablas Especialidades Tecnicas                              #
---#                                                                                   #
---#####################################################################################

---Mostrar descripcion tabla Estudiantes_especialidades Tecnicas---
SELECT
    c.name AS NombreColumna,
    ep.value AS Comentario
FROM sys.columns AS c
INNER JOIN sys.tables AS t ON c.object_id = t.object_id
LEFT JOIN sys.extended_properties AS ep ON ep.major_id = t.object_id 
                                       AND ep.minor_id = c.column_id 
                                       AND ep.name = 'MS_Description'
WHERE 
    t.name = 'Tab_estudiantes_tecnicos' 
    AND t.schema_id = SCHEMA_ID('dbo');

---##############################################################################
---Mostrar descripcion tabla Profesores_especialidades Tecnicas---
SELECT
    c.name AS NombreColumna,
    ep.value AS Comentario
FROM sys.columns AS c
INNER JOIN sys.tables AS t ON c.object_id = t.object_id
LEFT JOIN sys.extended_properties AS ep ON ep.major_id = t.object_id 
                                       AND ep.minor_id = c.column_id 
                                       AND ep.name = 'MS_Description'
WHERE 
    t.name = 'Tab_profesores_Especialidades_Tecnicas' 
    AND t.schema_id = SCHEMA_ID('dbo');
---##############################################################################
---Mostrar descripcion tabla Carreras_especialidades Tecnicas---
SELECT
    c.name AS NombreColumna,
    ep.value AS Comentario
FROM sys.columns AS c
INNER JOIN sys.tables AS t ON c.object_id = t.object_id
LEFT JOIN sys.extended_properties AS ep ON ep.major_id = t.object_id 
                                       AND ep.minor_id = c.column_id 
                                       AND ep.name = 'MS_Description'
WHERE 
    t.name = 'Carreras_Tecnicas' 
    AND t.schema_id = SCHEMA_ID('dbo');
---##############################################################################
    ---Mostrar descripcion tabla materias_especialidades Tecnicas---
SELECT
    c.name AS NombreColumna,
    ep.value AS Comentario
FROM sys.columns AS c
INNER JOIN sys.tables AS t ON c.object_id = t.object_id
LEFT JOIN sys.extended_properties AS ep ON ep.major_id = t.object_id 
                                       AND ep.minor_id = c.column_id 
                                       AND ep.name = 'MS_Description'
WHERE 
    t.name = 'Materias_Especialidades_Tecnicas' 
    AND t.schema_id = SCHEMA_ID('dbo');
---##############################################################################
---Mostrar descripcion tabla detalle_Matricula_especialidades Tecnicas---
SELECT
    c.name AS NombreColumna,
    ep.value AS Comentario
FROM sys.columns AS c
INNER JOIN sys.tables AS t ON c.object_id = t.object_id
LEFT JOIN sys.extended_properties AS ep ON ep.major_id = t.object_id 
                                       AND ep.minor_id = c.column_id 
                                       AND ep.name = 'MS_Description'
WHERE 
    t.name = 'Detalle_matricula_Carreras_Tecnicas' 
    AND t.schema_id = SCHEMA_ID('dbo');
--################################################################################
--Descripcion de la tabla Auditoria_Tab_Estudiantes_tecnicos
SELECT
    c.name AS NombreColumna,
    ep.value AS Comentario
FROM sys.columns AS c
INNER JOIN sys.tables AS t ON c.object_id = t.object_id
LEFT JOIN sys.extended_properties AS ep ON ep.major_id = t.object_id 
                                       AND ep.minor_id = c.column_id 
                                       AND ep.name = 'MS_Description'
WHERE 
    t.name = 'Auditoria_Tab_Estudiantes_tecnicos' 
    AND t.schema_id = SCHEMA_ID('dbo');





---######################################################################################

---Fin de mostrar descripción de Especialidad de carrera tecnicas#######################

-- INSERT CARRERAS

INSERT INTO Tab_Carreras (ID_carrera, Carrera) VALUES
(1, 'Ingeniería en Sistemas'),
(2, 'Administración de Empresas'),
(3, 'Contaduría Pública'),
(4, 'Ingeniería Civil'),
(5, 'Derecho'),
(6, 'Medicina'),
(7, 'Enfermería'),
(8, 'Educación Primaria'),
(9, 'Psicología'),
(10, 'Arquitectura'),
(11, 'Turismo'),
(12, 'Diseño Gráfico');

select*from Tab_Carreras
-- INSERT PROFESORES

INSERT INTO Tab_profesores(Cedula_profesor, Nombre_Profesor, Profesor_primer_apellido, Profesor_segundo_apellido, Edad_profesor, Nacionalidad_profesor, correo_profesor, Direccion_Profesor) VALUES
(101, 'Carlos', 'Gómez', 'Ramírez', 45, 'Costarricense', 'carlos.gomez@uni.ac.cr', 'San José'),
(102, 'María', 'Fernández', 'Soto', 38, 'Mexicana', 'maria.fernandez@uni.ac.cr', 'Cartago'),
(103, 'Andrés', 'Vargas', 'López', 50, 'Colombiano', 'andres.vargas@uni.ac.cr', 'Heredia'),
(104, 'Laura', 'Jiménez', 'Mora', 41, 'Chilena', 'laura.jimenez@uni.ac.cr', 'Alajuela'),
(105, 'José', 'Rodríguez', 'Pérez', 55, 'Argentino', 'jose.rodriguez@uni.ac.cr', 'San José'),
(106, 'Ana', 'Sánchez', 'Rojas', 33, 'Peruana', 'ana.sanchez@uni.ac.cr', 'Cartago'),
(107, 'David', 'Hernández', 'Solano', 47, 'Guatemalteco', 'david.hernandez@uni.ac.cr', 'Heredia'),
(108, 'Claudia', 'Castro', 'García', 39, 'Ecuatoriana', 'claudia.castro@uni.ac.cr', 'Alajuela'),
(109, 'Pablo', 'Morales', 'Aguilar', 42, 'Uruguayo', 'pablo.morales@uni.ac.cr', 'San José'),
(110, 'Rosa', 'Martínez', 'Flores', 37, 'Venezolana', 'rosa.martinez@uni.ac.cr', 'Cartago'),
(111, 'Luis', 'Ramírez', 'Torres', 49, 'Paraguayo', 'luis.ramirez@uni.ac.cr', 'Heredia'),
(112, 'Patricia', 'Gutiérrez', 'Méndez', 36, 'Panameña', 'patricia.gutierrez@uni.ac.cr', 'San José'),
(113, 'Sergio', 'Chaves', 'Monge', 44, 'Boliviano', 'sergio.chaves@uni.ac.cr', 'Alajuela'),
(114, 'Isabel', 'Rojas', 'Campos', 40, 'Dominicana', 'isabel.rojas@uni.ac.cr', 'Cartago'),
(115, 'Ricardo', 'Calvo', 'Quesada', 52, 'Cubano', 'ricardo.calvo@uni.ac.cr', 'Heredia');



-- INSERT 15 MATERIAS (relacionadas a carreras)

INSERT INTO Tab_materias(ID_materia, materia, Requisitos, Precio_materia, Precio_matricula, horario) VALUES
(201, 'Programación I', 'Ninguno', 50000, 20000, '2025-03-03 08:00'),
(202, 'Base de Datos', 'Programación I', 55000, 20000, '2025-03-04 10:00'),
(203, 'Contabilidad Básica', 'Ninguno', 45000, 18000, '2025-03-05 09:00'),
(204, 'Gestión Empresarial', 'Contabilidad Básica', 52000, 20000, '2025-03-06 11:00'),
(205, 'Cálculo Diferencial', 'Ninguno', 48000, 18000, '2025-03-03 13:00'),
(206, 'Estática', 'Cálculo Diferencial', 53000, 20000, '2025-03-04 15:00'),
(207, 'Derecho Constitucional', 'Ninguno', 60000, 22000, '2025-03-05 08:30'),
(208, 'Derecho Penal', 'Derecho Constitucional', 65000, 22000, '2025-03-06 10:30'),
(209, 'Anatomía I', 'Ninguno', 70000, 25000, '2025-03-07 09:30'),
(210, 'Fisiología', 'Anatomía I', 72000, 25000, '2025-03-08 11:30'),
(211, 'Psicología General', 'Ninguno', 50000, 20000, '2025-03-03 14:00'),
(212, 'Arquitectura Básica', 'Ninguno', 55000, 20000, '2025-03-04 16:00'),
(213, 'Diseño Digital', 'Ninguno', 58000, 21000, '2025-03-05 13:00'),
(214, 'Turismo Sostenible', 'Ninguno', 46000, 19000, '2025-03-06 15:00'),
(215, 'Didáctica General', 'Ninguno', 49000, 18000, '2025-03-07 08:00');



---INSERT ESTUDIANTES

INSERT INTO Tab_estudiantes (Cedula, Nombre, Primer_apellido, Segundo_apellido, Edad, Nacionalidad, Correo, Dirrecion) VALUES
(1001, 'Juan', 'Gómez', 'Ramírez', 20, 'Costarricense', 'juan.gomez@estudiantes.uni.ac.cr', 'San José'),
(1002, 'María', 'Fernández', 'Soto', 22, 'Mexicana', 'maria.fernandez@estudiantes.uni.ac.cr', 'Cartago'),
(1003, 'Andrés', 'Vargas', 'López', 19, 'Colombiana', 'andres.vargas@estudiantes.uni.ac.cr', 'Heredia'),
(1004, 'Laura', 'Jiménez', 'Mora', 21, 'Argentina', 'laura.jimenez@estudiantes.uni.ac.cr', 'Alajuela'),
(1005, 'José', 'Rodríguez', 'Pérez', 23, 'Chilena', 'jose.rodriguez@estudiantes.uni.ac.cr', 'San José'),
(1006, 'Ana', 'Sánchez', 'Rojas', 20, 'Peruana', 'ana.sanchez@estudiantes.uni.ac.cr', 'Cartago'),
(1007, 'David', 'Hernández', 'Solano', 22, 'Guatemalteca', 'david.hernandez@estudiantes.uni.ac.cr', 'Heredia'),
(1008, 'Claudia', 'Castro', 'García', 19, 'Salvadoreña', 'claudia.castro@estudiantes.uni.ac.cr', 'Alajuela'),
(1009, 'Pablo', 'Morales', 'Aguilar', 21, 'Panameña', 'pablo.morales@estudiantes.uni.ac.cr', 'San José'),
(1010, 'Rosa', 'Martínez', 'Flores', 22, 'Ecuatoriana', 'rosa.martinez@estudiantes.uni.ac.cr', 'Cartago'),
(1011, 'Luis', 'Ramírez', 'Torres', 24, 'Venezolana', 'luis.ramirez@estudiantes.uni.ac.cr', 'Heredia'),
(1012, 'Patricia', 'Gutiérrez', 'Méndez', 20, 'Hondureña', 'patricia.gutierrez@estudiantes.uni.ac.cr', 'San José'),
(1013, 'Sergio', 'Chaves', 'Monge', 21, 'Nicaragüense', 'sergio.chaves@estudiantes.uni.ac.cr', 'Alajuela'),
(1014, 'Isabel', 'Rojas', 'Campos', 22, 'Cubana', 'isabel.rojas@estudiantes.uni.ac.cr', 'Cartago'),
(1015, 'Ricardo', 'Calvo', 'Quesada', 23, 'Dominicana', 'ricardo.calvo@estudiantes.uni.ac.cr', 'Heredia'),
(1016, 'Carolina', 'Vega', 'Solís', 19, 'Boliviana', 'carolina.vega@estudiantes.uni.ac.cr', 'San José'),
(1017, 'Esteban', 'Mora', 'Jiménez', 20, 'Uruguaya', 'esteban.mora@estudiantes.uni.ac.cr', 'Cartago'),
(1018, 'Gabriela', 'Loaiza', 'Alpízar', 21, 'Paraguaya', 'gabriela.loaiza@estudiantes.uni.ac.cr', 'Heredia'),
(1019, 'Felipe', 'Araya', 'Corrales', 20, 'Brasileña', 'felipe.araya@estudiantes.uni.ac.cr', 'San José'),
(1020, 'Natalia', 'Zamora', 'Castillo', 22, 'Peruana', 'natalia.zamora@estudiantes.uni.ac.cr', 'Cartago'),
(1021, 'Daniel', 'Marín', 'Aguilar', 19, 'Argentina', 'daniel.marin@estudiantes.uni.ac.cr', 'Heredia'),
(1022, 'Melissa', 'Solano', 'Gamboa', 21, 'Costarricense', 'melissa.solano@estudiantes.uni.ac.cr', 'Alajuela'),
(1023, 'Oscar', 'Alfaro', 'Vargas', 20, 'Mexicana', 'oscar.alfaro@estudiantes.uni.ac.cr', 'San José'),
(1024, 'Lucía', 'Campos', 'Pérez', 22, 'Colombiana', 'lucia.campos@estudiantes.uni.ac.cr', 'Cartago'),
(1025, 'Diego', 'Rojas', 'López', 23, 'Chilena', 'diego.rojas@estudiantes.uni.ac.cr', 'Heredia'),
(1026, 'Andrea', 'Jiménez', 'Soto', 19, 'Panameña', 'andrea.jimenez@estudiantes.uni.ac.cr', 'San José'),
(1027, 'Mateo', 'Rodríguez', 'Cordero', 20, 'Ecuatoriana', 'mateo.rodriguez@estudiantes.uni.ac.cr', 'Cartago'),
(1028, 'Valeria', 'Hernández', 'Salas', 21, 'Venezolana', 'valeria.hernandez@estudiantes.uni.ac.cr', 'Heredia'),
(1029, 'Tomás', 'Vargas', 'Solano', 22, 'Guatemalteca', 'tomas.vargas@estudiantes.uni.ac.cr', 'Alajuela'),
(1030, 'Camila', 'Fernández', 'Morales', 19, 'Salvadoreña', 'camila.fernandez@estudiantes.uni.ac.cr', 'San José'),
(1031, 'José', 'García', 'Rojas', 20, 'Costarricense', 'jose.garcia@estudiantes.uni.ac.cr', 'Cartago'),
(1032, 'Mariana', 'Alfaro', 'Monge', 21, 'Peruana', 'mariana.alfaro@estudiantes.uni.ac.cr', 'Heredia'),
(1033, 'Fernando', 'Solís', 'Ramírez', 23, 'Brasileña', 'fernando.solis@estudiantes.uni.ac.cr', 'San José'),
(1034, 'Alejandra', 'Morales', 'Méndez', 19, 'Nicaragüense', 'alejandra.morales@estudiantes.uni.ac.cr', 'Cartago'),
(1035, 'Cristian', 'Campos', 'Jiménez', 22, 'Dominicana', 'cristian.campos@estudiantes.uni.ac.cr', 'Heredia'),
(1036, 'Daniela', 'Rodríguez', 'Solano', 20, 'Hondureña', 'daniela.rodriguez@estudiantes.uni.ac.cr', 'San José'),
(1037, 'Mauricio', 'Vega', 'Quesada', 21, 'Argentina', 'mauricio.vega@estudiantes.uni.ac.cr', 'Cartago'),
(1038, 'Paola', 'Zúñiga', 'Alpízar', 22, 'Paraguaya', 'paola.zuniga@estudiantes.uni.ac.cr', 'Heredia'),
(1039, 'Sebastián', 'Gómez', 'Mora', 19, 'Boliviana', 'sebastian.gomez@estudiantes.uni.ac.cr', 'San José'),
(1040, 'María José', 'Castillo', 'Jiménez', 20, 'Ecuatoriana', 'mariajose.castillo@estudiantes.uni.ac.cr', 'Cartago'),
(1041, 'Iván', 'Chaves', 'Gómez', 22, 'Mexicana', 'ivan.chaves@estudiantes.uni.ac.cr', 'Heredia'),
(1042, 'Andrea', 'Ramírez', 'Solis', 21, 'Uruguaya', 'andrea.ramirez@estudiantes.uni.ac.cr', 'Alajuela'),
(1043, 'Hernán', 'Corrales', 'Alpízar', 23, 'Venezolana', 'hernan.corrales@estudiantes.uni.ac.cr', 'San José'),
(1044, 'Victoria', 'Araya', 'Zamora', 20, 'Cubana', 'victoria.araya@estudiantes.uni.ac.cr', 'Cartago'),
(1045, 'Julián', 'Cordero', 'Soto', 21, 'Panameña', 'julian.cordero@estudiantes.uni.ac.cr', 'Heredia'),
(1046, 'Luciana', 'Fernández', 'Jiménez', 19, 'Costarricense', 'luciana.fernandez@estudiantes.uni.ac.cr', 'Alajuela'),
(1047, 'Martín', 'Méndez', 'Campos', 22, 'Paraguaya', 'martin.mendez@estudiantes.uni.ac.cr', 'San José'),
(1048, 'Sofía', 'Solano', 'Monge', 20, 'Salvadoreña', 'sofia.solano@estudiantes.uni.ac.cr', 'Cartago'),
(1049, 'Álvaro', 'Jiménez', 'Rojas', 21, 'Colombiana', 'alvaro.jimenez@estudiantes.uni.ac.cr', 'Heredia'),
(1050, 'Nicole', 'Pérez', 'Vega', 22, 'Chilena', 'nicole.perez@estudiantes.uni.ac.cr', 'San José');
---Crear una funcion de buscar detalle matricula y poner motos en la cada materia sumar la matricula dar el total.
---inserta Detalle_matricula datos---
-- ###############################################
-- INSERTS EN LA TABLA: Detalle_carrera_materias##
-- ###############################################

INSERT INTO Detalle_carrera_materias (
    Id_detalle_matricula, Cedula, Nombre, ID_carrera, Carrera, 
    ID_materia, Materia, Precio_materia, Total_pagar_Materias, 
    Precio_matricula, Total_pagar_sin_Impuestos, Total_Impuestos,
    Cedula_profesor, Nombre_Profesor, Horario, Fecha
)
VALUES

-- CARRERA 1: Ingeniería en Sistemas

(1, 1001, 'Juan Gómez Ramírez', 1, 'Ingeniería en Sistemas', 201, 'Programación I', 50000, 50000, 20000, (50000+20000), (50000+20000)*0.13, 101, 'Carlos Gómez', '2025-03-03 08:00', GETDATE()),
(2, 1001, 'Juan Gómez Ramírez', 1, 'Ingeniería en Sistemas', 202, 'Base de Datos', 55000, 55000, 20000, (55000+20000), (55000+20000)*0.13, 101, 'Carlos Gómez', '2025-03-04 10:00', GETDATE()),
(3, 1002, 'María Fernández Soto', 1, 'Ingeniería en Sistemas', 205, 'Cálculo Diferencial', 48000, 48000, 18000, (48000+18000), (48000+18000)*0.13, 102, 'María Fernández', '2025-03-03 13:00', GETDATE()),
(4, 1016, 'Carolina Vega Solís', 1, 'Ingeniería en Sistemas', 201, 'Programación I', 50000, 50000, 20000, (50000+20000), (50000+20000)*0.13, 101, 'Carlos Gómez', '2025-03-03 08:00', GETDATE()),
(5, 1023, 'Oscar Alfaro Vargas', 1, 'Ingeniería en Sistemas', 202, 'Base de Datos', 55000, 55000, 20000, (55000+20000), (55000+20000)*0.13, 101, 'Carlos Gómez', '2025-03-04 10:00', GETDATE()),


-- CARRERA 2: Administración de Empresas

(6, 1003, 'Andrés Vargas López', 2, 'Administración de Empresas', 203, 'Contabilidad Básica', 45000, 45000, 18000, (45000+18000), (45000+18000)*0.13, 103, 'Andrés Vargas', '2025-03-05 09:00', GETDATE()),
(7, 1003, 'Andrés Vargas López', 2, 'Administración de Empresas', 204, 'Gestión Empresarial', 52000, 52000, 20000, (52000+20000), (52000+20000)*0.13, 103, 'Andrés Vargas', '2025-03-06 11:00', GETDATE()),
(8, 1004, 'Laura Jiménez Mora', 2, 'Administración de Empresas', 203, 'Contabilidad Básica', 45000, 45000, 18000, (45000+18000), (45000+18000)*0.13, 104, 'Laura Jiménez', '2025-03-05 09:00', GETDATE()),
(9, 1005, 'José Rodríguez Pérez', 2, 'Administración de Empresas', 204, 'Gestión Empresarial', 52000, 52000, 20000, (52000+20000), (52000+20000)*0.13, 105, 'José Rodríguez', '2025-03-06 11:00', GETDATE()),


-- CARRERA 3: Contaduría Pública

(10, 1006, 'Ana Sánchez Rojas', 3, 'Contaduría Pública', 203, 'Contabilidad Básica', 45000, 45000, 18000, (45000+18000), (45000+18000)*0.13, 106, 'Ana Sánchez', '2025-03-05 09:00', GETDATE()),
(11, 1007, 'David Hernández Solano', 3, 'Contaduría Pública', 204, 'Gestión Empresarial', 52000, 52000, 20000, (52000+20000), (52000+20000)*0.13, 107, 'David Hernández', '2025-03-06 11:00', GETDATE()),
(12, 1008, 'Claudia Castro García', 3, 'Contaduría Pública', 203, 'Contabilidad Básica', 45000, 45000, 18000, (45000+18000), (45000+18000)*0.13, 108, 'Claudia Castro', '2025-03-05 09:00', GETDATE()),


-- CARRERA 4: Ingeniería Civil

(13, 1009, 'Pablo Morales Aguilar', 4, 'Ingeniería Civil', 205, 'Cálculo Diferencial', 48000, 48000, 18000, (48000+18000), (48000+18000)*0.13, 109, 'Pablo Morales', '2025-03-03 13:00', GETDATE()),
(14, 1010, 'Rosa Martínez Flores', 4, 'Ingeniería Civil', 206, 'Estática', 53000, 53000, 20000, (53000+20000), (53000+20000)*0.13, 110, 'Rosa Martínez', '2025-03-04 15:00', GETDATE()),


-- CARRERA 5: Derecho

(15, 1011, 'Luis Ramírez Torres', 5, 'Derecho', 207, 'Derecho Constitucional', 60000, 60000, 22000, (60000+22000), (60000+22000)*0.13, 111, 'Luis Ramírez', '2025-03-05 08:30', GETDATE()),
(16, 1012, 'Patricia Gutiérrez Méndez', 5, 'Derecho', 208, 'Derecho Penal', 65000, 65000, 22000, (65000+22000), (65000+22000)*0.13, 112, 'Patricia Gutiérrez', '2025-03-06 10:30', GETDATE()),


-- CARRERA 6: Medicina

(17, 1013, 'Sergio Chaves Monge', 6, 'Medicina', 209, 'Anatomía I', 70000, 70000, 25000, (70000+25000), (70000+25000)*0.13, 113, 'Sergio Chaves', '2025-03-07 09:30', GETDATE()),
(18, 1014, 'Isabel Rojas Campos', 6, 'Medicina', 210, 'Fisiología', 72000, 72000, 25000, (72000+25000), (72000+25000)*0.13, 114, 'Isabel Rojas', '2025-03-08 11:30', GETDATE()),


-- CARRERA 7: Enfermería

(19, 1015, 'Ricardo Calvo Quesada', 7, 'Enfermería', 209, 'Anatomía I', 70000, 70000, 25000, (70000+25000), (70000+25000)*0.13, 115, 'Ricardo Calvo', '2025-03-07 09:30', GETDATE()),
(20, 1016, 'Carolina Vega Solís', 7, 'Enfermería', 210, 'Fisiología', 72000, 72000, 25000, (72000+25000), (72000+25000)*0.13, 106, 'Ana Sánchez', '2025-03-08 11:30', GETDATE()),


-- CARRERA 8: Educación Primaria

(21, 1017, 'Esteban Mora Jiménez', 8, 'Educación Primaria', 215, 'Didáctica General', 49000, 49000, 18000, (49000+18000), (49000+18000)*0.13, 107, 'David Hernández', '2025-03-07 08:00', GETDATE()),
(22, 1018, 'Gabriela Loaiza Alpízar', 8, 'Educación Primaria', 215, 'Didáctica General', 49000, 49000, 18000, (49000+18000), (49000+18000)*0.13, 108, 'Claudia Castro', '2025-03-07 08:00', GETDATE()),


-- CARRERA 9: Psicología

(23, 1019, 'Felipe Araya Corrales', 9, 'Psicología', 211, 'Psicología General', 50000, 50000, 20000, (50000+20000), (50000+20000)*0.13, 109, 'Pablo Morales', '2025-03-03 14:00', GETDATE()),
(24, 1020, 'Natalia Zamora Castillo', 9, 'Psicología', 211, 'Psicología General', 50000, 50000, 20000, (50000+20000), (50000+20000)*0.13, 110, 'Rosa Martínez', '2025-03-03 14:00', GETDATE()),


-- CARRERA 10: Arquitectura

(25, 1021, 'Daniel Marín Aguilar', 10, 'Arquitectura', 212, 'Arquitectura Básica', 55000, 55000, 20000, (55000+20000), (55000+20000)*0.13, 111, 'Luis Ramírez', '2025-03-04 16:00', GETDATE()),
(26, 1022, 'Melissa Solano Gamboa', 10, 'Arquitectura', 212, 'Arquitectura Básica', 55000, 55000, 20000, (55000+20000), (55000+20000)*0.13, 112, 'Patricia Gutiérrez', '2025-03-04 16:00', GETDATE()),


-- CARRERA 11: Turismo

(27, 1023, 'Oscar Alfaro Vargas', 11, 'Turismo', 214, 'Turismo Sostenible', 46000, 46000, 19000, (46000+19000), (46000+19000)*0.13, 113, 'Sergio Chaves', '2025-03-06 15:00', GETDATE()),
(28, 1024, 'Lucía Campos Pérez', 11, 'Turismo', 214, 'Turismo Sostenible', 46000, 46000, 19000, (46000+19000), (46000+19000)*0.13, 114, 'Isabel Rojas', '2025-03-06 15:00', GETDATE()),


-- CARRERA 12: Diseño Gráfico

(29, 1025, 'Diego Rojas López', 12, 'Diseño Gráfico', 213, 'Diseño Digital', 58000, 58000, 21000, (58000+21000), (58000+21000)*0.13, 115, 'Ricardo Calvo', '2025-03-05 13:00', GETDATE()),
(30, 1026, 'Andrea Jiménez Soto', 12, 'Diseño Gráfico', 213, 'Diseño Digital', 58000, 58000, 21000, (58000+21000), (58000+21000)*0.13, 115, 'Ricardo Calvo', '2025-03-05 13:00', GETDATE());

---##############################################################---

---Parte de inserta datos a modalidad carreras tecnicas---


-- 2Insertar Carreras Técnicas.

INSERT INTO Carreras_Tecnicas (ID_Carrera_Tecnica, Especialidad_Tecnica)
VALUES
(1,'Ingeniería de Software'),
(2,'Redes y Telecomunicaciones'),
(3,'Electrónica Industrial'),
(4,'Mecatrónica'),
(5,'Diseño Gráfico Digital'),
(6,'Gestión de Proyectos Tecnológicos'),
(7,'Desarrollo Web y Móvil'),
(8,'Seguridad Informática'),
(9,'Automatización Industrial'),
(10,'Inteligencia Artificial Aplicada');


-- Insertar Profesores 
INSERT INTO Tab_profesores_Especialidades_Tecnicas
(Cedula_profesor_Especialidades_Tecnicas, Nombre_Profesor_Especialidades_Tecnicas, profesor_primer_apellido_Especialidades_Tecnicas,
Profesor_segundo_apellido_Especialidades_Tecnicas, Edad_profesor_Especialidades_Tecnicas, Nacionalidad_profesor_Especialidades_Tecnicas,
correo_profesor_Especialidades_Tecnicas, Direccion_Profesor_Especialidades_Tecnicas)
VALUES
(101,'Carlos','Gonzalez','Lopez',45,'Costarricense','carlos.gonzalez@tec.ac.cr','San José'),
(102,'Ana','Martinez','Diaz',38,'Costarricense','ana.martinez@tec.ac.cr','Alajuela'),
(103,'Luis','Fernandez','Perez',50,'Costarricense','luis.fernandez@tec.ac.cr','Heredia'),
(104,'Maria','Rodriguez','Soto',42,'Costarricense','maria.rodriguez@tec.ac.cr','Cartago'),
(105,'Jorge','Hernandez','Vargas',39,'Costarricense','jorge.hernandez@tec.ac.cr','San José'),
(106,'Sofia','Lopez','Mora',35,'Costarricense','sofia.lopez@tec.ac.cr','Guanacaste'),
(107,'Ricardo','Jimenez','Quesada',44,'Costarricense','ricardo.jimenez@tec.ac.cr','Puntarenas'),
(108,'Elena','Sanchez','Chaves',41,'Costarricense','elena.sanchez@tec.ac.cr','San José'),
(109,'Andres','Vargas','Castro',47,'Costarricense','andres.vargas@tec.ac.cr','Heredia'),
(110,'Claudia','Morales','Acosta',36,'Costarricense','claudia.morales@tec.ac.cr','Cartago'),
(111,'Felipe','Cruz','Rojas',40,'Costarricense','felipe.cruz@tec.ac.cr','San José'),
(112,'Paola','Gomez','Sanchez',33,'Costarricense','paola.gomez@tec.ac.cr','Alajuela'),
(113,'Diego','Lopez','Chaves',37,'Costarricense','diego.lopez@tec.ac.cr','Puntarenas'),
(114,'Laura','Jimenez','Vargas',39,'Costarricense','laura.jimenez@tec.ac.cr','San José'),
(115,'Victor','Rodriguez','Mora',48,'Costarricense','victor.rodriguez@tec.ac.cr','Heredia');


-- Insertar Estudiantes

INSERT INTO Tab_estudiantes_tecnicos
(Cedula_Estudiente_Especialidad_tecnica, Nombre, Primer_apellido_Estudiente_Especialidad_tecnica,
Segundo_apellido_Estudiente_Especialidad_tecnica, Edad_Estudiente_Especialidad_tecnica, Nacionalidad_Estudiente_Especialidad_tecnica,
Correo_Estudiente_Especialidad_tecnica, Dirrecion_Estudiente_Especialidad_tecnica)
VALUES
(1001,'Juan','Perez','Lopez',20,'Costarricense','juan.perez@correo.com','San José'),
(1002,'Lucia','Martinez','Diaz',21,'Costarricense','lucia.martinez@correo.com','Alajuela'),
(1003,'Carlos','Gomez','Soto',22,'Costarricense','carlos.gomez@correo.com','Heredia'),
(1004,'Maria','Fernandez','Chaves',23,'Costarricense','maria.fernandez@correo.com','Cartago'),
(1005,'Jorge','Lopez','Mora',19,'Costarricense','jorge.lopez@correo.com','San José'),
(1006,'Sofia','Jimenez','Vargas',20,'Costarricense','sofia.jimenez@correo.com','Guanacaste'),
(1007,'Ricardo','Rodriguez','Acosta',21,'Costarricense','ricardo.rodriguez@correo.com','Puntarenas'),
(1008,'Elena','Sanchez','Castro',22,'Costarricense','elena.sanchez@correo.com','San José'),
(1009,'Andres','Vargas','Rojas',23,'Costarricense','andres.vargas@correo.com','Heredia'),
(1010,'Claudia','Morales','Soto',20,'Costarricense','claudia.morales@correo.com','Cartago'),
(1011,'Felipe','Cruz','Rojas',21,'Costarricense','felipe.cruz@correo.com','San José'),
(1012,'Paola','Gomez','Sanchez',19,'Costarricense','paola.gomez@correo.com','Alajuela'),
(1013,'Diego','Lopez','Chaves',22,'Costarricense','diego.lopez@correo.com','Puntarenas'),
(1014,'Laura','Jimenez','Vargas',20,'Costarricense','laura.jimenez@correo.com','San José'),
(1015,'Victor','Rodriguez','Mora',21,'Costarricense','victor.rodriguez@correo.com','Heredia'),
(1016,'Ana','Gomez','Lopez',22,'Costarricense','ana.gomez@correo.com','San José'),
(1017,'Pedro','Santos','Diaz',23,'Costarricense','pedro.santos@correo.com','Alajuela'),
(1018,'Carla','Rojas','Mora',20,'Costarricense','carla.rojas@correo.com','Heredia'),
(1019,'Daniel','Vargas','Castro',21,'Costarricense','daniel.vargas@correo.com','Cartago'),
(1020,'Sofia','Acosta','Soto',22,'Costarricense','sofia.acosta@correo.com','San José'),
(1021,'Luis','Jimenez','Diaz',23,'Costarricense','luis.jimenez@correo.com','Heredia'),
(1022,'Elena','Cruz','Mora',20,'Costarricense','elena.cruz@correo.com','San José'),
(1023,'Andres','Lopez','Soto',21,'Costarricense','andres.lopez@correo.com','Cartago'),
(1024,'Claudia','Rodriguez','Vargas',22,'Costarricense','claudia.rodriguez@correo.com','San José'),
(1025,'Jorge','Gomez','Diaz',23,'Costarricense','jorge.gomez@correo.com','Heredia');


--  Insertar Materias 

INSERT INTO Materias_Especialidades_Tecnicas
(Id_Materia_especialidad_Tecnica, Materia_especialidad, Requisitos, Monto_por_Materia, Matricula_Especialidad, Horario)
VALUES
(1,'Matemáticas I','Ninguno',50000,15000,'2025-02-01 08:00:00'),
(2,'Física I','Matemáticas I',60000,15000,'2025-02-01 10:00:00'),
(3,'Programación I','Ninguno',70000,15000,'2025-02-01 12:00:00'),
(4,'Redes I','Ninguno',65000,15000,'2025-02-02 08:00:00'),
(5,'Electrónica Básica','Ninguno',55000,15000,'2025-02-02 10:00:00'),
(6,'Matemáticas II','Matemáticas I',52000,15000,'2025-02-03 08:00:00'),
(7,'Física II','Física I',62000,15000,'2025-02-03 10:00:00'),
(8,'Programación II','Programación I',72000,15000,'2025-02-03 12:00:00'),
(9,'Redes II','Redes I',67000,15000,'2025-02-04 08:00:00'),
(10,'Electrónica II','Electrónica Básica',57000,15000,'2025-02-04 10:00:00');
-- NOTA: Continuar hasta 60 materias usando la misma lógica.


-- Detalle_matricula_Carreras_Tecnicas
INSERT INTO Detalle_matricula_Carreras_Tecnicas
(Id_detalle_matricula_Tecnica,
 Cedula_Estudiente_Especialidad_tecnica,
 Nombre_Estudiante_Tecnico,
 ID_Carrera_Tecnica,
 Especialidad_Tecnica,
 Id_Materia_especialidad_Tecnica,
 Materia_Especialidad_Tecnica,
 Precio_Materia_Tecnica,
 Total_Pagar_Materias_Tecnicas,
 Precio_Matricula_Tecnica,
 Total_Pagar_sin_Impuestos_Tecnica,
 Total_Impuestos_Tecnica,
 Cedula_profesor_Especialidades_Tecnicas,
 Nombre_Profesor_Especialidad_Tecnica,
 Horario_Materia_Tecnica,
 Fecha_Matricula_Tecnica)
VALUES
-- Estudiante 1001 - 3 materias
(1,1001,'Juan Perez Lopez',1,'Ingeniería de Software',3,'Programación I',70000,210000,15000,225000,29250,101,'Carlos Gonzalez Lopez','2025-02-01 12:00:00','2025-01-20 09:00:00'),
(2,1001,'Juan Perez Lopez',1,'Ingeniería de Software',8,'Programación II',72000,210000,15000,225000,29250,101,'Carlos Gonzalez Lopez','2025-02-03 12:00:00','2025-01-20 09:00:00'),
(3,1001,'Juan Perez Lopez',1,'Ingeniería de Software',1,'Matemáticas I',50000,210000,15000,225000,29250,104,'Maria Rodriguez Soto','2025-02-01 08:00:00','2025-01-20 09:00:00'),

-- Estudiante 1002 - 2 materias
(4,1002,'Lucia Martinez Diaz',2,'Redes y Telecomunicaciones',4,'Redes I',65000,130000,15000,145000,18850,102,'Ana Martinez Diaz','2025-02-02 08:00:00','2025-01-21 10:00:00'),
(5,1002,'Lucia Martinez Diaz',2,'Redes y Telecomunicaciones',9,'Redes II',67000,130000,15000,145000,18850,106,'Sofia Lopez Mora','2025-02-04 08:00:00','2025-01-21 10:00:00'),

-- Estudiante 1003 - 3 materias
(6,1003,'Carlos Gomez Soto',3,'Electrónica Industrial',5,'Electrónica Básica',55000,177000,15000,192000,24960,103,'Luis Fernandez Perez','2025-02-02 10:00:00','2025-01-21 11:00:00'),
(7,1003,'Carlos Gomez Soto',3,'Electrónica Industrial',10,'Electrónica II',57000,177000,15000,192000,24960,103,'Luis Fernandez Perez','2025-02-04 10:00:00','2025-01-21 11:00:00'),
(8,1003,'Carlos Gomez Soto',3,'Electrónica Industrial',6,'Matemáticas II',52000,177000,15000,192000,24960,104,'Maria Rodriguez Soto','2025-02-03 08:00:00','2025-01-21 11:00:00'),

-- Estudiante 1004 - 4 materias
(9,1004,'Maria Fernandez Chaves',4,'Mecatrónica',1,'Matemáticas I',50000,234000,15000,249000,32370,104,'Maria Rodriguez Soto','2025-02-01 08:00:00','2025-01-22 09:00:00'),
(10,1004,'Maria Fernandez Chaves',4,'Mecatrónica',2,'Física I',60000,234000,15000,249000,32370,101,'Carlos Gonzalez Lopez','2025-02-01 10:00:00','2025-01-22 09:00:00'),
(11,1004,'Maria Fernandez Chaves',4,'Mecatrónica',6,'Matemáticas II',52000,234000,15000,249000,32370,104,'Maria Rodriguez Soto','2025-02-03 08:00:00','2025-01-22 09:00:00'),
(12,1004,'Maria Fernandez Chaves',4,'Mecatrónica',7,'Física II',62000,234000,15000,249000,32370,103,'Luis Fernandez Perez','2025-02-03 10:00:00','2025-01-22 09:00:00'),

-- Estudiante 1005 - 2 materias
(13,1005,'Jorge Lopez Mora',7,'Desarrollo Web y Móvil',3,'Programación I',70000,142000,15000,157000,20410,105,'Jorge Hernandez Vargas','2025-02-01 12:00:00','2025-01-23 09:00:00'),
(14,1005,'Jorge Lopez Mora',7,'Desarrollo Web y Móvil',8,'Programación II',72000,142000,15000,157000,20410,105,'Jorge Hernandez Vargas','2025-02-03 12:00:00','2025-01-23 09:00:00'),

-- Estudiante 1006 - 3 materias
(15,1006,'Sofia Jimenez Vargas',8,'Seguridad Informática',4,'Redes I',65000,195000,15000,210000,27300,106,'Sofia Lopez Mora','2025-02-02 08:00:00','2025-01-23 10:00:00'),
(16,1006,'Sofia Jimenez Vargas',8,'Seguridad Informática',9,'Redes II',67000,195000,15000,210000,27300,106,'Sofia Lopez Mora','2025-02-04 08:00:00','2025-01-23 10:00:00'),
(17,1006,'Sofia Jimenez Vargas',8,'Seguridad Informática',8,'Programación II',63000,195000,15000,210000,27300,107,'Ricardo Jimenez Quesada','2025-02-03 12:00:00','2025-01-23 10:00:00'),

-- Estudiante 1007 - 4 materias
(18,1007,'Ricardo Rodriguez Acosta',9,'Automatización Industrial',5,'Electrónica Básica',55000,238000,15000,253000,32890,108,'Elena Sanchez Chaves','2025-02-02 10:00:00','2025-01-24 09:00:00'),
(19,1007,'Ricardo Rodriguez Acosta',9,'Automatización Industrial',10,'Electrónica II',57000,238000,15000,253000,32890,103,'Luis Fernandez Perez','2025-02-04 10:00:00','2025-01-24 09:00:00'),
(20,1007,'Ricardo Rodriguez Acosta',9,'Automatización Industrial',1,'Matemáticas I',50000,238000,15000,253000,32890,104,'Maria Rodriguez Soto','2025-02-01 08:00:00','2025-01-24 09:00:00'),
(21,1007,'Ricardo Rodriguez Acosta',9,'Automatización Industrial',6,'Matemáticas II',52000,238000,15000,253000,32890,104,'Maria Rodriguez Soto','2025-02-03 08:00:00','2025-01-24 09:00:00'),

-- Estudiante 1008 - 3 materias
(22,1008,'Elena Sanchez Castro',10,'Inteligencia Artificial Aplicada',3,'Programación I',70000,214000,15000,229000,29770,109,'Andres Vargas Castro','2025-02-01 12:00:00','2025-01-25 09:00:00'),
(23,1008,'Elena Sanchez Castro',10,'Inteligencia Artificial Aplicada',8,'Programación II',72000,214000,15000,229000,29770,109,'Andres Vargas Castro','2025-02-03 12:00:00','2025-01-25 09:00:00'),
(24,1008,'Elena Sanchez Castro',10,'Inteligencia Artificial Aplicada',2,'Física I',62000,214000,15000,229000,29770,110,'Claudia Morales Acosta','2025-02-01 10:00:00','2025-01-25 09:00:00');



-- Precios en colones, impuestos 13%


----ver tablas Modalidad Carrea Universitaria----
Select*from Tab_estudiantes

Select*from Tab_Carreras

Select*from Tab_materias

Select*from Tab_profesores

select*from Detalle_carrera_materias

---Ver tablas Modalidad Especialidades Tecnicas---

---Insert tabla Estudiante especialidad Tecnica---

----Profesor con sus estudiantes-----
select*from Tab_estudiantes_tecnicos
select*from Tab_profesores_Especialidades_Tecnicas
select*from Carreras_Tecnicas
select*from Materias_Especialidades_Tecnicas
select*from Detalle_matricula_Carreras_Tecnicas

---Funciones--------------------------------
--------------------------------------------
-- Procedimientos almancenados
-- Insert, update, delete, select all, select por id
---Tablas Especialidades Tecnicas. 
--insertar De Estudiante funcion 
-- Si ya existe el procedimiento, lo eliminamos (para poder recrearlo)
IF OBJECT_ID('Ingresar_alumno', 'P') IS NOT NULL
    DROP PROCEDURE Ingresar_alumno;
GO

-- 3️ Crear el procedimiento almacenado                                 
CREATE PROCEDURE Ingresar_alumno
    @Cedula INT,
    @Nombre VARCHAR(25),
    @PrimerApellido VARCHAR(30),
    @SegundoApellido VARCHAR(30),
    @Edad INT,
    @Nacionalidad VARCHAR(80),
    @Correo VARCHAR(250),
    @Direccion VARCHAR(205)
AS
BEGIN
    INSERT INTO Tab_estudiantes_tecnicos(
        Cedula_Estudiente_Especialidad_tecnica,
        Nombre,
        Primer_apellido_Estudiente_Especialidad_tecnica,
        Segundo_apellido_Estudiente_Especialidad_tecnica,
        Edad_Estudiente_Especialidad_tecnica,
        Nacionalidad_Estudiente_Especialidad_tecnica,
        Correo_Estudiente_Especialidad_tecnica,
        Dirrecion_Estudiente_Especialidad_tecnica
    )
    VALUES (
        @Cedula,
        @Nombre,
        @PrimerApellido,
        @SegundoApellido,
        @Edad,
        @Nacionalidad,
        @Correo,
        @Direccion
    );
END;
GO
---Indroduca los datas del nuevo estudiante----
---Esta parte es la que se ejecuta para usar la funcion de ingresar alumnos. 
EXEC Ingresar_alumno
    @Cedula = 1026,
    @Nombre = 'Juan',
    @PrimerApellido = 'Pérez',
    @SegundoApellido = 'Gómez',
    @Edad = 19,
    @Nacionalidad = 'Panameño',
    @Correo = 'juanperez@gmail.com',
    @Direccion = 'San José, Costa Rica';

    EXEC Ingresar_alumno
    @Cedula = 1027,
    @Nombre = 'jason',
    @PrimerApellido = 'Fernandez',
    @SegundoApellido = 'Cerdas',
    @Edad = 19,
    @Nacionalidad = 'Costarricense',
    @Correo = 'jason1984f@gmail.com',
    @Direccion = 'San José, Costa Rica';

    --Esta funcion para borrar la funcion Igresar alumno. 

    IF OBJECT_ID('Ingresar_alumno', 'P') IS NOT NULL
    DROP PROCEDURE Ingresar_alumno;
GO



----Actualizar Alumno-----
-- Si ya existe el procedimiento, eliminarlo para poder recrearlo
IF OBJECT_ID('Actualizar_alumno', 'P') IS NOT NULL
    DROP PROCEDURE Actualizar_alumno;
GO

-- Crear el procedimiento para actualizar los datos de un alumno
CREATE PROCEDURE Actualizar_alumno
    @Cedula INT,
    @Nombre VARCHAR(25),
    @PrimerApellido VARCHAR(30),
    @SegundoApellido VARCHAR(30),
    @Edad INT,
    @Nacionalidad VARCHAR(80),
    @Correo VARCHAR(250),
    @Direccion VARCHAR(205)
AS
BEGIN
    -- Verificar si el alumno existe
    IF EXISTS (SELECT 1 FROM Tab_estudiantes_tecnicos WHERE Cedula_Estudiente_Especialidad_tecnica = @Cedula)
    BEGIN
        UPDATE Tab_estudiantes_tecnicos
        SET 
            Nombre = @Nombre,
            Primer_apellido_Estudiente_Especialidad_tecnica = @PrimerApellido,
            Segundo_apellido_Estudiente_Especialidad_tecnica = @SegundoApellido,
            Edad_Estudiente_Especialidad_tecnica = @Edad,
            Nacionalidad_Estudiente_Especialidad_tecnica = @Nacionalidad,
            Correo_Estudiente_Especialidad_tecnica = @Correo,
            Dirrecion_Estudiente_Especialidad_tecnica = @Direccion
        WHERE Cedula_Estudiente_Especialidad_tecnica = @Cedula;

        PRINT 'Alumno actualizado correctamente.';
    END
    ELSE
    BEGIN
        PRINT 'No se encontró un alumno con esa cédula.';
    END
END;
GO

-----Ingresar datos a actulizar----

EXEC Actualizar_alumno
    @Cedula = 1027,
    @Nombre = 'jason',
    @PrimerApellido = 'fernandez',
    @SegundoApellido = 'Gómez',
    @Edad = 20,
    @Nacionalidad = 'Costarricense',
    @Correo = 'jasonfernandezcerdas@gmail.com',
    @Direccion = 'San José,Perez Zeledom Costa Rica';
--se actulizo el correo y el segundo apellido. 

----procedimiento Almacenado Eliminar.

--Si ya existe el procedimiento, lo eliminamos para poder recrearlo
IF OBJECT_ID('Eliminar_alumno', 'P') IS NOT NULL
    DROP PROCEDURE Eliminar_alumno;
GO

-- 2️⃣ Crear el procedimiento para eliminar un alumno
CREATE PROCEDURE Eliminar_alumno
    @Cedula INT
AS
BEGIN
    -- Verificar si el alumno existe
    IF EXISTS (SELECT 1 FROM Tab_estudiantes_tecnicos WHERE Cedula_Estudiente_Especialidad_tecnica = @Cedula)
    BEGIN
        DELETE FROM Tab_estudiantes_tecnicos
        WHERE Cedula_Estudiente_Especialidad_tecnica = @Cedula;

        PRINT 'Alumno eliminado correctamente.';
    END
    ELSE
    BEGIN
        PRINT 'No se encontró un alumno con esa cédula.';
    END
END;
GO

---Este metodo va a eliminar a estudiante tomando en cuenta la llave primaria IdCedula
EXEC Eliminar_alumno @Cedula = 1027;---Este comado se puede repetir las veces necesarias. 

-----select all----

--  Si ya existe el procedimiento, lo eliminamos para poder recrearlo
IF OBJECT_ID('Seleccionar_todos_los_alumnos', 'P') IS NOT NULL
    DROP PROCEDURE Seleccionar_todos_los_alumnos;
GO

-- 2️⃣ Crear el procedimiento para seleccionar todos los alumnos
CREATE PROCEDURE Seleccionar_todos_los_alumnos
AS
BEGIN
    SELECT 
        Cedula_Estudiente_Especialidad_tecnica AS Cedula,
        Nombre,
        Primer_apellido_Estudiente_Especialidad_tecnica AS PrimerApellido,
        Segundo_apellido_Estudiente_Especialidad_tecnica AS SegundoApellido,
        Edad_Estudiente_Especialidad_tecnica AS Edad,
        Nacionalidad_Estudiente_Especialidad_tecnica AS Nacionalidad,
        Correo_Estudiente_Especialidad_tecnica AS Correo,
        Dirrecion_Estudiente_Especialidad_tecnica AS Direccion
    FROM Tab_estudiantes_tecnicos;
END;
GO

-----La funcion de mostrar todos los registros esta en esta parte.

EXEC Seleccionar_todos_los_alumnos;---Se puede ejecutar las veces que sea necesarias. 

-----select por  por  Cedula_Estudiente_Especialidad_tecnica

 -- 1️⃣ Si ya existe el procedimiento, lo eliminamos para poder recrearlo
IF OBJECT_ID('Seleccionar_alumno_por_id', 'P') IS NOT NULL
    DROP PROCEDURE Seleccionar_alumno_por_id;
GO

-- 2️⃣ Crear el procedimiento para seleccionar un alumno por su cédula
CREATE PROCEDURE Seleccionar_alumno_por_id
    @Cedula INT
AS
BEGIN
    IF EXISTS (SELECT 1 FROM Tab_estudiantes_tecnicos WHERE Cedula_Estudiente_Especialidad_tecnica = @Cedula)
    BEGIN
        SELECT 
            Cedula_Estudiente_Especialidad_tecnica AS Cedula,
            Nombre,
            Primer_apellido_Estudiente_Especialidad_tecnica AS PrimerApellido,
            Segundo_apellido_Estudiente_Especialidad_tecnica AS SegundoApellido,
            Edad_Estudiente_Especialidad_tecnica AS Edad,
            Nacionalidad_Estudiente_Especialidad_tecnica AS Nacionalidad,
            Correo_Estudiente_Especialidad_tecnica AS Correo,
            Dirrecion_Estudiente_Especialidad_tecnica AS Direccion
        FROM Tab_estudiantes_tecnicos
        WHERE Cedula_Estudiente_Especialidad_tecnica = @Cedula;
    END
    ELSE
    BEGIN
        PRINT ' No se encontró un alumno con esa cédula.';
    END
END;
GO
-- 1️⃣ Si ya existe el procedimiento, lo eliminamos para poder recrearlo
IF OBJECT_ID('Seleccionar_alumno_por_id', 'P') IS NOT NULL
    DROP PROCEDURE Seleccionar_alumno_por_id;
GO

-- 2️⃣ Crear el procedimiento para seleccionar un alumno por su cédula
CREATE PROCEDURE Seleccionar_alumno_por_id
    @Cedula INT
AS
BEGIN
    IF EXISTS (SELECT 1 FROM Tab_estudiantes_tecnicos WHERE Cedula_Estudiente_Especialidad_tecnica = @Cedula)
    BEGIN
        SELECT 
            Cedula_Estudiente_Especialidad_tecnica AS Cedula,
            Nombre,
            Primer_apellido_Estudiente_Especialidad_tecnica AS PrimerApellido,
            Segundo_apellido_Estudiente_Especialidad_tecnica AS SegundoApellido,
            Edad_Estudiente_Especialidad_tecnica AS Edad,
            Nacionalidad_Estudiente_Especialidad_tecnica AS Nacionalidad,
            Correo_Estudiente_Especialidad_tecnica AS Correo,
            Dirrecion_Estudiente_Especialidad_tecnica AS Direccion
        FROM Tab_estudiantes_tecnicos
        WHERE Cedula_Estudiente_Especialidad_tecnica = @Cedula;
    END
    ELSE
    BEGIN
        PRINT 'No se encontró un alumno con esa cédula.';
    END
END;
GO

------digite  Cedula_Estudiente_Especialidad_tecnica para busqueda individual del estudiante.
--Busqueda opcion1
EXEC Seleccionar_alumno_por_id @Cedula = 1026;

--Busqueda opcion2
EXEC Seleccionar_alumno_por_id @Cedula = 1002;

--esta parate se puede ejecutar las veces que sea necesario. 
---La funcion solo una vez es necesario ejecutarla. 



select* from Tab_estudiantes_tecnicos

---######################################################################
---#Vistas de carreras universitarias                                   #
---#INNER JOIN, LEFT, RIGHT, CROSS y FULL                               #
---######################################################################
---full join
--Consulta Profesores y alumnos que viven en la misma dirrecion.

SELECT
    A.Cedula,
    A.Nombre AS Nombre_Estudiante,
    A.Primer_apellido AS Apellido_Estudiante,
    A.Segundo_apellido AS Segundo_Apellido_Estudiante,
    A.Dirrecion as Dirrecion_estudiante,
    B.Cedula_profesor,
    B.Nombre_Profesor,
    B.Profesor_primer_apellido,
    B.Profesor_segundo_apellido,
    B.Direccion_Profesor
FROM Tab_estudiantes AS A
FULL JOIN Tab_Profesores AS B
    ON A.Dirrecion = B.Direccion_Profesor;



-- INNER JOIN 
-- Intersección de tablas.
---Indica los profesores y alumnos de la misma nacionalidad--- 
SELECT DISTINCT
    A.Nacionalidad as Nacionalidad_compartidad,
    A.Nombre AS Nombre_Estudiante,
    A.Primer_apellido as Primer_apellido_estudiante,
    A.Segundo_apellido as Segundo_apellido_estudiante,
    B.Nombre_Profesor AS Nombre_Profesor,
    B.profesor_primer_apellido AS Primer_apellido_Profesor,
    B.Profesor_segundo_apellido AS Segundo_apellido_Profesor

FROM Tab_estudiantes AS A
INNER JOIN Tab_Profesores AS B
    ON A.Nacionalidad= B.Nacionalidad_profesor;






--- LEFT join--
---Refleja los datos de los profesores y alumnos con el mismo Nombre.---
SELECT
    A.Cedula,
    A.Nombre,
    B.Cedula_profesor,
    B.Nombre_Profesor
    
  

    FROM Tab_estudiantes AS A
    
    Left JOIN Tab_Profesores AS B
    ON A.Nombre= B.Nombre_Profesor;
    

--Right join
---Une las tablas de profesor y de materia que imparte.---


SELECT
   
  
    B.Cedula_profesor,
    B.Nombre_Profesor,
    B.profesor_primer_apellido,
    B.Profesor_segundo_apellido,
    B.Nacionalidad_profesor,
    C.ID_materia,
    C.materia,
    C.horario
FROM Tab_estudiantes AS A
RIGHT JOIN Tab_materias AS C ON C.ID_materia= C.ID_materia
RIGHT JOIN Tab_Profesores AS B ON B.Cedula_profesor = B.Cedula_profesor;






-- CROSS JOIN 
--> Producto Cartesiano.
/*
Devuelve el producto cartesiano de las filas de las dos tablas. 
Cada fila de la primera tabla se combina con cada fila de la segunda tabla, 
independientemente de cualquier condición. No utiliza la cláusula ON.

*/
SELECT
    A.Cedula,
    A.Nombre,
    A.Primer_apellido,
    A.Segundo_apellido,
    A.Edad,
    c.ID_carrera,
    c.Carrera,
    B.Cedula_profesor,
    B.Nombre_Profesor,
    B.Profesor_segundo_apellido,
    B.Nacionalidad_profesor 
FROM
 Tab_estudiantes As A,
 Tab_Carreras As C,
 Tab_Profesores As B

CROSS JOIN
    Tab_profesores AS R;



    ---Trigger-----


----Agrupaciones---------------
---Cantidad de estudiantes matriculados carrera universitaria. 
Select count(*) As Cantidad_Estudiantes

--Obtener inva mas alto---
Select max(total_Impuestos) As Impuesto_Pagado_Mas_Altos
from  Detalle_carrera_materias

-- Obtener el promedio del monto total de todas las matriculas Canceladas
SELECT AVG(Precio_matricula) AS Promedio_matriculas_Pagadas
FROM  Detalle_carrera_materias;

---Identifica estudiante con cantidades materias maticuladas mas matricula.
-- Queremos saber:
-- 1. ID del Cliente Estudiante
-- 2. Número total de Materias Cursadas
-- 3. Monto total pagar sin impuestos
SELECT
    cedula,
    COUNT(Id_detalle_matricula) AS NumeroDePedidos,
    SUM(Total_pagar_sin_Impuestos) AS GastoTotal
FROM
     Detalle_carrera_materias
GROUP BY
    cedula
ORDER BY
    GastoTotal DESC;
    ---Total a pagar materias montos menores de  15000.
    SELECT
    cedula,
    COUNT(Id_detalle_matricula) AS Cantidad_de_materias,
    SUM(total_pagar_Materias) AS GastoTotal
FROM
     Detalle_carrera_materias
GROUP BY
    cedula
HAVING
    SUM(total_pagar_Materias) >= 15000 -- Filtra los grupos donde el GastoTotal es <= 15000
ORDER BY
    GastoTotal DESC;

--Mostos maximo y minimo de total a pagar con impuestos matricula Univessidad--

select 
	cedula, 
	count(Id_detalle_matricula) as 'Cantidad Materias', 
	sum(total_pagar_Materias) as Monto, 
	min(total_pagar_Materias) as Minimo, 
	max(total_pagar_Materias) as Maximo, 
	sum(total_pagar_Materias) / count(Id_detalle_matricula) as Promedio_Gastos_1,  
	avg (total_pagar_Materias) as Promedio_Gastos_2 
from  Detalle_carrera_materias
group by 
	cedula



--#######################################################################################
--#,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,#
--#,,,,,,,,,,,,,,,,Respaldo Full de toda la base de Datos,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,#
--#,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,#
--#,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,#
--_______________________________________________________________________________________

BACKUP DATABASE Segunda_Avance_proyecto_Registro_Universidad
TO DISK = 'E:\Optavo Cuatrimestre\Proyecto de investigación\Avance#2\Registro_Universidad_FULL.bak'
WITH FORMAT,
     INIT,
     NAME = 'Respaldo Completo de Registro_Universidad',
     SKIP,
     STATS = 10;



--###fin de codigo---,




 


 
