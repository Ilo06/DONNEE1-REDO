-- Afficher l'id, first_name, last_name des employes qui n'ont pas d'equipe.
SELECT id, first_name, last_name from Employee where Employee.team_id IS NULL;

--Afficher l'id, first_name, last_name des employes qui n'ont jamais pris de congé de
--leur vie.
SELECT Employee.id, Employee.first_name, Employee.last_name 
FROM Employee LEFT JOIN Leave ON Employee.id = Leave.employee_id
WHERE Leave.id IS NULL ;

-- Afficher les congés de tel sorte qu'on voie l'id du congé, le début du congé, la fin du
-- congé, le nom & prénom de l'employé qui prend congé et le nom de son équipe.
SELECT 
    Leave.id,
    Leave.start_date,
    Leave.end_date,
    Employee.first_name,
    Employee.last_name,
    Team.name,
FROM Leave
JOIN Employee ON Leave.employee_id = Employee.id
LEFT JOIN Team ON Employee.team_id = Team.id;

-- Affichez par le nombre d'employes par contract_type, vous devez afficher le type de
-- contrat, et le nombre d'employés associés.

SELECT contract_type, COUNT(*) AS total_employee
FROM Employee
GROUP BY contract_type

-- Afficher le nombre d'employes en conge aujourd'hui. La periode de congé s'étend de
-- start_date inclus jusqu'à end_date inclus.
SELECT COUNT(DISTINCT Employee.id) AS Employee_on_leave
FROM Leave
WHERE start_date <= CURRENT_DATE
AND end_date >= CURRENT_DATE;

-- Afficher l'id, le nom, le prénom de tous les employés + le nom de leur équipe qui sont
-- en congé aujourd'hui. Pour rappel, la end_date est incluse dans le congé, l'employé ne
-- revient que le lendemain.

SELECT 
    id,
    first_name,
    last_name,
    Team.name
FROM Employee 
JOIN Leave ON Employee.id = Leave.employee_id
LEFT JOIN Team ON Employee.team_id = Team.id
WHERE start_date <= CURRENT_DATE
AND end_date >= CURRENT_DATE;
