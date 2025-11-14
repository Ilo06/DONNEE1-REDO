-- Afficher l'id, first_name, last_name des employes qui n'ont pas d'equipe.
SELECT id, first_name, last_name from Employee where Employee.team_id IS NULL;

--Afficher l'id, first_name, last_name des employes qui n'ont jamais pris de congé de
--leur vie.
SELECT Employee.id, Employee.first_name, Employee.last_name 
FROM Employee LEFT JOIN Leave ON Employee.id = Leave.employee_id
WHERE Leave.id IS NULL ;