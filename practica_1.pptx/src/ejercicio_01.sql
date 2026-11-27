-- Diapositiva 24. Puede ejecutarse varias veces sin borrar registros.
CREATE TABLE IF NOT EXISTS ParaiZooHuesped (
    IdHuesped INTEGER PRIMARY KEY,
    Animal TEXT NOT NULL,
    Nombre TEXT NOT NULL,
    Sexo TEXT NOT NULL CHECK (Sexo IN ('Macho', 'Hembra')),
    FechaNacimiento TEXT, -- ISO 8601; NULL cuando se desconoce
    Especie TEXT NOT NULL CHECK (Especie IN ('Carnivoro', 'Herbivoro')),
    FechaIncorporacion TEXT NOT NULL,
    PesoComidaDiariaKg REAL NOT NULL CHECK (PesoComidaDiariaKg >= 0),
    Jaula INTEGER NOT NULL,
    PesoLlegadaKg REAL NOT NULL CHECK (PesoLlegadaKg > 0),
    Castrado INTEGER CHECK (Castrado IN (0, 1))
);
