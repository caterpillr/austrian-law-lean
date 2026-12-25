# Review: Wiener Baumschutzgesetz, Ersatzpflanzung, Ausgleichsabgabe und Verfahren

Gegenstand: `AustrianLawLean/WrBaumSchG/{Ersatz,Abgabe,Verfahren}.lean`, die Änderungen an `Bewilligung`, `Schutz` und
`Strafen` sowie `AustrianLawLean/Fragen/Baumschutz.lean`. Stand 25. 12. 2026. Quellen: §§ 1 bis 15, 18 und 19 in der
geltenden Fassung, § 9 ab 2027, die Vorfassungen zum 1. 6. 2023, §§ 9 und 13 zusätzlich zum 1. 6. 2014 (`LWI40005409`,
`LWI40005415`), die Rechtssätze von VwGH und VfGH. Zuerst wurden Fragen und Grenztage ohne Modell beantwortet, dann
verglichen. Die Ergebnisse unter 1 bis 6 und 9 sind mit `#eval` nachgerechnet. Keine Rechtsauskunft.

Klasse 1 (verdrehte Ungleichung oder Rundung): kein Fund.

## Klasse 2: Widerspruch zum Text

### 1. Bauführer ohne „Anordnungsbefugnis“ haftet nie
`Verfahren.bauleitungStrafbar`, `bauleitung_faelle`. § 13 Abs 4 nennt den Bauführer **und** seinen Betriebsleiter.
VwGH 98/10/0203 verlangt die Befugnis, auf der Baustelle Anordnungen zu treffen, nur für den **Betriebsleiter**. Der Code
verlangt `anordnungsbefugt` auch für den Bauführer: `bauleitungStrafbar true false .nein .ja = .nein`, obwohl die Tat mit
seinem Wissen begangen wurde. Der Satzkommentar „ohne Anordnungsbefugnis haftet niemand nach Abs 4“ ist falsch.
Vorschlag: Die Person (Bauführer oder Betriebsleiter) als Eingabe; die Befugnis nur beim Betriebsleiter prüfen.

### 2. Invasive Arten vor 2024: „keine Bewilligung nötig“
`Verfahren.pflanzenschutzVerfahren`. Die Vorfassung des § 4 Abs 3 (`LWI40005404`) befreit nur Maßnahmen nach dem
Kulturpflanzenschutzgesetz. Die Unionsliste und das IAG kamen erst 2024 dazu. Die Funktion hat keinen Eingang für den
Grund der Entfernung und gibt für jede Entfernung vor dem 15. 1. 2024 `.ohneAnzeige` („keine Bewilligung“), auch für den
Fall invasiver Arten, den Abschnittsüberschrift und Docstring mit umfassen. Damals galt für ihn die Bewilligungspflicht,
soweit keine andere Ausnahme griff. Auch für Tage vor 2014 antwortet sie, statt „nicht belegt“ zu sagen.

### 3. § 13 Abs 6a gekürzt: Fällen vor der Baubeginnsanzeige verjährt ab der Tat
`Verfahren.verjaehrungsTat`. Abs 6a nennt neben Erhaltungspflicht und Eingriff auch „die unzulässige Durchführung einer
Maßnahme oder die Verletzung eines Verbotes“. Der Kopf zitiert mit „(Auszug)“ genau ohne diese Worte, und der Zweig `_`
gibt für `.vorBaubeginnsanzeige` nach neuem Recht `some ⟨tatEnde, none⟩`. Entfernen entgegen § 11a ist zumindest eine
unzulässig durchgeführte Maßnahme. Das Ergebnis müsste dem späten Beginn folgen oder offen sein.

### 4. „Nach zehn Jahren geben beide Zahlen dasselbe“ ist falsch
`Ersatz`, Befund zu `alte_pflanzung_zwischen_fuenf_und_zehn`. Das gilt nur ohne Schäden:
`standAm ⟨2020,4,1⟩ ⟨2031,1,1⟩ (some ⟨2027,4,1⟩) = some .offen`. Die Frage `frage_alte_pflanzung` sagt „(ohne Schäden)“
richtig. Vorschlag: denselben Zusatz in den Befund und ein Beispiel mit Schaden nach zehn Jahren Prüfzeit.

### 5. Alte Obstbaumausnahme: Schweigen wird „nein“
`Verfahren.obstbaumAm`, `vogelkirsche_alt_offen`. Bis 14. 1. 2024 stand nur „3. Obstbäume;“. Die Funktion gibt für jede
Art außerhalb der heutigen Liste `.nein` (`obstbaumAm ⟨2020,1,1⟩ .andere = .nein`), also auch für Mandel, Feige oder
Maulbeere, die man unter „Obstbäume“ fassen kann. Ebenso setzt sie ohne Beleg `.ja` für alle heutigen Listenarten
(Walnuss und Haselnuss eingeschlossen), und der Docstring behauptet „Die Arten der heutigen Liste waren Obstbäume“.
Das ist eine Lesart, sie ist nicht als solche gekennzeichnet. Vorschlag: `.andere` alt `.offen`; die übrigen als Lesart
nennen.

## Klasse 3: zu weit gehende Aussagen, fehlende Fälle

### 6. Fristenden am Wochenende werden still entschieden
* `Verfahren.bescheidNachAnhoerung`: Gelegenheit am Samstag, 7. 3. 2026. Die zwei Wochen enden rechnerisch am Samstag,
  21. 3., nach § 33 Abs 2 AVG erst am Montag, 23. 3. Die Funktion gibt für den 23. 3. `.ja`. Der Docstring sagt zwar, dass
  nicht verschoben wird, das Ergebnis ist aber ein bestimmtes „ja“. AGENTS.md verlangt die Bausteine mit Kalender.
* `Abgabe.kundmachungWirkung`: Für 2027 ist der 1. 5. ein Samstag und der 2. 5. ein Sonntag. Verschiebt sich das Fristende,
  dann auf Montag, 3. 5. Die Funktion nennt den 2. 5. `.offen`, den 3. 5. aber `.nichtGeregelt`, und `kundmachung_grenze`
  legt das fest. Beide Lesarten rechnen, der 3. 5. 2027 ist offen. Die Grenze hängt vom Jahr ab, nicht fest am 2. 5.

### 7. Der Nachbar kann Partei sein
`Verfahren.partei`, `nachbar_nie_partei`, `frage_nachbar`. Stimmt der Nachbar einer Ersatzpflanzung auf seinem Grund zu,
hat er nach § 6 Abs 3 letzter Satz Parteistellung zu Art und Standort. Das Modell führt das als eigene `Stellung`, die
sich mit `.nachbar` ausschließt. Die Frage „Mein Nachbar will einen Baum fällen. Habe ich Parteistellung?“ antwortet
ohne Einschränkung „Nein“, der Befund sagt „nie“. Vorschlag: Vorbehalt in Antwort, Befund und Docstring (oder
Zustimmung als Eingabe neben der Stellung). VwGH 97/10/0209 und 85/10/0040 sind älter als dieser Satz.

### 8. Verjährung läuft nie, wenn keine Ersatzpflanzung erforderlich ist
`Verfahren.verjaehrungsTat`. Abs 6b spricht von den „erforderlichen Ersatzpflanzungen“. Wird nach § 14 nur die Abgabe
vorgeschrieben (kein Standort) oder nach § 14 Abs 3 Abstand genommen, ist keine erforderlich. Die Funktion kennt den Fall
nicht und gibt mit `behoben = none` „Frist läuft noch nicht“, ohne Ende. Der Text sagt dazu nichts. Ebenso bei
`.ersatzpflanzungUnterlassen`: Die zweite Begehungsform des § 13 Abs 2 Z 4 (Maßnahmen, die die Pflanzung unmöglich
machen) ist keine Unterlassung, VwGH 99/10/0278 trägt dafür den Beginn erst mit der Pflanzung nicht.

### 9. Unter altem Recht schon erfüllte Pflanzungen leben als „offen“ auf
`Ersatz.standAm`. Für eine Pflanzung vom 1. 4. 2017 ohne Schäden waren die fünf Jahre am 1. 4. 2022 abgelaufen, die Pflicht
galt damals als erfüllt. § 19 Abs 4 wirkt nur bis 15. 1. 2024 zurück. Die Funktion gibt heute `.offen`. Die Lesart „die
erloschene Pflicht lebt nicht wieder auf“ liegt näher; mindestens sollte der Kopf den Unterschied zwischen vor und nach
dem 15. 1. 2024 abgelaufenen fünf Jahren nennen.

## Klasse 4: kleinere Unschärfen

10. `Ersatz.pflichtiger` gibt vor dem 15. 1. 2024 `none`. Die Vorfassung des § 6 Abs 3 sagt aber, dass die Durchführung
    dem Träger der Bewilligung obliegt, auch auf fremdem Grund. Nur der Übergang auf den Eigentümer fehlte.
11. `abgabe_mit_fehlzahl`, `bewilligung_nie_nach_abs7`, `erloschen_ohne_verzicht` entfalten nur die Definition (`rfl`).
    Sie sind nicht als ausgewiesen gekennzeichnet; die beiden letzten stehen als Befund, `erloschen_ohne_verzicht` auch in
    der Modultabelle.
12. `Abgabe.satzAm`, `festsetzung`: Der Satz nach dem Tag der Entstehung ist im Kopf als Lesart genannt, im Docstring
    nicht. Ebenso fehlt das Wort bei der Übergangsannahme in `verjaehrungsTat`.
13. `Abgabe`, Kopf „Geltungsbeginn“: „Für die Stichtage davor stimmt `satzAm` mit `Bewilligung.einheitssatz` überein“
    stimmt vor dem 15. 1. 2024 nicht (`einheitssatz` gibt dort `none`). Gemeint ist der Zeitraum 15. 1. 2024 bis 31. 12. 2027.
14. `Ersatz.ersatzbaumPasst` gibt für einen nach § 6 Abs 2a vorgeschriebenen Baum mit 27 cm `some false`. Der Docstring
    sollte sagen, dass nur Abs 2 Satz 1 geprüft wird.
15. `Ersatz.vorzuschreiben false false .eigentuemer = .nein` ist nur für § 14 Abs 1 richtig. Für bewilligungsfreie
    Entfernungen nach § 4 Abs 3 verlangt § 14 Abs 3 Ersatz oder Abgabe; der Docstring sollte auf `nachPflanzenschutz` zeigen.
16. `Verfahren.rahmenAm` gibt vor dem 16. 4. 2024 auch für Anzeigepflicht und Z 4 einen Rahmen, ohne zu sagen, dass die
    Anzeige nach § 4 Abs 3 und die begleitenden Maßnahmen damals nicht zum Tatbestand gehörten.

## Schon vorher vorhanden

* `frage_linde_ersatz` fragt „Muss ich mindestens sieben Ersatzbäume pflanzen?“ und antwortet „Ja“. Nach § 6 Abs 2a kann
  der Magistrat je zwei durch einen größeren ersetzen (bei sieben also vier Bäume), und nach Abs 5 kann die Pflanzung
  unmöglich sein. Die Antwort sollte „gefordert sind sieben, vorgeschrieben werden können weniger größere“ lauten.

## Ohne Beanstandung geprüft

* Grenztage: 14./15. 1. 2024 (8 bis 15 oder 16 bis 18 cm, fünf oder zehn Jahre, 1.090 oder 5.000 Euro, Bezirk),
  15./16. 4. 2024 (Strafrahmen), 31. 12. 2026 und 1. 1. 2027 (5.000 und 5.230 Euro), 1. 1. 2028 (`none`), § 7 Abs 3 am
  zehnten Jahrestag (als Lesart gekennzeichnet). Alte Rahmen und 1.090 Euro auch zum 1. 6. 2014 bestätigt.
* Die angeführten Geschäftszahlen und ECLI passen zu den Rechtssätzen; die wörtlichen Rechtssatzzitate stimmen.
* §§ 2, 11 und 12 nochmals gelesen: keine Wirkung auf die neuen Funktionen. Die Abfrage `judikatur "BaumschutzG Wr"` bei
  `Justiz` und die zu § 10 beim VwGH ergeben weiterhin 0 Treffer.

## Erledigung

| Fund | Was geschah |
|---|---|
| 1 | `bauleitungStrafbar` unterscheidet Bauführer und Betriebsleiter; Anordnungsbefugnis nur beim Betriebsleiter |
| 2 | `pflanzenschutzVerfahren` fragt den Grund; invasive Arten vor 2024 nicht ausgenommen, vor 2014 nicht belegt |
| 3 | `verjaehrungsTat`: Fällen vor der Baubeginnsanzeige nach neuem Recht `offen`, im Docstring begründet |
| 4 | Befundtext in `Ersatz` berichtigt |
| 5 | `obstbaumAm` alt: nicht geführte Arten `offen`; `ja` für die Listenarten als Lesart gekennzeichnet |
| 6 | `bescheidNachAnhoerung` und `kundmachungWirkung` rechnen über `Grundlagen.Fristende` |
| 7 | Satz heißt `blosser_nachbar_nie_partei`; Frage nennt die Annahme |
| 8 | Ohne erforderliche Ersatzpflanzung `offen`; zweiter Fall der Z 4 als nicht erfasst genannt |
| 9 | Vor dem 15. 1. 2024 nach fünf Jahren erfüllte Pflicht bleibt erfüllt (Lesart) |
| 10 | `pflichtiger` gibt ab 2014 den Träger |
| 11 | Die drei Sätze sind als ausgewiesen gekennzeichnet und keine Befunde mehr |
| 12, 13 | „Lesart“ in den Docstrings; Kopfsatz zum Vergleich mit `einheitssatz` berichtigt |
| 14 | `ersatzbaumPasst` heißt `istRegelgroesse` |
| 15, 16 | Docstrings ergänzt |
| schon vorher | `frage_linde_ersatz` berücksichtigt § 6 Abs 2a |
