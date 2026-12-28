# Zweite Gegenprüfung: Oö. SHG, Kostenersatz zwischen Trägern und private Pflegeeinrichtungen (28. 12. 2026)

Unabhängige semantische Prüfung von `OoeSHG/Traegerersatz.lean`, `OoeSHG/Einrichtungen.lean` und `Fragen/OoeSozialhilfeTraeger.lean`: erst
Gesetzestext, Fragen und Signaturen, dann das Modell; das frühere Review erst am Schluss. Die fünf Fragen gehen nach eigener Rechnung so aus wie
im Modell. Die Ergebnisse zu den Funden 2 bis 5 und das Verhalten zu Fund 1 sind gegen die gebauten `.olean` mit `#eval` nachgestellt.
Keine Rechtsauskunft.

Selbst gerechnet (stimmt mit dem Modell überein): Anzeige zu Hilfe ab 2. 1. 2026 bis 2. 7. 2026; bei Anzeige am 12. 10. 2026 keine Jännerkosten;
Einlangen 15. 1. 2026: Schweigen gilt ab 16. 7. als Anerkennung, Antrag nach § 44 Abs 1 bis 15. 9.; Aufnahme zum 1. 3. 2027: Meldung bis 4. 1.;
Einstellung zum 1. 6. 2027: bis 9. 3.; Kündigung zum 31. 12. 2026 bis 31. 8.; Bestehende Einrichtungen (Art IV Abs 3) bis 4. 1. 2021.

Kein Fund der Klasse 1.

## Funde

### Klasse 2

1. **`abs2_ohne_grund`: Der Docstring sagt das Gegenteil des Gesetzes** (`OoeSHG/Einrichtungen.lean`, Z. 196 bis 198). „Nach Abs 2 braucht die
   Untersagung einen der drei Gründe (…): **Erst wenn der Behebungsauftrag (Abs 1) nicht fristgemäß befolgt wird.**“ Nach § 64e Abs 2 Z 1 und 3 (und
   nach `darfUntersagen`) genügt schon der Betrieb ohne Meldung oder die Verweigerung der Kontrolle, ohne Auftrag:
   `darfUntersagen true false false ⟨2026,1,1⟩ = some true`. Vorschlag: den Teil ab „Erst wenn“ streichen.
2. **`fristGenuegt` zählt die Wochenfrist ab dem Datum des Ersuchens** (`Einrichtungen.lean`, Z. 301 bis 320). § 67 Abs 5 und 6 verlangen eine Frist
   von mindestens einer Woche, die dem Verpflichteten gesetzt wird; sie kann nicht laufen, bevor ihm das Ersuchen zugegangen ist. Beispiel: Schreiben
   vom 2. 3. 2026, Zugang am 5. 3., Ende 9. 3.: `fristGenuegt ⟨2026,3,2⟩ ⟨2026,3,9⟩ .ja = .ja`, tatsächlich bleiben vier Tage. Daran hängt die Strafe
   nach § 65 Abs 1 Z 1. Vorschlag: Parameter als Zugang benennen und im Docstring sagen (`ersuchen` → `zugang`).
3. **`feststellungsantragMoeglich` antwortet sicher aus einem angenommenen Fristbeginn** (`Traegerersatz.lean`, Z. 52 und 496 bis 501). § 44 Abs 2
   nennt keinen Beginn. Die Lesart „ab der Anerkennung“ ist genannt, liefert aber `.ja` und `.nein`, ohne Satz oder Beispiel zur Gegenlesart. Die
   Pflicht dauert nach § 41 Abs 2 fort, Kosten entstehen also auch lange nach der Anerkennung: anerkannt am 2. 3. 2026, Kosten erst im Juni
   abgerechnet (1. 7.): am 3. 7. sagt das Modell `.ja`, obwohl dieser Betrag erst zwei Tage verlangt ist. Vorschlag: den Fristbeginn als Eingabe
   führen (Fälligkeit oder Geltendmachung, Wahl beim Aufrufer mit Beleg) oder `.offen`, solange die Lesarten auseinandergehen.

### Klasse 3

4. **`kostenErsatzfaehig` sagt vor 1999 `.ja`** (`Traegerersatz.lean`, Z. 404 bis 416), entgegen dem Kopf (Z. 30 bis 32: Funktionen, die die
   Anzeige datieren, antworten vor dem ersten Tag mit `none` oder `offen`). `anzeigeRechtzeitig` gibt `.offen`, der Zweig
   `.offen => if spaet = .ja then .ja` macht daraus `.ja`: `kostenErsatzfaehig ⟨1998,6,1⟩ ⟨1998,7,1⟩ ⟨1998,6,15⟩ = .ja`. Vorschlag: eigene Sperre
   `if Datum.lt beginn giltAb42 then .offen`.
5. **`stand` gibt `.offen`, obwohl beide Lesarten Anerkennung ergeben** (Z. 451 bis 464). Anzeige eingelangt am 24. 6. 2026, ausdrücklich anerkannt
   am 28. 12. 2026 (zwischen dem Ende nach Art 5 EuFrÜb und dem nach § 33 AVG): `.offen`. Entweder ist die Anerkennung rechtzeitig oder der Anspruch
   galt schon als anerkannt. Vorschlag: `some (.anerkannt, .offen)` führt zu `.anerkannt` (oder `.giltAlsAnerkannt`).
6. **`berichtSpaetestens` liefert einen einzelnen Tag, auch wenn er frei ist** (`Einrichtungen.lean`, Z. 256 bis 261). Das eigene Beispiel
   4. 5. 2026 → 4. 5. 2031 ist ein Sonntag. Am Ende hängt eine Handlung; die Verschiebung wird weder gerechnet noch als offen ausgewiesen (anders
   als bei `bescheidInFrist` und `meldungRechtzeitig`). Vorschlag: im Docstring „rechnerischer Tag, Verschiebung offen“ und ein nicht freies oder
   ausdrücklich so bezeichnetes Beispiel.

### Klasse 4

7. `Einrichtungen.lean`, „Nicht modelliert“: § 64f Abs 8 bis 10 fehlen in der Aufzählung (nur als Tags geführt). Abs 10 (§ 63 Abs 3 bis 5 gelten
   sinngemäß) berührt `zuGenehmigen`: `musterProjekt` ergibt `.ja`, ohne dass diese Anforderungen Eingabe sind. Auch der Kopf nennt § 67 Abs 6
   nicht, obwohl `fristGenuegt` ihn trägt.
8. `Traegerersatz.lean`, Z. 61 und 62: Der Rechtssatz zu VwGH 2001/11/0011 sagt, verloren seien die Kosten, die »vor mehr als sechs Monaten vor der
   Anzeige erwachsen sind«. Das spricht für den Grenztag als ersatzfähig; das Modell lässt ihn offen, ohne diese Stelle zu nennen. Nur erwähnen oder
   als Argument der Gegenlesart anführen.

## Prüfblatt

Drei Abschnitte „keine Wirkung“ nachgelesen: §§ 20 bis 26 (Verfahren), §§ 29 bis 39 (§ 31 Abs 2 nur Eingabe „leistender Träger“, § 31 Abs 4 über
§ 42 Abs 3 als nicht modelliert geführt) und § 62. Alle drei halten für die gerechneten Ergebnisse.

## Vergleich mit dem früheren Review

Die Erledigungen 1 bis 13 sind, soweit stichprobenweise am Code nachgesehen, umgesetzt. Die Funde 1 bis 8 hier stehen dort nicht; Fund 1 ist bei
der Erledigung des früheren Fundes 3 (Umbenennung zu `abs2_ohne_grund`) entstanden oder stehen geblieben.

## Erledigung

| Fund | Behandlung |
|---|---|
| 1 | Satzteil im Docstring von `abs2_ohne_grund` gestrichen. |
| 2 | `fristGenuegt` nimmt den Tag des Zugangs; im Docstring als Lesart genannt. |
| 3 | Fristbeginn ist Eingabe (`fristbeginn`), die Lesart „ab Anerkennung“ steht im Docstring. |
| 4 | `kostenErsatzfaehig` antwortet vor dem 1. Jänner 1999 mit `offen`. |
| 5 | Ausdrückliche Anerkennung im Zweifelsfenster ergibt `anerkannt`. |
| 6 | Docstring von `berichtSpaetestens` nennt den rechnerischen Tag und die offene Verschiebung. |
| 7 | § 64f Abs 8 bis 10 unter „Nicht modelliert“ ergänzt. |
| 8 | Wortlaut des Rechtssatzes als Argument der Gegenlesart im Modulkopf genannt. |
