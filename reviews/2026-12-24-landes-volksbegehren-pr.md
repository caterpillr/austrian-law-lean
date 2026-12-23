# Zweite Gegenprüfung: Landes-Volksbegehren Kärnten, Salzburg, Wien (24. 12. 2026)

Gegen die gespeicherten RIS-Texte (Fassung 23. 12. 2026), ohne Build und ohne RIS-Abfrage. Zuerst wurden die Gesetzestexte gelesen und die
Fragen blind beantwortet, danach der Diff. Pfade unter `AustrianLawLean/`, soweit nicht anders angegeben.

Die Ergebnisse der acht Fragen und die Grenztage der Funktionen stimmen mit den eigenen Rechnungen überein, soweit unten nichts anderes steht.
Die Zitate in den Zitatlisten sind im Vergleich von Hand wörtlich. Kein Befund der Klasse 1.

## Klasse 2: Widerspruch zum Text oder zu sicher behauptet

**2.1 `site/befunde.md`, Eintrag „Landes-Volksbegehren“.** Der Text sagt: ‚Wer am Samstag beginnt, erhält keine Zulassung‘. Die Zulassung (§ 4
K-VbegG) betrifft die Anmeldung und hat mit dem Wochentag nichts zu tun. § 8 Abs 2: „… darf nicht an einem Samstag oder Sonntag beginnen oder
enden.“ Außerdem ‚zählt in Salzburg nur, wenn sie vor dem Einbringungstag liegt‘: Die Sechsmonatsgrenze fehlt (§ 18 Abs 3). ‚Die Gesetze der
drei Länder regeln …, wie lange eine Unterschrift zählt und wann ein Eintragungszeitraum zulässig ist‘: Eine Gültigkeitsdauer haben nur Salzburg
und Wien, einen Eintragungszeitraum nur Kärnten.
Behebung: ‚Alle drei Länder verlangen eine Mindestzahl von Unterstützungen. In Salzburg und Wien zählt eine Bestätigung nur begrenzt lange
(sechs Monate, ein Jahr). Kärnten legt fest, wann der Eintragungszeitraum liegen darf: Er darf weder an einem Samstag oder Sonntag beginnen noch
enden.‘

**2.2 `WrVbegG/Volksbegehren.lean`, `erklaerungZaehlt`, Kopf; `Fragen/LandesVolksbegehren.lean`, `frage_wien_erklaerung`.** Der 1. März 2026 ist
ein Sonntag, der 2. März ein Montag. § 12 Abs 1: „Die Jahresfrist (§ 6 Abs. 4) ist in sinngemäßer Anwendung des § 32 Abs. 2 AVG 1991 … zu
bestimmen.“ Ob daneben § 33 Abs 2 AVG das Ende vom Sonntag auf den Montag verschiebt, ordnet der Text nicht an (er nennt nur § 32 Abs 2). Das
Modul nennt diese Gegenlesart nirgends, und die Frage antwortet ausgerechnet an diesem Fall mit einem glatten Nein. Am Ende hängt eine Handlung
(AGENTS.md, ‚Fristen: Rahmen, Beginn, Richtung‘).
Behebung: Im Kopf eine Annahme (4): ‚§ 33 Abs 2 AVG wird nicht angewandt, weil § 12 Abs 1 nur § 32 Abs 2 nennt. Gegenlesart: Fällt der Jahrestag
auf ein Wochenende, zählt die Erklärung auch am folgenden Werktag.‘ Die Frage auf einen Werktag legen: Bestätigung 3. 3. 2025, Einbringung
4. 3. 2026 (Nein; am 3. 3. 2026, Dienstag, noch Ja). Satz `jahresfrist_grenze` und Befund entsprechend umstellen oder den Sonntag dort nennen.

**2.3 `KtnVbegG/Volksbegehren.lean`, `eintragungszeitraumAm`, Kopf ‚Geltungsbeginn‘.** Die Weiche hängt nur am Tag des Einleitungsantrags.
Anlage 7, Art II Abs 3 (LGBl. Nr. 60/2023) sagt auch: Ist „die beabsichtigte Durchführung eines Volksbegehrens vor dem Zeitpunkt der
Kundmachung dieses Gesetzes schriftlich angemeldet worden, so richtet sich das Verfahren einschließlich der Zulassungerfordernisse nach“ dem
Gesetz von 1975. Für eine solche Altanmeldung mit Einleitungsantrag ab 1. 7. 2025 gibt das Modell `some …`, obwohl der Kopf sich auf Art II
Abs 3 stützt. Wie sich das zu § 22 Abs 3 verhält, ist offen.
Behebung: Im Kopf und unter ‚Nicht modelliert‘ nennen: ‚Anmeldungen vor der Kundmachung von LGBl. Nr. 60/2023 (Anlage 7, Art II Abs 3) sind nicht
abgebildet; `eintragungszeitraumAm` setzt eine spätere Anmeldung voraus.‘ Dasselbe im Docstring von `eintragungszeitraumAm`.

**2.4 `SbgVAVbG/Volksbegehren.lean`, Befund 1, `zaehlt_klemmregel`.** ‚Die Klemmregel gilt für den 31. August‘ ist falsch: 28. 2. 2027 minus
sechs Monate ist der 28. 8. 2026, der 1. 3. 2027 minus sechs Monate der 1. 9. 2026. In keinem der beiden Fälle wird geklemmt.
Behebung: Satz auf den echten Klemmfall ändern,
`zaehlt ⟨2027, 2, 28⟩ ⟨2027, 8, 31⟩ = true ∧ zaehlt ⟨2027, 2, 27⟩ ⟨2027, 8, 31⟩ = false`, und Befund: ‚Für einen Antrag am 31. 8. 2027 reicht
die Frist bis zum 28. 2. 2027 zurück.‘ Die Gegenlesart (vorwärts: 28. 2. plus sechs Monate = 28. 8.) in Annahme (1) nennen.

## Klasse 3: Überzogen oder unvollständig

**3.1 `Fragen/LandesVolksbegehren.lean`, die Fragen 2 bis 6.** Die Fragetexte nennen das Land nicht (‚Ein Volksbegehren soll mit genau 10 000
…‘, ‚Ich habe am 1. Dezember 2026 … unterstützt‘, ‚Die Landesregierung will …‘, Einleitungsantrag, Eintragungszeitraum). Die Antworten gelten nur
für ein Land; in Wien etwa reichen 10 000 nicht (§ 131b Abs 1 WStV: 5 v. H.), Kärnten kennt keine Sechsmonatsfrist.
Behebung: ‚in Kärnten‘ bzw. ‚in Salzburg‘ in jeden Fragetext setzen.

**3.2 Ebenda, `frage_kaernten_eintragung`.** Zwischen 12. und 20. 3. 2027 liegt kein gesetzlicher Feiertag; die Frage setzt einen voraus. Auch
der Verlautbarungstag (5. 1. 2027), von dem das ‚wäre zulässig‘ abhängt (§ 8 Abs 3), fehlt im Text.
Behebung: Beginn Freitag, 22. 10. 2027, neun Tage wegen des 26. 10., Ende Samstag, 30. 10.; Verlautbarung 2. 8. 2027 im Fragetext nennen und in
beiden Gliedern des Satzes verwenden; `randtag_samstag` ebenso.

**3.3 `KtnVbegG`, `laengeEintragungszeitraum`, Annahmen (3) und (4).** § 8 Abs 2: „grundsätzlich auf acht aufeinanderfolgende Tage“, „verlängert
sich der Eintragungszeitraum entsprechend“. Fest verdrahtet sind zwei Lesarten, deren Gegenlesart fehlt: auch ein Feiertag am Wochenende
verlängert; endet der verlängerte Zeitraum am Samstag, ist er unzulässig (statt sich bis Montag zu verlängern).
Behebung: beide Gegenlesarten und ‚grundsätzlich‘ (Ausnahmen möglich, nicht abgebildet) in den Annahmen nennen.

**3.4 `KtnVbegG`, `kostenbeitrag`, Befund 1.** Die Überschrift sagt ‚ein Fall ist nicht geregelt‘. Ungeregelt sind auch Nichtzulassung (§ 4
Abs 2, 3) und Fristablauf ohne Einleitungsantrag (§ 4 Abs 7). Zudem gibt `.keinVolksbegehren` `verfallen`, ohne die Anfechtung zu nennen: § 17
sieht vor, dass der VfGH (Art 141 Abs 1 lit h B-VG) anders entscheiden kann; was dann mit dem Beitrag geschieht, sagt § 3 Abs 7 und 8 nicht.
Behebung: Überschrift ‚… und nicht jeder Fall ist geregelt‘, die drei Fälle nennen; unter ‚Nicht modelliert‘ die Entscheidung des VfGH.

**3.5 `KtnVbegG`, Kopf ‚Rechtsprechung‘.** ‚VfGH, Justiz, LVwG; Rechtssätze und Entscheidungstexte‘ liest sich als sechs Abfragen. Belegt sind
VfGH-Rechtssätze, Justiz-Rechtssätze, LVwG-Entscheidungstexte zum Gesetzesnamen und VfGH-Entscheidungstexte zum Wort ‚Volksbegehren‘ (dort ein
Treffer zum Vorarlberger Gesetz).
Behebung: genau diese Abfragen nennen, mit dem einen Treffer.

## Klasse 4: Text

* **4.1 Satzzählung Kärnten.** § 8 Abs 2 hat nur zwei Sätze. Die Samstag/Sonntag-Regel ist Satz 1 (nicht 2), die Feiertagsregel Satz 2 (nicht
  3): `laengeEintragungszeitraum`, `randtagenZulaessig`, `randtag_samstag`, Beispiel ‚Beginn‘.
* **4.2 Satzzählung Salzburg.** In § 18 Abs 3 ist „Jeder Antragsteller …“ Satz 5 und „Es zählen nur …“ Satz 6 (nicht 6 und 7): Zitatliste,
  `zaehlt`, `zaehltAm`, ‚Nicht modelliert‘.
* **4.3 `KtnVbegG`, Befund ‚Abs. 5‘.** Der Verweis geht nicht ‚ins Leere‘, er trifft den falschen Absatz (Abs 5 besteht). Behebung: ‚zeigt auf
  den falschen Absatz‘. Nach Prüfung der Fassungsgeschichte gehört der Fund nach AGENTS.md 8a als `site/fehler/…` erfasst.
* **4.4 `Prüfblatt`.** Alle drei Köpfe verweisen auf ein ‚Prüfblatt, Tabelle 3‘, das es im Repository nicht gibt. Behebung: Verweis streichen.
* **4.5 `WrVbegG`, ‚Geltungsbeginn‘.** ‚Für 2014 bis April 2016 ist die Aussage des Modells daher ohne Geltungsbeginn zu lesen‘ widerspricht dem
  `none` der `…Am`-Funktionen. Behebung: ‚… gibt das Modell keine Antwort.‘
* **4.6 `SbgVAVbG`, Annahme (1).** Zwei Sätze über den ‚Einbringungstag‘ und den ‚Tag der Bestätigung‘ widersprechen dem ersten (‚zählt nicht‘)
  halb. Behebung: nur ‚Am Einbringungstag bestätigt zählt nicht; der Tag sechs Monate davor zählt mit (Lesart).‘
* **4.7 ‚Nicht modelliert‘.** Wien: § 6 Abs 3 (beim Magistrat verwahrte Erklärungen werden hinzugerechnet) fehlt. Salzburg: § 19 Abs 1 und die
  Anlagen stehen doppelt; ‚Anspruch auf Bescheid und Einspruch (§ 16 Abs 2)‘ betrifft den Bescheid über das Abstimmungsergebnis, nicht den nach
  § 19 Abs 2. Kärnten: ‚Übergangsbestimmungen des § 22 Abs 4 … zu Anträgen vor dem 1. Juli 2025‘: Abs 4 betrifft gesammelte
  Unterstützungserklärungen, nicht Anträge.
* **4.8 Schlüsselsätze.** `kostenbeitrag_betrag` (500 · 100) und `anmeldung_zurueck_ungeregelt` entfalten nur eine Definition und sollten nicht in
  der Modultabelle stehen (AGENTS.md 3.2). In `frage_kaernten_kostenbeitrag` statt ‚Auch das‘: ‚Ja, dann verfällt er (§ 3 Abs 8 Z 1).‘

## Blinde Antworten (vor dem Lesen der Module)

| Frage | eigene Antwort | Modell |
|---|---|---|
| 1 Kostenbeitrag zurück (K) | Ja (§ 3 Abs 7 Z 1; ‚Abs. 5‘ meint Abs 6) | Ja |
| 2 1 999 Erklärungen (K) | Nein (2 000, § 5 Abs 3) | Nein |
| 3 Fr 12. 3. 2027, neun Tage (K) | Nein (Ende Sa 20. 3.); im Zeitraum kein Feiertag | Nein |
| 4 1. 12. 2026 / 1. 6. 2027 | Ja in Salzburg (letzter Tag des Fensters; Rückrechnung als Lesart) | Ja |
| 5 genau 10 000 | Ja in Salzburg | Ja |
| 6 Di 1. 6. 2027 | Nein in Salzburg (kein Ruhetag) | Nein |
| 7 1. 3. 2025 / 2. 3. 2026 (W) | Nein nach § 32 Abs 2 AVG; wegen Sonntag 1. 3. 2026 ist § 33 Abs 2 als Gegenlesart zu nennen | Nein |
| 8 zwei Bevollmächtigte (W) | Nein (drei bis sechs) | Nein |

Grenzen: Kärnten 7 499/7 500, 1 999/2 000; neun Wochen: Verlautbarung 5. 1. 2027, frühestens 10. 3. (64. Tag; 63. Tag als Gegenlesart); sechs
Monate: Ende 5. 7. 2027 zulässig, 6. 7. nicht. Salzburg 9 999/10 000; Verlautbarung 25. 5. für den 6. 6.; Stichtag plus 21 Tage ohne
Verschiebung. Wien 2/3 und 6/7; 5 v. H. abgerundet. Alle wie im Modell.

## Erledigung

| Befund | Erledigung |
|---|---|
| 2.1 | Befundeintrag neu gefasst |
| 2.2 | Frage auf Werktage gelegt, Gegenlesart § 33 Abs 2 AVG in den Annahmen |
| 2.3 | Anlage 7, Art II Abs 3 als Voraussetzung genannt |
| 2.4 | `zaehlt_klemmregel` prüft jetzt einen geklemmten Tag |
| 3, 4 | Fragen mit Land und Verlautbarungstag, Gegenlesarten, Zählung der Sätze und Abfragen berichtigt. Keine eigene Fehlerseite zum Verweis auf Abs 5: als offene Lesart im Modulkopf |
| Nachtrag zu 2.2 (Endprüfung) | `erklaerungZaehlt` ist jetzt eine `Wertung`: `offen` bis zum nächsten Werktag, wenn der Jahrestag auf einen freien Tag fällt (`jahrestag_am_sonntag_offen`), und wo Vorwärts- und Rückrechnung auseinandergehen (`jahresfrist_rueckwaerts`); vorher ein festes Ja oder Nein |
