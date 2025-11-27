--author : Percy Ratheko


use chdb;

select * FROM sys.tables;

--PRINT 'GROUP 1 SELECT C'


   
select TOP 2 * from nursing_units;

select TOP 2 * from medications;


select TOP 2 * from admissions;

SELECT 
    a.patient_id,
    a.room,
    a.bed,
    m.medication_description
FROM admissions a
JOIN unit_dose_orders u
    ON a.patient_id = u.patient_id
JOIN medications m
    ON u.medication_id = m.medication_id
WHERE a.discharge_date IS NULL
  AND a.nursing_unit_id = 'CCU';








