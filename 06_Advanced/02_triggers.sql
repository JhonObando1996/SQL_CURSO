/*Trigger sirve para ejecutar una acción automáticamente en respuesta a ciertos eventos 
en la base de datos, como inserciones, actualizaciones o eliminaciones.
Un trigger se asocia a una tabla y se activa cuando ocurre un evento específico en esa tabla.
Los triggers pueden ser útiles para mantener la integridad de los datos, realizar validaciones, 
o llevar un registro de cambios en la base de datos.  
*/

--Ejemplo de trigger que se ejecuta después de insertar un nuevo usuario en la tabla users
CREATE TRIGGER after_user_insert
AFTER INSERT ON users
FOR EACH ROW
BEGIN
    -- Aquí puedes realizar acciones adicionales, como insertar un registro en una tabla de auditoría
    INSERT INTO audit_log (user_id, action, timestamp)
    VALUES (NEW.user_id, 'User Inserted', NOW());
END;

//Ejemplo de trigger que se ejecuta después de actualizar el correo electrónico de un usuario
CREATE TRIGGER tg_email
AFTER UPDATE ON users
FOR EACH ROW
BEGIN
    IF OLD.email <> NEW.email THEN
        INSERT INTO email_history (user_id, email)
        VALUES (OLD.user_id, OLD.email);
    END IF;
END;
DELIMITER ;

DROP TRIGGER tg_email;

UPDATE users
SET email = 'newemail@example.com'
WHERE user_id = 1;

