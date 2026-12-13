Gemini nicht verfügbar (Kontingent erschöpft); Review durch einen Claude-Subagenten.

# Review KatFG 1996: Verteilung, Einsatzkraefte, Landesmittel, Fragen

Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`: Zahlen, Grenzen und Zitate gegen die Normtexte (§§ 2, 3, 3a, 5, 5a, 5b, 7), Sätze gegen Docstrings, Lesarten, Rechtsprechungszuschreibung, Fragen. Keine Funde der Klasse 1 oder 2. Alle Zahlen, Grenzen (480 Minuten, mehr als 100 Personen, 60 vH, Stichtage 1. 4. 2002 und 1. 1. 2005) und Rechenbeispiele stimmen; die Rechtssatztexte lagen dem Prüfer nicht vor (nicht prüfbar).

## Funde

| Nr | Klasse | Fund | Erledigung |
|---|---|---|---|
| F1 | 3 | `Verteilung.anerkennung`: Orkan steht in der Liste von Z 1, aber nicht im Versicherbarkeitssatz („Stürme“); Orkan und Sturm werden verschieden behandelt, ohne Lesart | `inVersicherbarkeitsSatz` zählt den Orkan als Sturm, im Kopf als Lesart 4 genannt, Beispiele für Orkan ergänzt |
| F2 | 3 | `Landesmittel.fondsquelle`: Zeitbezug (§ 7 Abs 2g: ab 1. 1. 2008; § 5b ab 2022) fehlt | Eintrag unter „Nicht modelliert“, Hinweis am Konstruktor `keineFondsmittel` |
| F3 | 3 | `zuschussMitNachweis`: Tatfrage und Wertung in einer `Wertung` | unter „Nicht modelliert“ ausdrücklich genannt (`nein` kann beides bedeuten); nicht umgebaut, da der Nachweis hier nur ein Parameter ist |
| F4 | 3 | Fragen schreiben VwGH 2006/17/0381 den fehlenden Anspruch zu | als Anwendung gekennzeichnet, Rechtssatz betrifft das HWG 2005 |
| F5 | 4 | falscher Name `hagel_versicherbar_nein_anerkennen`; Befund ohne Annahme „Kultur“; Lesart 3 zu weit | Name, Annahme und Satz korrigiert |
| F6 | 4 | Formulierung „nie mehr als verteilt wird“ | umformuliert |
| F7 | 4 | Mittel unter Vorwegabzug als 0 | als Lesart 2 deklariert; Alternative (Offen-Ausgang) im Befund genannt, keine Änderung |
| F8 | 4 | Division durch 0, Jahre bei § 5b und § 5 Abs 2a | Kommentar zu `zuschussVolkszahl`, Eintrag unter „Nicht modelliert“ |
| F9 | 4 | „geht an den Bundeshaushalt“ über Wortlaut | auf „ist nach § 48 Abs 1 BHG 2013 zu verwenden“ geändert |
| F10 | 4 | `beispiel_kuerzung` zweite Konjunktion nicht beschrieben | Docstring ergänzt |
| F11 | 4 | Annahmen in Fragen | in Fragen ergänzt (Bergrettung, 60 vH, Landesstraßen) |
| F12 | – | Integration fehlt | wird im letzten Commit nachgeholt |

## Erledigung

Siehe Spalte „Erledigung“.
