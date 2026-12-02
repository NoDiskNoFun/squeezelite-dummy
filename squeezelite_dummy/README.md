# Squeezelite Dummy

Ein Squeezelite-Player ohne Tonausgabe (`-o null`). Er dient in Music Assistant
als „Parkplatz“, auf den man eine Queue verschieben kann, ohne dass etwas zu hören ist.

Optionen:
- `player_name`: Name des Players in Music Assistant
- `player_mac`: feste MAC-Adresse, damit MA den Player nach Neustarts wiedererkennt
- `server`: optional IP des MA-Servers (leer = automatische Suche; bei MA als App klappt auch `127.0.0.1`)
