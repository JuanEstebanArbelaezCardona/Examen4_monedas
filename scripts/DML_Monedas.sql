INSERT INTO moneda (Id, Moneda, Sigla, Simbolo, Emisor)
VALUES 
    (1, 'Dólar Estadounidense', 'USD', '$', 'Federal Reserve'),
    (2, 'Euro', 'EUR', '€', 'European Central Bank'),
    (3, 'Peso Colombiano', 'COP', '$', 'Banco de la República'),
    (4, 'Libra Esterlina', 'GBP', '£', 'Bank of England')
ON CONFLICT (Id) DO NOTHING;

INSERT INTO cambiomoneda (IdMoneda, Fecha, Cambio)
SELECT 
    m.Id, 
    serie.fecha, 
    (3900 + RANDOM() * 300)
FROM 
    moneda m
CROSS JOIN 
    generate_series(
        CURRENT_DATE - INTERVAL '2 months', 
        CURRENT_DATE, 
        '1 day'::interval
    ) AS serie(fecha)
WHERE m.Id IN (1, 2, 3, 4)
ON CONFLICT (IdMoneda, Fecha) 
DO UPDATE SET Cambio = EXCLUDED.Cambio;

-- ver resultados --


SELECT * FROM cambiomoneda ORDER BY Fecha DESC;