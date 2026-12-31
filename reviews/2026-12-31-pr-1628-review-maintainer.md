# Review PR #1628 (nur gelesen, nichts gebaut)

Keine Rechtsauskunft, inoffizielle Prüfung.

**Funde: K1: 0 · K2: 4 · K3: 5 · K4: 6**

**Vor dem Merge zu beheben:** K3-1 (Werkzeug meldet 19 Fehler), K2-1, K2-2, K2-3, K3-2 (51 offene Sätze unter `--streng`), K3-3 (Fehlerseite).
Empfohlen vor dem Merge: K2-4, K3-4, K3-5.

## K1 (falsches Rechtsergebnis)

Keine gefunden.

## K2 (unredlicher Typ, Umkehrschluss, Widerspruch)

### K2-1 Kärnten: zwei Module beantworten die Zulassung zum Anwärterlehrgang verschieden
`AustrianLawLean/KtnSSchV/Ausbildung.lean:160` (`zulassungAnwaerter`) gegen `AustrianLawLean/KtnSSchG/Ausbildung.lean:61` (`zulassungLehrgang`).

- § 9 Abs 2 K-SSchG: „Zu einem Ausbildungslehrgang nach Abs. 1 sind Personen zuzulassen, die das 15. Lebensjahr vollendet haben, die Staatsbürgerschaft eines Mitgliedstaates der Europäischen Union besitzen und jene Fertigkeiten im Schilauf haben …“
- § 1 Abs 3 K-SSchV: „nur Personen zuzulassen“, zusätzlich Deutschkenntnisse, Gebühr, Verlässlichkeit, und EWR statt EU.

Eine EU-Bürgerin mit 15 und Fertigkeiten, aber ohne bezahlte Gebühr, bekommt im Gesetzesmodul `ja`, im Verordnungsmodul `nein`. Eine Person aus einem EWR-Staat außerhalb der EU umgekehrt. Kein Spannungseintrag, keine Abstimmung. § 9 Abs 3 (16 Jahre für die Abschlussprüfung) wird im neuen Modul und in den Fragen nicht erwähnt.
**Vorschlag:** Spannung EU/EWR und „sind zuzulassen“ / „nur“ dokumentieren, ein Modul auf das andere aufsetzen, Hinweis auf die Prüfung ab 16.

### K2-2 `ja` aus bloß notwendigen Voraussetzungen
`AustrianLawLean/WrUnterweisung/Lehrberechtigung.lean:194, 202, 207` (`zulassungDiplom`, `zulassungLandes`, `zulassungFuehrer`); ebenso `KtnSSchV/Ausbildung.lean:160–172`.

§ 11 Abs 1 (Wien): „dürfen nur Personen zugelassen werden, die …“. Daraus folgt `nein`, wenn etwas fehlt, aber kein `ja` (kein Anspruch).
**Vorschlag:** bei erfüllten Voraussetzungen `offen` bzw. ein eigener Wert „Voraussetzungen erfüllt“. Für Kärnten `ja` nur dort, wo das K-SSchG „sind zuzulassen“ sagt (für LS1, LS2, Snowboard nicht geprüft); die Frage `Fragen/SchilehrerSport.lean:25` entsprechend begründen.

### K2-3 RPflG: zwei Module widersprechen einander beim Mahnverfahren außerhalb der Bedingung
`AustrianLawLean/RPflG/Exekution.lean:161–171` liefert `.richter`; `AustrianLawLean/RPflG/Verlassenschaft.lean:138` (`zustaendigGemeinsam`) liefert für denselben Fall `.offen` (Beispiel Zeile 145).

Haltbar ist `richter`: § 17 Abs 1 weist in Zivilprozesssachen „ausschließlich die Geschäfte nach § 16 Abs. 1“ zu, § 1 überträgt nur bestimmte Geschäfte, § 16 Abs 1 Z 1 lit a reicht nur „bis die Anordnung einer Tagsatzung erforderlich wird“.
**Vorschlag:** altes Modul angleichen oder dort ausdrücklich sagen, dass `offen` nur das Teilergebnis aus § 16 ist und § 17 (bzw. die übrigen Zuweisungen) den Rest entscheiden.

### K2-4 Salzburg: unter 8 Schülern wird `integrativ` aus einer „jedenfalls ab“-Regel gefolgert
`AustrianLawLean/SbgSchOAG/Ganztag.lean:232–234`.

§ 24 Abs 2 und 3 sagen „jedenfalls ab einer Schülerzahl von acht“ (hinreichend, nicht notwendig) und „Bei einer zu geringen Schülerzahl“ integrativ, ohne die Zahl zu nennen. Die Lesart ist im Modul offengelegt, das Ergebnis ist trotzdem ein Umkehrschluss.
**Vorschlag:** unter 8 `offen` („keine Pflicht aus der Achterregel“).

## K3 (fehlende Prüfung / Lücke)

### K3-1 `python3 tools/stellen.py` meldet 19 Fehler (auf `main`: 0)
Alle in `AustrianLawLean/SbgPatEG/Entschaedigung.lean` (ab Zeile 88). Ursache: die neue Datei `stand/Wr-UnterwG-20000195.json` hat dieselbe Gesetzesnummer 20000195 wie das Salzburger Patientenentschädigungsgesetz; `20000195/p2`, `p3`, `p11`, `p13` sind jetzt mehrdeutig.
**Vorschlag:** im Salzburger Modul die Schlüssel mit Dokumentnummer schreiben (AGENTS.md, „Stellen-Schlüssel“), z. B. `20000195/p13@LSB40021763/…`, `p2@LSB40018538`, `p3@LSB40018539`, `p11@LSB40003964`; danach `stellen.py` erneut.

Die weiteren mehrfach verwendeten Nummern (20000696, 20000878, 20001057) lösen derzeit keine Fehler aus.

### K3-2 `stellen.py --streng` über die geänderten Module: 51 nicht zugeordnete Sätze
256/256 Absätze, 634/685 Sätze. Betroffen u. a.:
- SbgSchOAG: Errichtung § 28c Abs 5 Z 3/4, § 46 Abs 2 Satz 1; Ganztag § 14 Abs 3 Satz 1, § 24 Abs 2 Satz 3, Abs 3 Satz 3/4, § 27 Abs 2 Satz 1/2, Abs 4 Satz 5/6, Abs 7 Satz 1; Sachaufwand § 37 Abs 2
- RPflG: § 17 Abs 2 Satz 1, § 25 Abs 1 Satz 1, § 28 Abs 1 Satz 3, § 39 Abs 1 Satz 2–4, § 41 Abs 2 Satz 1
- WeinG: § 12 Abs 6 Satz 1, Abs 9 Satz 1, 3, 4, 5; § 25 Abs 12 Satz 1, 2; § 57 Abs 4 Satz 3

**Vorschlag:** je Satz `@key` oder `@nicht-modelliert` mit tragendem Grund.

### K3-3 Fehlerseite zu § 61 Abs 3 Z 2 WeinG fehlt
Der Verweisfehler ist bestätigt. Entwurf unten.

### K3-4 WeinG Lese: „für Prädikatswein“ ist stillschweigende Annahme
`AustrianLawLean/WeinG/Lese.lean`, `absichtsmeldung`, `vollernterMeldung`, `vorfuehrung` (ab Zeile 96). § 12 Abs 3: „Wer Trauben erzeugt, aus denen Prädikatswein gewonnen werden soll“. Keine Funktion hat diese Eingabe, unter „Annahmen“ steht sie nicht. Wer gewöhnlichen Qualitätswein liest, bekommt `.nichtFristgerecht` statt `.keinePflicht`.
**Vorschlag:** Eingabe `praedikatGeplant` ergänzen.

### K3-5 Übersichtsseiten: fehlende Alltagszeilen
1. Aufbewahrung: Wien, Pflanzenschutz-Aufzeichnungen mindestens 3 Jahre (§ 5 Abs 2 Wr. PSMG); Unterlagen 7 Jahre (§ 10b Abs 3).
2. Aufbewahrung: Salzburg, Spritzaufzeichnungen mindestens 3 Jahre (§ 3a Abs 1 Sbg. PflSchMG 2014 mit Art 67 VO 1107/2009).
3. Meldepflichten, „Weinbau“: Prädikatswein-Absicht am Lesetag bis 9 Uhr an die Gemeinde (§ 12 Abs 3 WeinG).
4. Meldepflichten, „Weinbau“: Vollernterlese mit Beginn vor 9 Uhr am Vortag bis 19 Uhr an die Bundeskellereiinspektion (§ 12 Abs 4).
5. Altersgrenzen: Kärnten, Schilehrer-Anwärter 15, Abschlussprüfung 16 (§ 9 K-SSchG, § 1 K-SSchV); Wien, Ausbildung 16 bzw. 20 (§§ 11, 15 ff.).

## K4 (Text)

1. `AustrianLawLean/WrPSMG/Massnahmen.lean:34`: „Wiener Pflanzenschutzmittelgesetz“ ist ein Titel, kein Zitat; `zitate.py` meldet „nicht gefunden“. Mit ‚…‘ schreiben.
2. `AustrianLawLean/SbgPSMG/Aufzeichnungen.lean:87`: `sbg_2026_keine_umwandlung` endet `.ja` (Hinweis von `hinweise.py`); umbenennen.
3. `AustrianLawLean/WrUnterweisung/Lehrberechtigung.lean:11–13`: Kopf nennt §§ 20, 21 als nur eingeschränkt modelliert, „Fassung:“ hat § 21 nicht.
4. `site/beitraege/befunde/SbgSchOAG.md`: „Die Tagesbetreuung ist ab 15 Anmeldungen einzurichten“ lässt „an mindestens drei Tagen“ weg; dasselbe bei `Fragen/SalzburgPflichtschulen.lean:28` (12 Kinder). Bedingung nennen.
5. `site/beitraege/befunde/APneu.md:108`: „lässt das Modell offen“ spricht über das Modell. Besser: „Seit die Bestimmung nur mehr die Einreichung regelt, ist unklar, ob eine frühe Abgabe noch strafbar ist (§ 61 Abs 3 Z 2 Weingesetz 2009).“
6. Fragen ausdünnen: nur für Behörden oder Gerichtspersonal sind `RechtspflegerAusbildung.lean:39, 46, 53` (Abwesenheit, versäumte Stunden, eine Stimme) und `SalzburgPflichtschulen.lean:59, 66` (Cluster, Teilung); diese streichen. Nützlich sind die Fragen zu Helm, Alter, Meldefristen, Pflanzenschutz-Bescheinigung, Tagesbetreuung, Zulassung und Pfändung.

## Entwurf Fehlerseite `site/fehler/weing-61-abs-3-z-2-verweis-11-abs-3.md`

```markdown
---
titel: Weingesetz § 61 Abs 3 Z 2 bestraft eine Abgabe, die § 11 Abs 3 nicht mehr verbietet
bestimmung: § 61 Abs 3 Z 2 und § 11 Abs 3 Weingesetz 2009
art: veralteter Verweis
issue: keines
modul: AustrianLawLean/WeinG/Strafen.lean
kurz: Die Strafbestimmung nennt ein Abgabedatum in § 11 Abs 3; dort steht seit 14. Juni 2016 nur noch, ab wann zur Prüfnummer eingereicht werden darf.
---

## Wortlaut vorher und nachher

§ 11 Abs 3 bis 13. Juni 2016 (`NOR40125923`):

> In Flaschen abgefüllte Spätlesen dürfen nicht vor dem 1. Jänner, in Flaschen abgefüllte sonstige Prädikatsweine nicht vor dem 1. Mai des auf die Ernte folgenden Jahres an den Verbraucher abgegeben werden.

§ 11 Abs 3 heute (`NOR40181266`):

> Spätlesen und Auslesen dürfen nicht vor dem 1. Jänner, sonstige Prädikatsweine nicht vor dem 1. April des auf die Ernte folgenden Jahres zur Erlangung der staatlichen Prüfnummer eingereicht werden.

§ 61 Abs 3 Z 2 heute (`NOR40181281`) bestraft weiterhin, wer „Prädikatswein entgegen § 11 Abs. 3 vor dem dort genannten Zeitpunkt an den Verbraucher abgibt“.

## Was ungereimt ist

§ 11 Abs 3 regelt heute die Einreichung, nicht mehr die Abgabe. Ob eine frühe Abgabe noch „entgegen § 11 Abs. 3“ geschieht, ist offen. Unberührt bleibt, dass Prädikatswein für den Verkauf eine Prüfnummer braucht (§ 10 Abs 3).

## Aussage der Materialien

Nicht geprüft.

## Was das Modell tut

Vor dem in § 11 Abs 3 genannten Tag antwortet es `offen`, ab diesem Tag `nein`.
```

Vor dem Übernehmen: Materialien zur Novelle 2016 ansehen und die Dokumentnummer der Strafbestimmung gegenlesen.

## Wortvergleich (eigene Stichprobe)

| Funktion bzw. Gruppe | Stelle | Ergebnis |
|---|---|---|
| Qualitätsstufen | WeinG §§ 9, 10 Abs 1, 5, 11 Abs 1–3 | stimmt (Grade, Alkohol, Säure, Zucker, flüchtige Säure, Einreichtermine) |
| Lese | § 12 Abs 3–6, 9 | Zeiten stimmen; Eingabe Prädikatswein fehlt (K3-4) |
| Prüfnummer | § 25 Abs 4, 7, 9, 10, 12 | stimmt |
| Strafen WeinG | §§ 57, 61 Abs 1–5 | Beträge stimmen; § 61 Abs 3 Z 2 Verweisfehler bestätigt |
| Wien Unterweisung | §§ 1–3, 10–18, 20, 24 | stimmt; Zulassung siehe K2-2 |
| Stmk Sport | §§ 3, 12 | stimmt |
| K-SSchV | §§ 1, 10, 19, 20, 22 | stimmt; Verhältnis zum K-SSchG siehe K2-1 |
| Wien Pflanzenschutz | §§ 5 Abs 2, 9e, 10c–10e | stimmt |
| Sbg Pflanzenschutz | §§ 3a, 6 | stimmt |
| RPflG | §§ 16, 17, 23–28, 31–42 | stimmt; Widerspruch K2-3. § 25a Abs 2 „dreimonatige“ als mindestens drei Monate (offengelegt) |
| Sbg SchOAG | §§ 21 Abs 4, 28c, 37, 41, 42, 46 | stimmt; Ganztag siehe K2-4 |
| Tir GlBG | §§ 39, 57, 58, 77, 78 | stimmt |

EU-Recht: VO (EU) 2025/2203 erlaubt, Aufzeichnungen über Anwendungen vor dem 1. 1. 2027 nicht umzuwandeln; die Module widersprechen dem nicht.

Sechs Punkte aus den mitgelieferten Reviews stichprobenweise im Code nachgesehen: alle behoben.
`stand/`: keine Norm verloren, keine „bekannt“-Einträge, RIS-Indizes gegenüber `main` unverändert.
Werkzeuge: `vorpruefung.py` 8 Übersichts-Hinweise; `hinweise.py` 0 Fehler, 1 Hinweis; `zitate.py --offline` 1 nicht gefunden (K4-1), 44 Dokumente ohne Zwischenspeicher; `verify/kernlogik.py` 0 harte Verstöße, 16 Warnungen; Doppelsatz-Prüfung ohne Ausgabe.

## Nicht geprüft

- Kein Bau, keine Mutation, kein Gate.
- VO (EU) 1308/2013, 2019/33, 2019/934; Weinbezeichnungs-, Formular-, Prüfnummern- und DAC-Verordnungen. Ob eine davon Grenzen ändert, ist offen.
- K-SSchG außer §§ 9, 9a; Pflanzenschutz-Verordnungen der Länder, PMG 2011, Pflanzenschutzmittelverordnung.
- SchOG-Grundsatzbestimmungen §§ 8d, 8e, 14a; Tir § 75 nur überflogen.
- Rechtsprechung nicht neu abgefragt; angekündigte Fassungen ab 1. 1. 2027 nicht gesucht.
- Helmpflicht anderer Länder; Strafbestimmungen des Stmk Sportgesetzes im Volltext.
