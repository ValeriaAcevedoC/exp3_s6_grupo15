-- Generado por Oracle SQL Developer Data Modeler 24.3.1.351.0831
--   en:        2025-09-22 06:03:43 CLST
--   sitio:      Oracle Database 21c
--   tipo:      Oracle Database 21c



DROP TABLE BANCO CASCADE CONSTRAINTS 
;

DROP TABLE BOLETA CASCADE CONSTRAINTS 
;

DROP TABLE CIUDAD CASCADE CONSTRAINTS 
;

DROP TABLE COMUNA CASCADE CONSTRAINTS 
;

DROP TABLE DIAGNOSTICO CASCADE CONSTRAINTS 
;

DROP TABLE DIGITADOR CASCADE CONSTRAINTS 
;

DROP TABLE DOSIS CASCADE CONSTRAINTS 
;

DROP TABLE ESPECIALIDAD CASCADE CONSTRAINTS 
;

DROP TABLE FORMATO_MEDICAMENTO CASCADE CONSTRAINTS 
;

DROP TABLE MEDICAMENTO CASCADE CONSTRAINTS 
;

DROP TABLE MEDICO CASCADE CONSTRAINTS 
;

DROP TABLE PACIENTE CASCADE CONSTRAINTS 
;

DROP TABLE PAGO CASCADE CONSTRAINTS 
;

DROP TABLE RECETA CASCADE CONSTRAINTS 
;

DROP TABLE REGION CASCADE CONSTRAINTS 
;

DROP TABLE TIPO_MEDICAMENTO CASCADE CONSTRAINTS 
;

DROP TABLE TIPO_PAGO CASCADE CONSTRAINTS 
;

DROP TABLE TIPO_RECETA CASCADE CONSTRAINTS 
;

DROP TABLE VIA_ADMINISTRACION CASCADE CONSTRAINTS 
;

-- predefined type, no DDL - MDSYS.SDO_GEOMETRY

-- predefined type, no DDL - XMLTYPE

CREATE TABLE BANCO 
    ( 
     id_banco     NUMBER (10)  NOT NULL , 
     nombre_banco VARCHAR2 (25)  NOT NULL 
    ) 
;

ALTER TABLE BANCO 
    ADD CONSTRAINT BANCO_PK PRIMARY KEY ( id_banco ) ;

CREATE TABLE BOLETA 
    ( 
     id_boleta        NUMBER (10,10)  NOT NULL , 
     RECETA_id_receta NUMBER (10)  NOT NULL 
    ) 
;
CREATE UNIQUE INDEX BOLETA__IDX ON BOLETA 
    ( 
     RECETA_id_receta ASC 
    ) 
;

ALTER TABLE BOLETA 
    ADD CONSTRAINT BOLETA_PK PRIMARY KEY ( id_boleta ) ;

CREATE TABLE CIUDAD 
    ( 
     id_ciudad        NUMBER (10)  NOT NULL , 
     nombre           VARCHAR2 (50)  NOT NULL , 
     REGION_id_region NUMBER (10)  NOT NULL 
    ) 
;

ALTER TABLE CIUDAD 
    ADD CONSTRAINT CIUDAD_PK PRIMARY KEY ( id_ciudad ) ;

CREATE TABLE COMUNA 
    ( 
     id_comuna        NUMBER (10)  NOT NULL , 
     nombre           VARCHAR2 (50)  NOT NULL , 
     CIUDAD_id_ciudad NUMBER (10)  NOT NULL 
    ) 
;

ALTER TABLE COMUNA 
    ADD CONSTRAINT COMUNA_PK PRIMARY KEY ( id_comuna ) ;

CREATE TABLE DIAGNOSTICO 
    ( 
     id_diagnostico     NUMBER (10)  NOT NULL , 
     nombre_diagnostico VARCHAR2 (30)  NOT NULL , 
     RECETA_id_receta   NUMBER (10)  NOT NULL 
    ) 
;
CREATE UNIQUE INDEX DIAGNOSTICO__IDX ON DIAGNOSTICO 
    ( 
     RECETA_id_receta ASC 
    ) 
;

ALTER TABLE DIAGNOSTICO 
    ADD CONSTRAINT DIAGNOSTICO_PK PRIMARY KEY ( id_diagnostico ) ;

CREATE TABLE DIGITADOR 
    ( 
     id_digitador     NUMBER (10)  NOT NULL , 
     rut_digitador    VARCHAR2 (12)  NOT NULL , 
     digito           VARCHAR2 (1)  NOT NULL , 
     nombre_digitador VARCHAR2 (25)  NOT NULL 
    ) 
;

ALTER TABLE DIGITADOR 
    ADD CONSTRAINT CK_DIGITADOR_DIGITO 
    CHECK (digito IN ('"0"', '"1"', '"2"', '"3"', '"4"', '"5"', '"6"', '"7"', '"8"', '"9"', '"K"')) 
;

ALTER TABLE DIGITADOR 
    ADD CONSTRAINT DIGITADOR_PK PRIMARY KEY ( id_digitador ) ;

CREATE TABLE DOSIS 
    ( 
     codigo                     VARCHAR2 (10)  NOT NULL , 
     unidades                   NUMBER (10)  NOT NULL , 
     descripcion_dosis          VARCHAR2 (30)  NOT NULL , 
     dias_tratamiento           NUMBER (8)  NOT NULL , 
     RECETA_id_receta           NUMBER (10)  NOT NULL , 
     MEDICAMENTO_id_medicamento NUMBER (10)  NOT NULL 
    ) 
;

ALTER TABLE DOSIS 
    ADD CONSTRAINT DOSIS_PK PRIMARY KEY ( codigo ) ;

CREATE TABLE ESPECIALIDAD 
    ( 
     id_especialidad     NUMBER (10)  NOT NULL , 
     nombre_especialidad VARCHAR2 (25)  NOT NULL 
    ) 
;

ALTER TABLE ESPECIALIDAD 
    ADD CONSTRAINT ESPECIALIDAD_PK PRIMARY KEY ( id_especialidad ) ;

CREATE TABLE FORMATO_MEDICAMENTO 
    ( 
     id_formato     NUMBER (10)  NOT NULL , 
     nombre_formato VARCHAR2 (15)  NOT NULL 
    ) 
;

ALTER TABLE FORMATO_MEDICAMENTO 
    ADD CONSTRAINT FORMATO_PRESENTACION_PK PRIMARY KEY ( id_formato ) ;

CREATE TABLE MEDICAMENTO 
    ( 
     id_medicamento          NUMBER (10)  NOT NULL , 
     nombre_medicamento      VARCHAR2 (15)  NOT NULL , 
     dosis_recomendada       VARCHAR2 (25)  NOT NULL , 
     stock                   NUMBER (5)  NOT NULL , 
     TIPO_MEDICAMENTO_id     NUMBER (10)  NOT NULL , 
     VIA_ADMINISTRACION_id   NUMBER (10)  NOT NULL , 
     FORMATO_PRESENTACION_id NUMBER (10)  NOT NULL 
    ) 
;

ALTER TABLE MEDICAMENTO 
    ADD CONSTRAINT MEDICAMENTO_PK PRIMARY KEY ( id_medicamento ) ;

CREATE TABLE MEDICO 
    ( 
     id_medico       NUMBER (10)  NOT NULL , 
     rut_medico      VARCHAR2 (12)  NOT NULL , 
     digito          VARCHAR2 (1)  NOT NULL , 
     nombre_medico   VARCHAR2 (20)  NOT NULL , 
     telefono        NUMBER (11)  NOT NULL , 
     ESPECIALIDAD_id NUMBER (10)  NOT NULL 
    ) 
;

ALTER TABLE MEDICO 
    ADD CONSTRAINT CK_MEDICO_DIGITO 
    CHECK (digito IN ('"0"', '"1"', '"2"', '"3"', '"4"', '"5"', '"6"', '"7"', '"8"', '"9"', '"K"')) 
;

ALTER TABLE MEDICO 
    ADD CONSTRAINT MEDICO_PK PRIMARY KEY ( id_medico ) ;

ALTER TABLE MEDICO 
    ADD CONSTRAINT MEDICO_telefono_UN UNIQUE ( telefono ) ;

CREATE TABLE PACIENTE 
    ( 
     id_paciente        NUMBER (10)  NOT NULL , 
     rut                VARCHAR2 (12)  NOT NULL , 
     digito             VARCHAR2 (1)  NOT NULL , 
     nombre_paciente    VARCHAR2 (30)  NOT NULL , 
     edad               NUMBER (3)  NOT NULL , 
     sexo               VARCHAR2 (15)  NOT NULL , 
     direccion_paciente VARCHAR2 (25)  NOT NULL , 
     telefono           NUMBER (11)  NOT NULL , 
     COMUNA_id_comuna   NUMBER (10)  NOT NULL 
    ) 
;

ALTER TABLE PACIENTE 
    ADD CONSTRAINT CK_PACIENTE_DIGITO 
    CHECK (digito IN ('', '"0"', '"1"', '"2"', '"3"', '"4"', '"5"', '"6"', '"7"', '"8"', '"9"', '"K"')) 
;

ALTER TABLE PACIENTE 
    ADD CONSTRAINT PACIENTE_PK PRIMARY KEY ( id_paciente ) ;

CREATE TABLE PAGO 
    ( 
     id_pago      NUMBER (10)  NOT NULL , 
     fecha_pago   DATE  NOT NULL , 
     monto_total  VARCHAR2 (25)  NOT NULL , 
     RECETA_id    NUMBER (10)  NOT NULL , 
     TIPO_PAGO_id NUMBER (10)  NOT NULL 
    ) 
;

ALTER TABLE PAGO 
    ADD CONSTRAINT PAGO_PK PRIMARY KEY ( id_pago ) ;

CREATE TABLE RECETA 
    ( 
     id_receta            NUMBER (10)  NOT NULL , 
     fecha_emision        DATE  NOT NULL , 
     fecha_vencimiento    DATE , 
     observaciones        VARCHAR2 (40) , 
     PACIENTE_id_paciente NUMBER (10) , 
     DIGITADOR_id         NUMBER (10) , 
     TIPO_RECETA_id       NUMBER (10) , 
     MEDICO_id_medico     NUMBER (10) , 
     BOLETA_id_boleta     NUMBER (10,10)  NOT NULL 
    ) 
;
CREATE UNIQUE INDEX RECETA__IDX ON RECETA 
    ( 
     BOLETA_id_boleta ASC 
    ) 
;

ALTER TABLE RECETA 
    ADD CONSTRAINT RECETA_PK PRIMARY KEY ( id_receta ) ;

CREATE TABLE REGION 
    ( 
     id_region NUMBER (10)  NOT NULL , 
     nombre    VARCHAR2 (25)  NOT NULL 
    ) 
;

ALTER TABLE REGION 
    ADD CONSTRAINT REGION_PK PRIMARY KEY ( id_region ) ;

CREATE TABLE TIPO_MEDICAMENTO 
    ( 
     id_medicamento          NUMBER (10)  NOT NULL , 
     nombre_tipo_medicamento VARCHAR2 (20)  NOT NULL 
    ) 
;

ALTER TABLE TIPO_MEDICAMENTO 
    ADD CONSTRAINT TIPO_MEDICAMENTO_PK PRIMARY KEY ( id_medicamento ) ;

CREATE TABLE TIPO_PAGO 
    ( 
     id_tipo_pago   NUMBER (10)  NOT NULL , 
     metodo_pago    VARCHAR2 (15)  NOT NULL , 
     BANCO_id_banco NUMBER (10)  NOT NULL 
    ) 
;

ALTER TABLE TIPO_PAGO 
    ADD CONSTRAINT TIPO_PAGO_PK PRIMARY KEY ( id_tipo_pago ) ;

CREATE TABLE TIPO_RECETA 
    ( 
     id_tipo_receta     NUMBER (10)  NOT NULL , 
     nombre_tipo_receta VARCHAR2 (25)  NOT NULL 
    ) 
;

ALTER TABLE TIPO_RECETA 
    ADD CONSTRAINT TIPO_RECETA_PK PRIMARY KEY ( id_tipo_receta ) ;

CREATE TABLE VIA_ADMINISTRACION 
    ( 
     id_via     NUMBER (10)  NOT NULL , 
     nombre_via VARCHAR2 (20)  NOT NULL 
    ) 
;

ALTER TABLE VIA_ADMINISTRACION 
    ADD CONSTRAINT VIA_ADMINISTRACION_PK PRIMARY KEY ( id_via ) ;

ALTER TABLE BOLETA 
    ADD CONSTRAINT BOLETA_RECETA_FK FOREIGN KEY 
    ( 
     RECETA_id_receta
    ) 
    REFERENCES RECETA 
    ( 
     id_receta
    ) 
;

ALTER TABLE CIUDAD 
    ADD CONSTRAINT CIUDAD_REGION_FK FOREIGN KEY 
    ( 
     REGION_id_region
    ) 
    REFERENCES REGION 
    ( 
     id_region
    ) 
;

ALTER TABLE COMUNA 
    ADD CONSTRAINT COMUNA_CIUDAD_FK FOREIGN KEY 
    ( 
     CIUDAD_id_ciudad
    ) 
    REFERENCES CIUDAD 
    ( 
     id_ciudad
    ) 
;

ALTER TABLE DIAGNOSTICO 
    ADD CONSTRAINT DIAGNOSTICO_RECETA_FK FOREIGN KEY 
    ( 
     RECETA_id_receta
    ) 
    REFERENCES RECETA 
    ( 
     id_receta
    ) 
;

ALTER TABLE DOSIS 
    ADD CONSTRAINT DOSIS_MEDICAMENTO_FK FOREIGN KEY 
    ( 
     MEDICAMENTO_id_medicamento
    ) 
    REFERENCES MEDICAMENTO 
    ( 
     id_medicamento
    ) 
;

ALTER TABLE DOSIS 
    ADD CONSTRAINT DOSIS_RECETA_FK FOREIGN KEY 
    ( 
     RECETA_id_receta
    ) 
    REFERENCES RECETA 
    ( 
     id_receta
    ) 
;

ALTER TABLE MEDICAMENTO 
    ADD CONSTRAINT MEDICAMENTO_FORMATO__FK FOREIGN KEY 
    ( 
     FORMATO_PRESENTACION_id
    ) 
    REFERENCES FORMATO_MEDICAMENTO 
    ( 
     id_formato
    ) 
;

ALTER TABLE MEDICAMENTO 
    ADD CONSTRAINT MEDICAMENTO_TIPO_MED_FK FOREIGN KEY 
    ( 
     TIPO_MEDICAMENTO_id
    ) 
    REFERENCES TIPO_MEDICAMENTO 
    ( 
     id_medicamento
    ) 
;

ALTER TABLE MEDICAMENTO 
    ADD CONSTRAINT MEDICAMENTO_VIA_ADM_FK FOREIGN KEY 
    ( 
     VIA_ADMINISTRACION_id
    ) 
    REFERENCES VIA_ADMINISTRACION 
    ( 
     id_via
    ) 
;

ALTER TABLE MEDICO 
    ADD CONSTRAINT MEDICO_ESPECIALIDAD_FK FOREIGN KEY 
    ( 
     ESPECIALIDAD_id
    ) 
    REFERENCES ESPECIALIDAD 
    ( 
     id_especialidad
    ) 
;

ALTER TABLE PACIENTE 
    ADD CONSTRAINT PACIENTE_COMUNA_FK FOREIGN KEY 
    ( 
     COMUNA_id_comuna
    ) 
    REFERENCES COMUNA 
    ( 
     id_comuna
    ) 
;

ALTER TABLE PAGO 
    ADD CONSTRAINT PAGO_RECETA_FK FOREIGN KEY 
    ( 
     RECETA_id
    ) 
    REFERENCES RECETA 
    ( 
     id_receta
    ) 
;

ALTER TABLE PAGO 
    ADD CONSTRAINT PAGO_TIPO_PAGO_FK FOREIGN KEY 
    ( 
     TIPO_PAGO_id
    ) 
    REFERENCES TIPO_PAGO 
    ( 
     id_tipo_pago
    ) 
;

ALTER TABLE RECETA 
    ADD CONSTRAINT RECETA_BOLETA_FK FOREIGN KEY 
    ( 
     BOLETA_id_boleta
    ) 
    REFERENCES BOLETA 
    ( 
     id_boleta
    ) 
;

ALTER TABLE RECETA 
    ADD CONSTRAINT RECETA_DIGITADOR_FK FOREIGN KEY 
    ( 
     DIGITADOR_id
    ) 
    REFERENCES DIGITADOR 
    ( 
     id_digitador
    ) 
;

ALTER TABLE RECETA 
    ADD CONSTRAINT RECETA_MEDICO_FK FOREIGN KEY 
    ( 
     MEDICO_id_medico
    ) 
    REFERENCES MEDICO 
    ( 
     id_medico
    ) 
;

ALTER TABLE RECETA 
    ADD CONSTRAINT RECETA_PACIENTE_FK FOREIGN KEY 
    ( 
     PACIENTE_id_paciente
    ) 
    REFERENCES PACIENTE 
    ( 
     id_paciente
    ) 
;

ALTER TABLE RECETA 
    ADD CONSTRAINT RECETA_TIPO_RECETA_FK FOREIGN KEY 
    ( 
     TIPO_RECETA_id
    ) 
    REFERENCES TIPO_RECETA 
    ( 
     id_tipo_receta
    ) 
;

ALTER TABLE TIPO_PAGO 
    ADD CONSTRAINT TIPO_PAGO_BANCO_FK FOREIGN KEY 
    ( 
     BANCO_id_banco
    ) 
    REFERENCES BANCO 
    ( 
     id_banco
    ) 
;

CREATE SEQUENCE COMUNA_id_comuna_SEQ 
START WITH 1101 
    NOCACHE 
    ORDER ;

CREATE OR REPLACE TRIGGER COMUNA_id_comuna_TRG 
BEFORE INSERT ON COMUNA 
FOR EACH ROW 
WHEN (NEW.id_comuna IS NULL) 
BEGIN 
    :NEW.id_comuna := COMUNA_id_comuna_SEQ.NEXTVAL; 
END;
/

CREATE SEQUENCE ESPECIALIDAD_id_especialidad 
START WITH 1 
    NOCACHE 
    ORDER ;

CREATE OR REPLACE TRIGGER ESPECIALIDAD_id_especialidad 
BEFORE INSERT ON ESPECIALIDAD 
FOR EACH ROW 
WHEN (NEW.id_especialidad IS NULL) 
BEGIN 
    :NEW.id_especialidad := ESPECIALIDAD_id_especialidad.NEXTVAL; 
END;
/



-- Informe de Resumen de Oracle SQL Developer Data Modeler: 
-- 
-- CREATE TABLE                            19
-- CREATE INDEX                             3
-- ALTER TABLE                             42
-- CREATE VIEW                              0
-- ALTER VIEW                               0
-- CREATE PACKAGE                           0
-- CREATE PACKAGE BODY                      0
-- CREATE PROCEDURE                         0
-- CREATE FUNCTION                          0
-- CREATE TRIGGER                           2
-- ALTER TRIGGER                            0
-- CREATE COLLECTION TYPE                   0
-- CREATE STRUCTURED TYPE                   0
-- CREATE STRUCTURED TYPE BODY              0
-- CREATE CLUSTER                           0
-- CREATE CONTEXT                           0
-- CREATE DATABASE                          0
-- CREATE DIMENSION                         0
-- CREATE DIRECTORY                         0
-- CREATE DISK GROUP                        0
-- CREATE ROLE                              0
-- CREATE ROLLBACK SEGMENT                  0
-- CREATE SEQUENCE                          2
-- CREATE MATERIALIZED VIEW                 0
-- CREATE MATERIALIZED VIEW LOG             0
-- CREATE SYNONYM                           0
-- CREATE TABLESPACE                        0
-- CREATE USER                              0
-- 
-- DROP TABLESPACE                          0
-- DROP DATABASE                            0
-- 
-- REDACTION POLICY                         0
-- 
-- ORDS DROP SCHEMA                         0
-- ORDS ENABLE SCHEMA                       0
-- ORDS ENABLE OBJECT                       0
-- 
-- ERRORS                                   0
-- WARNINGS                                 0
