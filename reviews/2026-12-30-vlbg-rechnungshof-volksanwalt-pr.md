# Review: Vorarlberg Landes-Rechnungshof §§ 5, 5a und Landesvolksanwalt § 3 Abs 2

Keine Rechtsauskunft. Geprüft gegen LVB40043825, LVB40043826, LVB40041555; kein RIS-Abruf, kein Build.

## Klasse 1 (Ergebnis)

1. **`VlbgLRH.Berichte.veroeffentlichungMindestens`, Frage `frage_lrh_veroeffentlichung`.** Der Text verlangt, den Bericht „nach der
   Übermittlung an den Landtag … mindestens sechs Monate“ zu veröffentlichen: sechs Monate Veröffentlichung, die erst nach der
   Übermittlung beginnt. Das Modell zählt ab der Übermittlung und gibt `ja`. Gegenbeispiel: Übermittlung 31. 8. 2026, online erst ab
   10. 9. 2026, Entfernung 1. 3. 2027: Modell und Frage sagen „Ja“, der Bericht war aber keine sechs Monate online. Vorschlag: Eingabe
   ist der Beginn der Veröffentlichung (oder `ja` nur unter der genannten Annahme „am Tag der Übermittlung online“, auch in Frage und Befund).
2. **Höchstfristen fest verschoben** (`empfehlungsfrist`, `gemeindeBehandlung`, `rechtstraegerBericht`; „längstens“, „spätestens
   innerhalb“). AGENTS.md 3.2: Höchstfristen werden nicht still verschoben; ohne Anordnung offene Lesart, dazwischen `offen`. Zugang
   2. 3. 2026, Entsprechen 4. 5. 2026: Modell `ja`, ohne Verschiebung (im Kopf selbst als Gegenlesart genannt; § 3 Abs 6 verweist nicht
   auf § 33 AVG) verspätet. Ebenso `gemeindeBehandlung` 1. 6. / 3. 8. 2026. Kein Satz zeigt den Unterschied. Vorschlag:
   `Fristende.rechtzeitigMitOderOhneVerschiebung` (Sa/So = `offen`), Fragen, Beispiele und Befund anpassen.

## Klasse 3

3. **Frage `frage_lvb_empfehlung_zwei_monate`:** „Bis wann muss das Organ den Empfehlungen entsprechen?“ Der Text lässt neben dem
   Entsprechen die schriftliche Begründung, warum nicht, zu und verlangt „möglichst rasch“. Die Antwort nennt beides nicht.
4. **`rechtstraegerBericht`:** `empfehlungen = .nein` steht fest, die Antwort ist trotzdem `offen` (die Pflicht besteht dann nicht);
   „feststehend schlägt offen“ verlangt einen eigenen Ausgang. Im Docstring ausgewiesen.

## Geprüft ohne Fund

Zwei-Tage-Grenze (4. 5. → 6. 5.), Antrag nach Art 67a, Empfänger der Zwölf-Monats-Berichte (Landtag bzw. Landes-Rechnungshof),
10. 3. 2027, Monatsklemme 28. 2. 2027, Stichtage, Zitate „…“ (nur Großschreibung bei „nach der Übermittlung“).
Von den „no effect“-Zeilen des Prüfblatts nachgelesen: LRH §§ 9, 10 (keine Frist).

## Erledigung

- Veröffentlichung: die sechs Monate laufen ab dem Beginn der Veröffentlichung
- Höchstfristen: nicht mehr still verschoben, dazwischen `offen`; Beispiele und Frage angepasst
- Frage zum Landesvolksanwalt nennt die Alternative und „möglichst rasch“
- `rechtstraegerBericht .nein` bleibt `offen` (im Docstring ausgewiesen)
