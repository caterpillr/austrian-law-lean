# Review vor dem PR: Wahlen zu den Landarbeiter- und Landwirtschaftskammern (NÖ LAK-WO 20001043, Oö LWKWO 1973 10000102)

Geprüft: `AustrianLawLean/LWKammer/Wahlzahl.lean`, `AustrianLawLean/NOeLAKWO/Wahl.lean`, `AustrianLawLean/OoeLWKWO/Wahl.lean`, `AustrianLawLean/Fragen/WahlkammernRest.lean`. Quellen: Gesetzestext beider Verordnungen (Fassung 31. 12. 2026). Unabhängige Gegenlesung nach `semantische-pruefung`: zuerst eigene Antworten zu den Fragen und Grenztagen, dann Vergleich mit dem Modell. Die Ergebnisse unten sind aus dem Code gelesen, nicht mit `lake` nachgerechnet. Keine Rechtsauskunft.

## Funde

### Klasse 1

**1. NÖ: Die Rückwärtsfristen werden nach vorne verlängert.** `rueckwaertsFrist`, betrifft `wahlvorschlagRechtzeitig` (§ 28 Abs 1), `ergaenzungRechtzeitig` (§ 31), `zurueckziehungRechtzeitig` (§ 33 Abs 1).
Die Obergrenze für `offen` ist `(Fristende.Regel.zivilrecht.ende k g).spaet`, also der **nächste** Werktag nach dem rechnerischen Ende. Gegenbeispiel: Wahltag Sonntag, 7. März 2027; der 60. Tag davor ist der 6. Jänner 2027 (Feiertag). `wahlvorschlagRechtzeitig ⟨2027,3,7⟩ ⟨2027,1,7⟩ true` gibt `some .offen`, obwohl nur noch 59 Tage fehlen und § 28 „spätestens 60 Tage vor dem Wahltag“ verlangt. Das widerspricht auch `Grundlagen.Fristende` (`Fristfunktion.rueckwaerts`: nie der nächste Werktag). Am 6. Jänner selbst gibt das Modell mit `bisDreizehnUhr = true` hart `.ja`, obwohl die zweite Lesart (Vorverlegung) `nein` ergäbe.
Vorschlag: `(Fristende.Fristfunktion.rueckwaertsBehoerde.ende k g).rechtzeitig tag.toTag` verwenden (die Landeswahlbehörde ist Verwaltungsbehörde, § 66 verweist auf das AVG); am Tag `g` mit `bisDreizehnUhr = true` dasselbe Ergebnis, sonst `nein` nur, wenn `g` nicht frei ist, andernfalls `offen`. Dateikopf („verschobenes Ende“, „Muster § 903“) anpassen und einen Grenzfall 6./7. Jänner 2027 ergänzen.

### Klasse 2

**2. Oö: „zehn Wochen“ zwischen Stichtag und Wahltag.** `stichtagZulaessig`, `stichtag_grenze_ooe_lwk`.
Der Dateikopf nennt als Lesart „volle Tage zwischen Stichtag und Wahltag“. Der Code rechnet den Abstand: Zwischen dem 10. Jänner und dem 21. März 2027 liegen aber nur 69 volle Tage (11. Jänner bis 20. März), und das Modell sagt `true`. § 3 Abs 3 lautet „Zwischen Stichtag und Wahltag müssen mindestens zehn Wochen liegen“.
Vorschlag: `Wertung`: Abstand ab 71 Tagen `ja`, genau 70 `offen`, darunter `nein`; Kopf und Beispiel entsprechend.

**3. Oö: Der Dateikopf widerspricht dem Code beim Wahlalter.** Dateikopf, „Zählweise“: „ein Geburtstag am Tag nach der Wahl genügt nicht.“ `alterErreicht` gibt dafür `.offen` (so auch `wahlberechtigt_grenze` und die erste Frage).
Vorschlag: „bei einem Geburtstag am Tag nach der Wahl ist das Ergebnis offen.“

**4. Oö: Der Absatz „Frühjahr 2020“ behauptet eine Schranke, die es nicht gibt.** „Das Modell rechnet nur Tage ab dem Beginn der Fassung (2025) und gibt davor `none` aus.“ `anfechtungDreiTage`, `gueltigkeitZweiWochen`, `stichtagZulaessig`, `wahlberechtigt`, `waehlbar`, `mandateAm` haben keine Schranke; `anfechtungDreiTage ⟨2020,3,20⟩ ⟨2020,4,1⟩` ergibt `false`, mitten im Hemmungszeitraum.
Vorschlag: die beiden Fristfunktionen des § 40 auf `Option Bool` mit `inFassung` umstellen und den Absatz auf die Fristfunktionen beschränken.

**5. NÖ: Der Postlauf fehlt, ohne dass die Datei es sagt.** `anfechtungRechtzeitig` (§ 63 Abs 3), `beschwerdeRechtzeitig` (§ 23 Abs 1).
§ 66 verweist auf das AVG; nach dessen § 33 Abs 3 werden die Tage des Postlaufs nicht eingerechnet. Eine am letzten Tag zur Post gegebene, später einlangende Anfechtung gibt im Modell `nein`. Bei § 19 Abs 2 („einlangen“) ist das Einlangen richtig. Weder Dateikopf noch Docstrings nennen die Einschränkung.
Vorschlag: den Parameter als Tag der Postaufgabe (bei anderer Einbringung: des Einlangens) führen und so beschreiben, oder die Einschränkung in beiden Docstrings und unter „Nicht modelliert“ nennen.

### Klasse 3

**6. NÖ: Ausnahme zur Frist des § 31 fehlt.** `ergaenzungRechtzeitig` gibt nach dem 40. Tag `nein`. Nach § 8 Abs 4 kann der Landeswahlleiter eine Überschreitung unter anderem der Termine des § 31 für zulässig erklären. Die Ausnahme steht in keinem Kopf und keinem Docstring.
Vorschlag: Pflichtfeld `ueberschreitungZugelassen` (dann `ja`), oder im Docstring ausdrücklich nennen.

**7. Oö: Wahltag am Montag in Frage und Sätzen.** `frage_ooe_lwk_wahlalter_am_geburtstag`, `wahlberechtigt_grenze`, `waehlbar_grenze`: Der 15. Juni 2026 ist ein Montag und kein Feiertag; nach § 3 Abs 3 (im selben Modul: `wahltagZulaessig`) ist er kein möglicher Wahltag.
Vorschlag: Wahltag Sonntag, 14. Juni 2026, fest; Geburtstag 14. Juni (`ja`), 15. Juni (`offen`), 16. Juni (`nein`).

**8. NÖ: Beginn der Einsichtsfrist an einem Sonn- oder Feiertag.** `auflageBeginn`, `berichtigungRechtzeitig` setzen den Beginn fest auf den 28. Tag. § 18 Abs 1 verlangt die Einsicht „an fünf Werktagen“, § 19 Abs 1 rechnet „ab Beginn der Einsichtsfrist“; ist der 28. Tag kein Werktag, kann die Frist später enden, als das Modell sagt.
Vorschlag: Beginn der Einsichtsfrist als Eingabe, oder die Annahme im Docstring nennen und das Ergebnis für diesen Fall `offen` lassen.

### Klasse 4

**9. Frage zum Wahlalter am Vortag.** „ob man die Vollendung mit Beginn oder mit Ablauf des Vortags rechnet“ trifft die beiden Lesarten nicht.
Vorschlag: „ob das Lebensjahr erst mit dem Geburtstag erreicht ist oder schon mit Ablauf des Vortags als an diesem Tag vollendet gilt“.

**10. Frage zur Berichtigung in Oberösterreich.** Die Antwort „Nein“ hängt an der Lesart, dass der erste Auflagetag mitzählt (§ 17 Abs 1 „durch 14 Tage“); die Antwort sagt das nicht. Ein Halbsatz wie bei der Einspruchsfrage genügt.

**11. `Wahlzahl`, Dateikopf.** Die Methode steht in den beiden Verordnungen nicht „gleichlautend“, sondern inhaltsgleich.

## Geprüft und richtig

Wahlzahl als n-größte Zahl, Bruchvergleich ohne Rundung, Gleichstand ergibt `none`; 40 und 35 Mandate. NÖ: 60 Tage vor dem 21. März 2027 ist der 20. Jänner (13 Uhr), Abschluss 36. bis 32. Tag einschließlich, Berichtigung bis 15. März 2027, Anfechtung über den Ostermontag, Höchststrafen, Kostenbeitrag, Stichtag nach § 64 Abs 3. Oö: 100 Unterschriften, 35. Tag (14. Februar 2027, keine Verschiebung), 23. Tag (26. Februar 2027), Einspruch bis 18. März 2027 (Lesart genannt). Die als „ohne Wirkung“ eingestuften Bestimmungen NÖ §§ 70 und 71 und Oö § 45 (Übergang, Aufhebung, Inkrafttreten) ändern an den gerechneten Fällen nichts. `tools/zitate.py` über die drei Module: ohne Beanstandung.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | Behoben: `Fristfunktion.rueckwaertsBehoerde`; Grenzfall `wahlvorschlag_feiertag_rueckwaerts`; Kopf angepasst. |
| 2 | Behoben: `stichtagZulaessig` ist eine `Wertung` (70 Tage Abstand `offen`). |
| 3 | Behoben im Kopf. |
| 4 | Behoben: beide Funktionen zu § 40 geben `Option Bool`; Absatz auf die Fristfunktionen beschränkt. |
| 5 | Behoben in beiden Docstrings (Tag der Postaufgabe). |
| 6 | Behoben: Eingabe `ueberschreitungZugelassen` (§ 8 Abs 4). |
| 7 | Behoben: Wahltag 14. Juni 2026 in Sätzen, Fragen und Übersichtszeile. |
| 8 | Behoben: Nach dem gerechneten Ende `offen`, wenn der 28. Tag frei ist. |
| 9, 10, 11 | Behoben. |
