# Review: Anerkennung ausländischer Ausbildungen (MusThG, SanG), Teil A

Von einem Agenten erstellt (unabhängige Gegenprüfung, 31. 12. 2026). Keine Rechtsauskunft.

Geprüft: `GesundheitsAnerkennung/Gemeinsam.lean`, `MusThG/Anerkennung.lean`, `SanG/Anerkennung.lean`, die geänderten
Zeilen in `MusThG/Berechtigung.lean` und `SanG/Berufsberechtigung.lean`. Grundlage: die bereitgestellten RIS-Texte,
zuerst Text und Signaturen, dann die Rümpfe. Nichts gebaut, keine eigenen RIS-Abfragen.

## Klasse 1 (falsches Ergebnis)

1. **`MusThG.Anerkennung.lehrgangTaetigkeit`: fehlende Aufzeichnungen machen die Tätigkeit zu „nein“.**
   § 14b Abs 4 beschränkt die Tätigkeiten nur auf den unmittelbaren Zusammenhang. Die Aufzeichnungen sind eine
   eigene Pflicht ohne genannte Rechtsfolge für die Zulässigkeit, und vorzulegen sind sie erst **nach Abschluss** des
   Lehrgangs. Gegenbeispiel: während des Lehrgangs, `.ja true true false` ergibt `some .nein`.
   Vorschlag: trennen wie in `PsychThG.Anerkennung` (`taetigkeitImLehrgang`, `aufzeichnungenGenuegen`).

## Klasse 2 (irreführend)

2. **`GesundheitsAnerkennung.neueNachweise` (Docstring): „bei Änderungen zur Staatsangehörigkeit und zum Wohnsitz“.**
   Für § 14a Abs 5 MusThG falsch: Z 1 und 5 sind Staatsangehörigkeit und die Bescheinigung, dass die Berufsausübung
   nicht untersagt wurde; der Wohnsitz ist Z 6. Für § 18 Abs 11 SanG (Abs 9 Z 5 = Wohnsitz) stimmt der Satz.
3. **`SanG.Anerkennung.gesundheitsnachweis_drei_monate` (Docstring): „am 5. 4. 2027 … noch zulässig“.** Der Satz
   beweist für den 5. 4. `some .offen`. „noch zulässig“ und „die Verschiebung bleibt offen“ widersprechen sich.

## Klasse 3 (klein)

4. `GesundheitsAnerkennung.einzustellen` / `verfahrenEinzustellen`: Ein Fortsetzungsantrag vor dem Aussetzungsantrag
   ist unmöglich, ergibt aber `.nein`; `neueNachweise` fängt dieselbe Eingabe mit `none` ab.
5. `MusThG/Anerkennung.lean`: § 14 Abs 2 (Gleichstellung der übrigen Staatsangehörigen) hat weder `@key` noch
   `@nicht-modelliert`. `tools/stellen.py` prüft diese Module noch nicht (Dokumentnummern fehlen im Stand) und
   dürfte das nach der Integration melden.
6. `@key` weiter als das Modell: § 14 Abs 1 steht nur an `wahlrecht` (die Anerkennung selbst und ihre
   Voraussetzungen fehlen); Abs 1b an `ausgleichVorgeschrieben`, obwohl der Kopf die Wesentlichkeit als Eingabe führt;
   § 14e Abs 2 und § 18a Abs 2 (Verweise, nichts davon gerechnet); § 14a Abs 5 / § 18 Abs 11 (Recht auf Aussetzung
   und Fortsetzung fehlt); § 14a Abs 6 (nur Satz 3).
7. `MusThG.Anerkennung.empfangsbestaetigungOffen`: Docstring „§ 14a Abs 3 Satz 1 und 2“; nur Satz 1 betrifft die
   Empfangsbestätigung, Satz 2 ist die Entscheidungsfrist.
8. `Gemeinsam.berechtigtNachAuflage`: „Die Berechtigung entsteht erst mit der Eintragung.“ steht als Zitat, ist aber
   eine Kürzung ohne Auslassungszeichen; § 14a Abs 6 MusThG sagt „erst mit Eintragung in die Musiktherapeutenliste“.
9. `SanG.Anerkennung.wahlBeimAntragsteller` ist eine Konstante; `wahlrecht_immer` entfaltet sie nur, ist nicht als
   ausgewiesen gekennzeichnet und steht trotzdem als Schlüsselsatz in der Modultabelle (AGENTS.md, Kernlogik-Regeln).
10. Prüfblatt: „screened by a text search for references“ verschweigt zwei Verweise auf modellierte Paragraphen
    (§ 52 SanG auf § 18, § 15a MusThG auf §§ 14, 14a). Am Ergebnis ändern sie nichts.

Außerhalb des Auftrags gesehen: `Fragen.GesundheitsAnerkennung.frage_musiktherapie_wahl` nennt § 14a MusThG; das
Wahlrecht steht in § 14 Abs 1a.

## Geprüft ohne Befund

- Grenzen: 36 Monate (Drittlanddiplom), 36 Monate Lehrgang, 12 Monate (§ 14 Abs 2a), Niveau c bis e, höchstens
  zwei Wiederholungen, „länger als sechs Monate“, zwei Jahre, 1 und 4 Monate, 3 Tage (Wochenende), Frühjahr 2020
  (`offen`). Beginn 1. 1. 2025 / 18. 1. 2016 (MusThG § 39 Abs 3 und 6) und 18. 1. 2016 (SanG § 64 Abs 5);
  25. 3. 2021 für § 18a nur nach der Fassungsliste.
- Die übrigen Zitate in den Köpfen der beiden Gesetzesmodule stimmen mit dem Text überein.
- Die zwei geänderten „nicht modelliert“-Zeilen sind richtig.
- Drei nicht modellierte Stellen nachgelesen: § 15a MusThG (vorübergehende Lehre ohne Anerkennung), § 20 MusThG
  (Anmeldung zur Liste, Altersgrenze der Nachweise erst dort, Sprache) und § 52 SanG (Schweiz; § 18 Abs 1 nennt sie
  schon). Keine ändert ein Ergebnis der modellierten Funktionen.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | behoben: `lehrgangTaetigkeit` (nur der unmittelbare Zusammenhang) und `lehrgangAufzeichnungenGenuegen` getrennt |
| 2 | behoben: Docstring von `neueNachweise` nennt keine einzelnen Nachweise mehr, die nicht für beide Gesetze stimmen |
| 3 | behoben: Docstring nennt `offen` für den 5. 4. |
| 4 | behoben: `einzustellen` gibt `none`, wenn der Fortsetzungsantrag vor dem Aussetzungsantrag liegt |
| 5 | behoben: § 14 Abs 2 im Kopf als nicht modelliert genannt |
| 6 | behoben: Schlüssel auf Sätze eingeschränkt, übrige Stellen als nicht modelliert geführt; `anerkennbar` bildet § 14 Abs 1 ab |
| 7 | behoben: nur Satz 1 |
| 8 | behoben: Docstring ohne verkürztes Zitat |
| 9 | behoben: als ausgewiesen gekennzeichnet, nicht mehr in der Modultabelle |
| 10 | behoben im Prüfbericht zur Abdeckung (§ 52 SanG, § 15a MusThG eigens geführt) |
| Zusatz | behoben: Fundstelle der Frage ist § 14 Abs 1a |
