INSERT INTO cities (name, state)
VALUES
    ('Jabalpur', 'Madhya Pradesh'),
    ('Indore', 'Madhya Pradesh'),
    ('Bhopal', 'Madhya Pradesh')
ON CONFLICT DO NOTHING;