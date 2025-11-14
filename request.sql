-- Afficher l'id, first_name, last_name des employes qui n'ont pas d'equipe.
SELECT id, first_name, last_name from Employee where Employee.team_id IS NULL;


