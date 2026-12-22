# Maintainer-Review PR #1242: Allaussagen zu Jahresfristen, VwGG, StGB, VOG, B-VG (22. 12. 2026)

## Kurzfassung

13 Befunde aus dem Review des Branches, alle am Normtext oder Code geprüft, alle getragen. Geänderte veröffentlichte
Ergebnisse (je eine Zeile in `CORRECTIONS.md`): § 10 VOG (Psychotherapiekosten ohne Frist, verspäteter Antrag,
Übergangsrecht) und Art 148g Abs 2 B-VG (unmögliche Eingaben). Die übrigen Befunde betreffen Text, Zuordnung und
Annahmen. Gelesen: § 10, § 16, §§ 1, 2, 4, 4a VOG, Art 148g B-VG, § 49 Abs 3 VwGG, §§ 1, 61 StGB.

## Erledigung je Befund

1. **`stellen.py` rot (VOG):** Gesetzesnummer `10008273` in der Zeile „Fassung“ beider VOG-Antragsmodule; `@key` für
   Abs 1 Satz 1, 2, 4 und Abs 1a Satz 1, 2 an den Definitionen, `@nicht-modelliert` für Abs 1 Satz 3, Abs 2, 3 und 4.
2. **Heilfürsorge ohne Ausnahme des Satz 4:** `Antrag.kostenNach4Abs5` und `fristfrei`; Beginn mit dem Monat der
   Voraussetzungen. Frage mit der Ausnahme im zweiten Satz und zweitem Konjunkt.
3. **Satz 4 der Krisenintervention zugeordnet:** berichtigt (§ 4a ist die Krisenintervention, § 4 Abs 5 die
   Psychotherapie) in `VOG/Antrag`, `VOG/AntragAllaussagen`, `VOG/Leistungen`, `Faelle/Konzertueberfall`, `site/befunde.md`.
4. **Beginn vor den Voraussetzungen:** verspätet nun `max (Antrag + 1) Voraussetzungen` (Lesart: Satz 2 verschiebt den
   Beginn, ersetzt die Voraussetzungen nicht). Allsatz `nie_vor_voraussetzungen` für jede Eingabe; das Gegenbeispiel
   `spaeter_antrag_kann_frueher_beginnen` und sein Befund entfallen.
5. **Übergangsrecht § 16 Abs 22:** neues Feld `Antrag.tattag`, neuer Ausgang `Beginn.vorfassung` für Handlungen vor dem
   1. 1. 2020 (außer § 4 Abs 5 und Abs 1a, die Satz 2 nicht beschränkt: Lesart). Grenztag beidseitig
   (`beispiele_uebergang`, `vorfassung_gdw`). Die frühere Fassung liegt nicht vor und wurde nicht gelesen. § 1 Abs 9 ist
   in `VOG/Anspruch` nicht modelliert und bleibt unverändert.
6. **Unmögliche Eingaben Hauptausschuss:** `gesamtvorschlagBeschlussfaehig` verlangt `0 < n` und `anwesend ≤ n`;
   Sätze angepasst (`beschlussfaehig_unmoeglich`).
7. **Korruption ohne zeitlichen Vorbehalt:** Vorbehalt (geltende Fassung, §§ 1, 61 StGB) in Modulkopf, Fragen und Befund.
8. **Fahrtkosten Inland/notwendig:** als Annahme im Docstring und im Modulkopf; Ergebnis unverändert.
9. **`weitesteEntfernung` und Satz 4:** `@key p49/abs6/satz4` entfernt, als `@nicht-modelliert` geführt.
10. **Kopf `Grundlagen/DatumJahre`:** Verweise auf die zwei neuen Module (nur Kommentar).
11. **Befund weiter als der Satz:** die vier Voraussetzungen des § 304 genannt.
12. **Entfaltungen in Modultabellen:** `strafeZulaessig_gdw`, `indiz_monoton`, `beschlussfaehig_gdw` aus den Tabellen
    genommen; `beschlussfaehig_gdw` als Entfaltung ausgewiesen.
13. **Fragen ohne „Nein“ am Anfang:** ergänzt.

## Offen

* Die Fassungen des § 10 Abs 1 VOG vor 2020 sind nicht geholt.

## Gate

Volles Gate am 22. 12. 2026 auf a1dafa5a (main bis 22480835): alle 18 Prüfungen grün, darunter 31 Negativkontrollen; 1454 s. Der Kopf von `Grundlagen/DatumJahreUntergrenze` ist im geprüften Stand berichtigt.
