# Gegenprüfung: Tirol WWSG und Vorarlberg Servituten-Ablösungsgesetz (Holzbezug, UVP, Fristen, Strafe)

## Geprüft

* `AustrianLawLean/TirWWSG/Holzbezug.lean`, `AustrianLawLean/TirWWSG/Verfahren.lean`, `AustrianLawLean/VlbgSAG/Verfahren.lean` und
  `AustrianLawLean/Fragen/ServitutenTirVlbg.lean` gegen die Gesamttexte (Gesetzesnummern 20000116 und 20000778), LGBl Tirol Nr 41/2026
  (Art III) und LGBl Vorarlberg Nr 37/2025 (Art VI). Zuerst nur Gesetzestext, Fragen und Signaturen mit eigenen Antworten, dann das Modell.
* Eigene Grenztage stimmen mit dem Modell überein: § 35 WWSG Kenntnis 1. 6. 2026 → 29. 6., Kenntnis 2. 5. 2026 → 1. 6.; sechs Wochen nach
  § 38b WWSG und § 43b SAG (2. 3. 2026 → 13. 4.); § 43 Abs 1 SAG ab 16. 7. 2025 → 17. 7. 2028, ab 1. 9. 2025 → 1. 9. 2028; zwei Wochen
  Zustellfiktion mit Spanne am Wochenende.
* `tools/zitate.py --offline` für die drei Module: in Ordnung. `tools/hinweise.py`: keine Meldung zu den neuen Dateien. `tools/stellen.py`:
  keine Fehler zu den neuen Dateien, aber Warnungen (Befunde 5 und 9).
* Prüfblatt: Tirol §§ 40 und 42, Vorarlberg § 44 erneut gelesen. Keine dieser Stellen ändert ein Ergebnis der Module.
* Kein RIS-Abruf und kein `lake`-Lauf. Keine Rechtsauskunft.

## Ergebnis

Die Zahlen, Schwellen, Grenztage und Übergangsregeln stimmen. Ein Befund betrifft eine unrichtige Antwort an Leser (Klasse 1), zwei
sind irreführend (Klasse 2), der Rest ist kleiner.

## Befunde

### 1 (Klasse 1): Die Antwort zur Feststellung der UVP-Pflicht schließt die Parteien aus

`Fragen/ServitutenTirVlbg.lean`, `frage_vlbg_gemeinde`: „das Beschwerderecht dagegen haben nur der Naturschutzanwalt und anerkannte
Umweltorganisationen“. Nach § 43b Abs 3 haben im Feststellungsverfahren die Eigentümer und Nutzungsberechtigten der berechtigten und
verpflichteten Liegenschaften Parteistellung. § 43g Abs 1 nimmt ihnen ihr Beschwerderecht als Parteien nicht. Das „nur“ ist falsch. Der
Satz in Lean (Standortgemeinde) deckt es auch nicht.

Vorschlag: „Nein. § 43g Abs 1 gibt der Standortgemeinde die Beschwerde nur gegen den Bescheid zur Trennung, nicht gegen die Feststellung;
dort nennt er den Naturschutzanwalt und anerkannte Umweltorganisationen. Die Rechte der Parteien des Verfahrens (§ 43b Abs 3) bleiben
davon unberührt.“ Dazu in `VlbgSAG/Verfahren.lean` unter „Nicht modelliert“ die Beschwerde der Parteien nennen.

### 2 (Klasse 2): „Mehr als 20 Jahre gibt es nie“

`TirWWSG/Holzbezug.lean`, `mehr_als_20_nie` und das `.nein` in `nachOderVorausbezug`. § 33 Abs 2 begrenzt nur, was nach dieser Vorschrift
beansprucht werden kann. § 33 Abs 1 setzt selbst Vorausbezüge über 20 Jahre voraus (ersichtlich gemacht, mit Genehmigung der
Agrarbehörde); `entgegenhaltbarJahre` liefert dafür 30.

Vorschlag: Docstring „Über 20 Jahre hinaus gibt § 33 Abs 2 keinen Anspruch“, ebenso bei `nachOderVorausbezug` („Anspruch aus § 33 Abs 2;
über Urkunde oder Vereinbarung sagt er nichts“).

### 3 (Klasse 2): `beteiligungsrecht` bejaht auch ausländische Organisationen ohne die Voraussetzungen

`VlbgSAG/Verfahren.lean`, `beteiligungsrecht`: „Kann sich eine Umweltorganisation noch beteiligen?“ prüft nur Stellungnahme oder
Verlangen. § 43d Abs 5 gibt das der ausländischen Organisation nur „bei Vorliegen der Voraussetzungen nach Abs. 6“. Gegenbeispiel: eine
ausländische Organisation, deren Staat nicht benachrichtigt wurde und die die Beteiligung verlangt, bekommt `.ja`.

Vorschlag: auf anerkannte Organisationen beschränken (Docstring und Name), oder wie in `darfGeltendMachen` in Tirol einen Parameter für die
Art der Organisation und für die ausländische `und (oder stellungnahme verlangt) (auslandBeteiligung v)`.

### 4 (Klasse 3): `dachholzVoraus` ohne feuersichere Bedachung liefert „0“

`TirWWSG/Holzbezug.lean`: Ohne feuersichere Bedachung sagt § 35 Abs 5 Satz 1 nichts. Satz 4 erstreckt die Regel auf ähnliche Fälle, und
§ 33 regelt andere Vorausbezüge. `some 0` wirkt wie „nichts darf im Voraus bezogen werden“.

Vorschlag: `none` (Beispiel anpassen).

### 5 (Klasse 3): § 48 Abs 4 Satz 1 und 2 WWSG fehlen still

`TirWWSG/Verfahren.lean` modelliert von § 48 Abs 4 nur Satz 3. Die Parteistellung des Landesumweltanwalts und sein Beschwerderecht und das
der anerkannten Organisation gegen den Feststellungsbescheid sind weder modelliert noch unter „Nicht modelliert“ oder als
`@nicht-modelliert` geführt. Gerade diese Frage beantwortet die Vorarlberger Seite. Das Prüfblatt („Abs 4, 7, 8, 10 modelliert“) sagt
hier zu viel.

Vorschlag: Satz 1 und 2 modellieren (etwa ein Argument für die Art der Entscheidung in `beschwerdeberechtigt`) oder mit Grund ausweisen und
das Prüfblatt auf „Abs 4 Satz 3“ ändern.

### 6 (Klasse 3): Postlauf bei `antragRechtzeitig`

`TirWWSG/Verfahren.lean`, `antragRechtzeitig`: `some false` für jeden Tag nach dem Fristende. Nach § 33 Abs 3 AVG zählt der Postlauf nicht;
ein rechtzeitig zur Post gegebener Antrag ist auch bei späterem Einlangen rechtzeitig. Was `antrag` bedeutet, steht nirgends.

Vorschlag: Docstring „`antrag`: Tag der Einbringung, bei Postaufgabe der Tag der Übergabe an den Zustelldienst (§ 33 Abs 3 AVG)“.

### 7 (Klasse 4): Befund „kann nichts geltend machen“ nur für den Fall ohne Stellungnahme

`tir_auslaendisch_ohne_einwendung` setzt bei `darfGeltendMachen` `rechtzeitig := .nein`. Der Docstring spricht vom Fehlen der
Einwendungen. Ergänzen: `darfGeltendMachen ⟨2026, 6, 1⟩ .auslaendischeOrganisation .ja ⟨.ja, .ja, .ja, .nein⟩ = some .nein`
(Beteiligung verlangt, nichts eingewendet).

### 8 (Klasse 4): Kleinigkeiten in den Signaturen

* `hoechststrafeCent` (Tirol) liest `_u` nicht (Scheinparameter). Parameter und `Uebertretung` streichen oder die Handlung so führen, dass
  sie etwas entscheidet.
* `meldungRechtzeitig` und `meldeFolge` nennen eine Meldung vor der Kenntnis „rechtzeitig“, während `antragRechtzeitig` dafür `none` gibt.
  Entweder `none` oder im Docstring sagen, dass eine frühere Meldung genügt.
* `revision` hat keinen Stichtag und antwortet damit auch für die Zeit vor dem 16. Juli 2025; im Abschnitt „Geltungsbeginn“ nennen oder
  `stichtag` ergänzen.
* `TirWWSG/Holzbezug.lean`, „Annahmen“ zu § 35: § 903 ABGB als Grundlage der Verschiebung nennen.

### 9 (Klasse 4): Zuordnung der Stellen und Rechtsprechungssatz

`tools/stellen.py` warnt für § 38d Abs 2 lit a bis g WWSG, § 43d Abs 2 lit a bis g, § 43 Abs 1 Satz 1 und § 43f Abs 4 Satz 3 SAG
(`@nicht-modelliert` ergänzen). Keines der drei Module hat einen Rechtsprechungssatz mit ECLI (`AGENTS.md`, Abschnitt 2); das bleibt
offen, weil keine Entscheidung zu diesen Paragraphen gelesen wurde. So sollte es im Paketbericht stehen.

## Rechtsprechung

Laut Unterlagen des Pakets nur Wortsuche im RIS am 31. Dezember 2026, nicht je Paragraph. „Wald- und Weideservitutengesetz“: Justiz 12,
VwGH 62, VfGH 19, BVwG 4, LVwG 43 Treffer. „Servituten-Ablösungsgesetz“: Justiz 1 (OGH 5 Ob 192/01y, 12. März 2002), VwGH, VfGH, BVwG und
LVwG je keine.

Für diese Gegenprüfung die gespeicherten Trefferlisten zum Servituten-Ablösungsgesetz nachgesehen (Ergebnis wie oben) und die
Trefferzahlen zum Wald- und Weideservitutengesetz verglichen. Keine Entscheidung im Volltext gelesen. Was die Treffer zu §§ 33, 35, 56
WWSG oder §§ 26, 43b SAG sagen, ist nicht bekannt.

## Erledigung

| Nr. | Was geschah |
| --- | --- |
| 1 | `frage_vlbg_gemeinde`: Antwort ohne „nur“, Parteirechte genannt; Parteienbeschwerde in `VlbgSAG/Verfahren.lean` unter „Nicht modelliert“. |
| 2 | Docstring von `mehr_als_20_nie` auf § 33 Abs 2 beschränkt. |
| 3 | `beteiligungsrecht` hat den Parameter `ausland`: für eine ausländische Organisation auch § 43d Abs 6; Beispiele in `vlbg_verwirkt`. |
| 4 | `dachholzVoraus` ohne feuersichere Ausführung: `none`. |
| 5 | Neue Funktion `beschwerdeFeststellung` (§ 48 Abs 4 Satz 1 und 2). |
| 6 | Docstring von `antragRechtzeitig`: Tag der Einbringung oder Postaufgabe (§ 33 Abs 3 AVG). |
| 7 | Beispiel „Beteiligung verlangt, nichts eingewendet“ ergänzt. |
| 8 | `hoechststrafeCent` ohne ungelesenen Parameter; `meldungRechtzeitig` vor der Kenntnis `none`; `revision` mit Stichtag; § 903 ABGB und Art 5 EuFrÜb im Kopf. |
| 9 | `@nicht-modelliert` für die offenen Stellen ergänzt. Kein Rechtsprechungssatz: es wurde keine Entscheidung zu den Paragraphen gelesen. |
