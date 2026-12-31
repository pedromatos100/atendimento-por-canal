-- Dados fictícios. Consulta independente, compatível com SQLite.
WITH dados(mes,total,digital,telefone,presencial) AS (
    VALUES (1,820,295,230,295),
           (2,1060,445,297,318),
           (3,940,442,263,235),
           (4,1320,673,370,277),
           (5,970,534,272,164),
           (6,1180,696,330,154)
),
base AS (
    SELECT *, CASE WHEN mes <= 3 THEN 1 ELSE 2 END AS trimestre
    FROM dados
)
SELECT trimestre, ROUND(SUM(total),2) AS indicador
FROM base
GROUP BY trimestre
ORDER BY trimestre;
