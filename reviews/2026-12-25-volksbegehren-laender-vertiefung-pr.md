# Review vor dem PR: Volksbegehren und Volksabstimmung in Kärnten, Salzburg und Wien

Geprüft am 25. Dezember 2026, zweiter Durchgang: `KtnVbegG/Anmeldung.lean`, `Eintragung.lean`, `Ergebnis.lean`, `SbgVAVbG/Antrag.lean`,
`Volksabstimmung.lean`, `WrVbegG/Antrag.lean`, `Fragen/VolksrechteLaender.lean` und die geänderten Köpfe der drei `Volksbegehren.lean`.
Antworten und Grenztage zuerst aus dem Normtext (RIS-Zwischenspeicher) bestimmt. Nichts gebaut, kein Gate, keine Mutation.

**Ergebnis:** K1: 0, K2: 1, K3: 3, K4: 6.

## K2: Prosa sagt mehr als das Modell

### K2.1 Salzburg: Der Satz zur Frage beweist die Antwort nicht
`Fragen/VolksrechteLaender.lean`, `frage_salzburg_verbesserung`. Die Antwort sagt: Nachgereichte Erklärungen heilen den Mangel nicht. Der
Satz setzt aber `unterstuetzungen := 9999`; damit kommt schon bei leerer Mängelliste `some .nein` heraus, der Mangel ist wirkungslos.
Fix: ein Konjunkt, in dem nur der Mangel entscheidet (`beispielAntrag`, `[⟨false, true, true, true⟩]`, `some .nein`, daneben `[]` mit
`some .ja`), und im Text sagen, dass die nachgereichten Erklärungen die fehlenden wären.

## K3: kleinere Lücken

### K3.1 Kärnten: zurückgezogene Anmeldung wird nicht gelöscht
`Anmeldung.lean`, `loeschung` („Ist die Registrierung zu löschen?“). § 4 Abs 6 Satz 2: Bei Rücknahme der Anmeldung ist die Registrierung
unverzüglich zu streichen. `loeschung ⟨2027,1,4⟩ none false ⟨2027,3,1⟩` gibt auch dann `.nein`; die Funktion hat dafür keine Eingabe, und
„Nicht modelliert“ schweigt. Ein nach § 5 Abs 4 zurückgezogener Antrag zählt außerdem weiter als gestellt (`some`).
Fix: Eingabe `zurueckgezogen` (dann `.ja`) oder die Beschränkung im Docstring nennen, für den zurückgezogenen Antrag als offen.

### K3.2 Salzburg: „eines der Antragsteller“ fehlt
`SbgVAVbG/Antrag.lean`, `Antrag.vertreterBezeichnet`, `stellvertreter`. § 18 Abs 4: Bevollmächtigter ist „eines der Antragsteller“, die
Stellvertreter sind zwei „weitere“. Das Feld sagt nur „ein bevollmächtigter Vertreter ist bezeichnet“; eine Person, die kein Antragsteller
ist, führt im Modell zu `ja`. Fix: Bedingung in den Docstring beider Felder (oder eigenes Feld).

### K3.3 Wien: „Ja“ ohne die Bedingung, dass es zur Eintragung kommt
`frage_wien_eintragung`. § 8 Abs 2 erlaubt die Bestätigung nur gleichzeitig mit der Eintragung; reichen die Belege nicht oder fehlt etwas
nach § 7 Abs 1, gibt es keine. Fix: „Ja, wenn die Belege zur Eintragung führen und die übrigen Voraussetzungen erfüllt sind.“

## K4: Unschärfen

1. `Ergebnis.lean`, `gesamtzahl`, Annahme (2): `alterklaerungen` soll Personen „ohne neue Erklärung“ zählen. Wer alt unterstützt und sich
   (unzulässig) eingetragen hat, steht sonst zweimal darin. Fix: „ohne neue Erklärung und ohne Eintragung“.
2. `Anmeldung.lean`, `Anmeldung.erlegtCent`: § 3 Abs 6 verlangt den Beitrag „gleichzeitig mit der Anmeldung“; das Feld sagt nur „bar erlegt“.
3. `WrVbegG/Antrag.lean`, `bestaetigung`: beim Besuch (§ 7 Abs 2a) mit Belegen und ohne Evidenz kommt fest `bestaetigenMitEintragung`; § 8
   Abs 2 nennt nur persönliches Erscheinen und beglaubigte Erklärungen. Als Lesart nennen oder `offen`.
4. `einspruchRechtzeitig`: Für Fristen, die 22. März bis 30. April 2020 berühren, kommt ein festes `nein`, obwohl die Hemmung laut „Nicht
   modelliert“ nicht geprüft ist. Fix: dort `offen`.
5. `Fragen/VolksrechteLaender.lean`: Die Antworttexte nennen nur das Gesetzeskürzel, nicht das Land; „in Kärnten“ usw. ergänzen.
6. Prüfblatt: K-VbegG § 13 ist als „ohne Wirkung“ geführt, verweist aber auf §§ 55, 61, 62, 68 K-LTWO, die nicht gelesen sind; richtig wäre
   „nicht gelesen“.

## Prüfblatt und erstes Review

Nachgelesen: K-VbegG § 13 (K4.6), § 20 (Abs 2: Aufbewahrung zwei Jahre, ohne Wirkung auf die gerechneten Funktionen), Sbg. VAVbG § 13
(sinngemäß §§ 77, 79 bis 82a LTWO 1998, nicht gelesen). K1.1 bis K1.4, K2.1 bis K2.6, K3.1 bis K3.5 und K4.1 bis K4.3 des ersten Reviews sind
am Code nachgeprüft und halten; zu K1.2 bleibt nur K2.1 oben.

## Ohne Fund

Kurzbezeichnung, zweite Eintragung, Online um 20 Uhr, 7 500, gemischtes Kuvert (zwei amtliche Zettel), Gleichstand, Wiener Klauseln, Ausweis
(Lesart); Grenztage 31. Dezember 2028, 1. Juli 2025, Fronleichnam, acht Wochen, Salzburger Ende an Sonntag und Feiertag.

Keine Rechtsauskunft.

## Erledigung

| Fund | Erledigung |
|---|---|
| K2.1 | Der Satz zeigt jetzt denselben Antrag mit und ohne Mangel; Antworttext angepasst. |
| K3.1 | `loeschung` hat Eingaben für die zurückgezogene Anmeldung (löschen) und den zurückgezogenen Antrag (offen), mit Beispielen. |
| K3.2 | Docstrings von `vertreterBezeichnet` und `stellvertreter` nennen, dass es Antragsteller sein müssen. |
| K3.3 | Antwort mit Bedingung. |
| K4.1, K4.2 | Docstrings ergänzt. |
| K4.3 | Als Lesart im Docstring genannt. |
| K4.4 | `einspruchRechtzeitig` gibt für Fristen, die das Frühjahr 2020 berühren, offen. |
| K4.5 | Antworten nennen das Land beim Gesetz. |
| K4.6 | Prüfblatt: verwiesene Paragraphen als nicht gelesen vermerkt. |
