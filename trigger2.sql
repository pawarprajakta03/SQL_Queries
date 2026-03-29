use hefshinedb;



select * from students1;
select * from marks_log;

CREATE TABLE students1(
student_id INT PRIMARY KEY AUTO_INCREMENT,
student_name VARCHAR(100),
marks INT
);

INSERT INTO students1 (student_id, student_name, marks) VALUES
(1, 'Aarav Kulkarni', 78),
(2, 'Diya Sharma', 91),
(3, 'Rohan Patil', 64),
(4, 'Sneha Jadhav', 83),
(5, 'Omkar Desai', 55),
(6, 'Ishita Verma', 72),
(7, 'Tanmay Gupta', 47),
(8, 'Ananya More', 89),
(9, 'Siddharth Joshi', 38),
(10, 'Kavya Singh', 95);

 drop table students1;
 drop table marks_log;
 
CREATE TABLE marks_log (
log_id INT PRIMARY KEY AUTO_INCREMENT,
student_id INT,
old_marks INT,
new_marks INT,
changed_on DATETIME DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO marks_log (log_id, student_id, old_marks, new_marks, changed_on) VALUES
(1, 1, 78, 85, '2026-02-25 10:15:00'),
(2, 2, 91, 88, '2026-02-25 11:00:00'),
(3, 3, 64, 70, '2026-02-26 09:30:00'),
(4, 4, 83, 90, '2026-02-26 12:45:00'),
(5, 5, 55, 60, '2026-02-27 08:20:00'),
(6, 6, 72, 75, '2026-02-27 01:10:00'),
(7, 7, 47, 52, '2026-02-27 03:25:00'),
(8, 8, 89, 92, '2026-02-28 09:40:00'),
(9, 9, 38, 45, '2026-02-28 11:55:00'),
(10, 10, 95, 93, '2026-02-28 02:30:00');


-- 1.	Create a trigger that logs any marks update in a marks_log table.

DELIMITER //
CREATE TRIGGER trg_marks_update_log
AFTER UPDATE ON students
FOR EACH ROW
BEGIN
    IF OLD.marks <> NEW.marks THEN
        INSERT INTO marks_log (student_id, old_marks, new_marks)
        VALUES (OLD.student_id, OLD.marks, NEW.marks);
    END IF;
END //
DELIMITER ;

DROP TRIGGER IF EXISTS log_marks_update;

-- 2.	Write a trigger that stores deleted student details in a deleted_students table.

DELIMITER //
CREATE TRIGGER trg_student_delete
BEFORE DELETE ON students
FOR EACH ROW
BEGIN
    INSERT INTO deleted_students (student_id, student_name, marks)
    VALUES (OLD.student_id, OLD.student_name, OLD.marks);
END //
DELIMITER ;



-- 3.	Create a trigger that prevents inserting a student with marks greater than 100.

DELIMITER //
CREATE TRIGGER trg_check_marks
BEFORE INSERT ON students
FOR EACH ROW
BEGIN
    IF NEW.marks > 100 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Marks cannot be greater than 100';
    END IF;
END //
DELIMITER ;



-- 4.	Write a trigger that sets marks to 0 automatically if a negative value is entered.

DELIMITER //
CREATE TRIGGER trg_negative_marks
BEFORE INSERT ON students
FOR EACH ROW
BEGIN
    IF NEW.marks < 0 THEN
        SET NEW.marks = 0;
    END IF;
END //
DELIMITER ;




-- 5.	Create a trigger that automatically converts student names to uppercase before inserting.

DELIMITER //
CREATE TRIGGER trg_uppercase_name
BEFORE INSERT ON students
FOR EACH ROW
BEGIN
    SET NEW.student_name = UPPER(NEW.student_name);
END //
DELIMITER ;



-- 6.	Write a trigger that logs the time whenever a student’s marks are updated.

CREATE TABLE marks_time_log (
    student_id INT,
    update_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

DELIMITER //
CREATE TRIGGER trg_marks_update_time
AFTER UPDATE ON students
FOR EACH ROW
BEGIN
    IF OLD.marks <> NEW.marks THEN
        INSERT INTO marks_time_log (student_id)
        VALUES (OLD.student_id);
    END IF;
END //
DELIMITER ;




-- 7.	Create a trigger to count how many times a student's marks were updated.

CREATE TABLE marks_update_count (
    student_id INT PRIMARY KEY,
    update_count INT DEFAULT 0
);

DELIMITER //
CREATE TRIGGER trg_marks_update_count
AFTER UPDATE ON students
FOR EACH ROW
BEGIN
    IF OLD.marks <> NEW.marks THEN
        INSERT INTO marks_update_count (student_id, update_count)
        VALUES (NEW.student_id, 1)
        ON DUPLICATE KEY UPDATE update_count = update_count + 1;
    END IF;
END //
DELIMITER ;




-- 8.	Write a trigger that prevents deletion of a student record if marks are above 90.

DELIMITER //
CREATE TRIGGER trg_prevent_high_marks_delete
BEFORE DELETE ON students
FOR EACH ROW
BEGIN
    IF OLD.marks > 90 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Cannot delete student with marks above 90';
    END IF;
END //
DELIMITER ;




-- 9.	Create a trigger that updates another table results when marks are changed.
CREATE TABLE results (
    student_id INT PRIMARY KEY,
    grade VARCHAR(10)
);

DELIMITER //
CREATE TRIGGER trg_update_results
AFTER UPDATE ON students
FOR EACH ROW
BEGIN
    IF OLD.marks <> NEW.marks THEN
        UPDATE results
        SET grade = CASE
            WHEN NEW.marks >= 90 THEN 'A'
            WHEN NEW.marks >= 75 THEN 'B'
            WHEN NEW.marks >= 60 THEN 'C'
            ELSE 'D'
        END
        WHERE student_id = NEW.student_id;
    END IF;
END //
DELIMITER ;




-- 10.	Write a trigger that adds a record in audit_log every time a new student is added.

CREATE TABLE audit_log (
    log_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    student_name VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

DELIMITER //
CREATE TRIGGER trg_audit_new_student
AFTER INSERT ON students
FOR EACH ROW
BEGIN
    INSERT INTO audit_log (student_id, student_name)
    VALUES (NEW.student_id, NEW.student_name);
END //
DELIMITER ;




-- 11.	Create a trigger that prevents inserting duplicate student names.

DELIMITER //
CREATE TRIGGER trg_prevent_duplicate_name
BEFORE INSERT ON students
FOR EACH ROW
BEGIN
    IF (SELECT COUNT(*) FROM students WHERE student_name = NEW.student_name) > 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Duplicate student name not allowed';
    END IF;
END //
DELIMITER ;



-- 12.	Write a trigger that sets default marks to 50 if no marks are provided.
DELIMITER //
CREATE TRIGGER trg_default_marks
BEFORE INSERT ON students
FOR EACH ROW
BEGIN
    IF NEW.marks IS NULL THEN
        SET NEW.marks = 50;
    END IF;
END //
DELIMITER ;


-- 13.	Create a trigger that records who made the update in marks_log using CURRENT_USER().

ALTER TABLE marks_log ADD COLUMN updated_by VARCHAR(100);

DELIMITER //
CREATE TRIGGER trg_marks_update_user
AFTER UPDATE ON students
FOR EACH ROW
BEGIN
    IF OLD.marks <> NEW.marks THEN
        INSERT INTO marks_log (student_id, old_marks, new_marks, updated_by)
        VALUES (OLD.student_id, OLD.marks, NEW.marks, CURRENT_USER());
    END IF;
END //
DELIMITER ;



-- 14.	Write a trigger that automatically deletes the related records from marks_log when a student is deleted.

DELIMITER //
CREATE TRIGGER trg_delete_markslog
AFTER DELETE ON students
FOR EACH ROW
BEGIN
    DELETE FROM marks_log WHERE student_id = OLD.student_id;
END //
DELIMITER ;



-- 15.	Create a trigger that sends a warning message (via SIGNAL) if marks are updated to more than 100.

DELIMITER //
CREATE TRIGGER trg_marks_update_check
BEFORE UPDATE ON students
FOR EACH ROW
BEGIN
    IF NEW.marks > 100 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Marks cannot be updated to more than 100';
    END IF;
END //
DELIMITER ;


-- 16.	Write a trigger that automatically updates a last_updated column whenever a student's record changes.

ALTER TABLE students ADD COLUMN last_updated TIMESTAMP NULL;

DELIMITER //
CREATE TRIGGER trg_update_last_modified
BEFORE UPDATE ON students
FOR EACH ROW
BEGIN
    SET NEW.last_updated = NOW();
END //
DELIMITER ;


-- 17.	Create a trigger that copies student data into a backup_students table before any delete.

CREATE TABLE backup_students (
    student_id INT,
    student_name VARCHAR(100),
    marks INT,
    backup_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

DELIMITER //
CREATE TRIGGER trg_backup_before_delete
BEFORE DELETE ON students
FOR EACH ROW
BEGIN
    INSERT INTO backup_students (student_id, student_name, marks)
    VALUES (OLD.student_id, OLD.student_name, OLD.marks);
END //
DELIMITER ;



-- 18.	Write a trigger that prevents marks from being updated if the difference is more than 20 points.

DELIMITER //
CREATE TRIGGER trg_prevent_large_change
BEFORE UPDATE ON students
FOR EACH ROW
BEGIN
    IF ABS(NEW.marks - OLD.marks) > 20 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Cannot change marks by more than 20 points at once';
    END IF;
END //
DELIMITER ;


-- 19.	Create a trigger that logs both old and new student names if the name is changed.

CREATE TABLE name_change_log (
    log_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    old_name VARCHAR(100),
    new_name VARCHAR(100),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

DELIMITER //
CREATE TRIGGER trg_name_change_log
AFTER UPDATE ON students
FOR EACH ROW
BEGIN
    IF OLD.student_name <> NEW.student_name THEN
        INSERT INTO name_change_log (student_id, old_name, new_name)
        VALUES (OLD.student_id, OLD.student_name, NEW.student_name);
    END IF;
END //
DELIMITER ;



-- 20.	Write a trigger that increments a total_students counter in another table when a new student is inserted.

CREATE TABLE student_counter (
    id INT PRIMARY KEY AUTO_INCREMENT,
    total_students INT DEFAULT 0
);

-- Insert initial record
INSERT INTO student_counter (total_students) VALUES (0);

DELIMITER //
CREATE TRIGGER trg_increment_student_count
AFTER INSERT ON students
FOR EACH ROW
BEGIN
    UPDATE student_counter
    SET total_students = total_students + 1
    WHERE id = 1;
END //
DELIMITER ;



