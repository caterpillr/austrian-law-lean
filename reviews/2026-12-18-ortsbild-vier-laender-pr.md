Gemini nicht verfügbar (Kontingent erschöpft); drei frische Claude-Subagenten prüften den Diff gegen `upstream/main`:
ein Review nach `.agents/skills/semantische-pruefung/SKILL.md`, ein Review nur der Lean-Aussagen, eine blinde
Nachrechnung der acht Fragen aus dem Gesetzestext (ohne Antworten und Modell).

# Gemeinsam gefundene Punkte zu den vier Ortsbild-Modulen

| Fund | Klasse | Erledigung |
|---|---|---|
| `SbgOBG/Strafen`, `Ortsbild/Vergleich`: „Ersatzfreiheitsstrafe von mindestens einer Woche“ liest sich als Mindeststrafe; das Gesetz sagt „bis zu“ | 1 | Docstrings und Befunde nennen das Höchstmaß; Satz umbenannt zu `ersatz_hoechstgrenze_mindestens_eine`; `ersatzWochen` als Höchstmaß beschrieben. |
| „verweisen auf das VStG“ (Tirol, Steiermark, Kärnten) ist unbelegt, die Gesetze schweigen | 2 | Formulierungen in `Ortsbild/Vergleich`, den Köpfen der drei Module und in `Fragen/Ortsbild`: „sagt dazu nichts; VStG nicht gelesen, nicht modelliert“. |
| `StmkOBG/Strafen`: Zitat „in Bescheiden enthaltene Anordnungen“ nicht wörtlich | 2 | Zitat auf den Wortlaut „in Bescheiden und Erkenntnissen enthaltene Anordnungen“ gebracht (`tools/zitate.py` OK). |
| `StmkOBG/Strafen`: § 18 Abs 3 (Geldstrafen fließen der Gemeinde zu) weder modelliert noch genannt | 4 | Unter „Nicht modelliert“ aufgenommen. |
| Sätze `tirolHoechststrafe_einheitlich`, `tirolErsatz_nicht_geregelt` u. ä. entfalten nur Definitionen | 3 | Bekannt und im Modul als Aussage über die Strafdrohung dargestellt; sie stehen nicht als Schlüsselsatz in der Befunde-Seite, die Frage nennt das Entfalten nicht als Befund. Keine Änderung. |
| Kärnten Übergangsbestimmung: „lit. b (Plakatständer)“ gegen lit. i im Modell | 4 | Ist im Dateikopf als Übergangsbestimmung zu LGBl. 11/2014 genannt, nicht modelliert; vermutlich ältere Nummerierung, nicht belegt. Keine Änderung. |

Ohne Fund: Beträge und Gruppen (40 000; 5 000/10 000/25 000 mit 1/2/5 Wochen; 7 267 und 727; 5 500), Zuordnung der Buchstaben
lit. a bis i (Kärnten) und a bis g (Tirol), Vergleichssätze, alle acht Fragen (blinde Nachrechnung stimmt in allen acht Antworten überein).

Die ebenfalls geprüften Module zu Gemeinde-Vertragsbedienstetengesetzen und Gemeindewahlordnungen sind nicht Teil dieses Beitrags.
