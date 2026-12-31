# Semantische Prüfung: Gleichbehandlungsorgane in Burgenland, Tirol und Kärnten

**Zum Umfang dieses Beitrags:** Die Teile zu Burgenland und Kärnten, die dieser Bericht behandelt, sind nicht enthalten (sie werden in einem eigenen Beitrag geführt). Enthalten ist Tirol: `AustrianLawLean/TirGlBG/Kommissionen.lean` und `AustrianLawLean/Fragen/GleichbehandlungsorganeTirol.lean`.


Keine Rechtsauskunft. Siehe README.

Geprüft: `AustrianLawLean/BgldGlBG/Organe.lean`, `AustrianLawLean/TirGlBG/Kommissionen.lean`, `AustrianLawLean/KtnLGlBG/Organe.lean`,
`AustrianLawLean/Fragen/GleichbehandlungsorganeLaender.lean`. Zuerst wurden die Fragen und Grenztage nur aus Signaturen und
Gesetzestext beantwortet, dann mit den Modellen verglichen. Keine neue RIS-Abfrage, kein Lean-Build. Während der Prüfung kamen
in den Dateien § 47 Bgld. GADG und § 70 K-LGlBG dazu; sie sind nur kurz durchgesehen (siehe 4.6).

Die sieben Antworten (Ja/Nein) passen zum Gesetzestext, mit den Einschränkungen in 2.4, 3.1 und 4.5.

## Klasse 1: verdrehte Ungleichungen, falsche Rundung

Keine Funde.

## Klasse 2: sachliche Widersprüche

### 2.1 `BgldGlBG.altesOrganImAmtBgld`: erloschene Organe bleiben „im Amt“
Der Doc-Kommentar fragt nach der „Kommission, Beauftragte[n] oder Antidiskriminierungsstelle“, die Funktion liefert für alle
`!neuBestellt`. Nach § 67 Abs 4 und 5 enden die Antidiskriminierungskommission und die Antidiskriminierungsbeauftragten mit dem
Inkrafttreten, nach § 67 Abs 6 auch die Gleichbehandlungsbeauftragten für die KRAGES. Gegenbeispiel:
`altesOrganImAmtBgld false ⟨2027, 6, 1⟩ = some true` gilt nach dem Kommentar auch für diese Organe.
**Vorschlag:** ein Argument für das Organ (`kommission`, `beauftragteLand` bleiben bis zur Neubestellung; `antidiskriminierungsKommission`,
`antidiskriminierungsBeauftragte`, `beauftragteKrages` ergeben `some false`), dazu Beispiele und `@key` zu Abs 4 bis 6.

### 2.2 `KtnLGlBG.vorrangKtn`: Übergang des § 79 Abs 15 fehlt
§ 41 findet keine Anwendung auf die Aufnahme zu Gemeinde oder Gemeindeverband, wenn am 1. 1. 2022 bereits ausgeschrieben war; es
gilt § 26 K-LGBG. Die Funktion sieht nur den Tag der Aufnahme: Ausschreibung 2021, Aufnahme 2022 ergibt eine Antwort nach neuem
Recht. Weder Eingabe noch „Nicht modelliert“ nennen das.
**Vorschlag:** Eingabe `altAusgeschrieben : Bool` (nur für die Aufnahme) mit Ergebnis `none`, oder ausdrücklich unter „Nicht modelliert“.

### 2.3 `BgldGlBG.beauftragteImAmtBgld`: der Jahrestag ist still entschieden
Mit `neueBestellt = true` ergibt der Tag des siebten Jahrestags `some false`. Ob die Funktionsperiode mit Beginn oder mit Ablauf
dieses Tages endet, sagt § 53 Abs 4 nicht (nach § 902 Abs 2 ABGB liefe sie bis zum Ablauf des Jahrestags). `evaluierungUeberfaelligTir`
und `TirGlBG.nachAblaufImAmtTir` lassen solche Tage offen.
**Vorschlag:** Ergebnis `none` bzw. `offen` am Jahrestag, wenn schon neu bestellt ist.

### 2.4 `BgldGlBG.vorrangFrauenBgld` und `frage_bgld_vorrang`: § 18 Abs 3 reicht weiter als sein Wortlaut
Abs 3 schließt nur „Abs. 1“ (das Hinwirkungsgebot) aus. Zu Abs 5 und 6 sagt das Gesetz nur, dass solche Verwendungen beim
Vergleich der Ausgewogenheit nicht zu berücksichtigen sind (Abs 5 Satz 3, Abs 6 Satz 2). Das Modell gibt `.nein`, und die Antwort
behauptet „gilt der Vorrang nicht (§ 18 Abs 3)“.
**Vorschlag:** den Ausschluss als Lesart nennen (mit Gegenlesart) oder `.offen` liefern; den Satz in der Antwort entsprechend
ändern.

### 2.5 `BgldGlBG.beauftragteHindernisseBgld`: offene Eignung wirkt wie Eignung
`geeignet = .offen` ergibt dieselbe leere Liste wie `.ja` (so auch im Beispiel). Das presst eine Wertung in ein Ja.
**Vorschlag:** eigener Eintrag `eignungOffen` in `BeauftragtenHindernis` oder Ergebnis mit drei Ausgängen. Außerdem nennt § 53 Abs 2
die „notwendigen Kenntnisse und Erfahrungen“ als eigene Voraussetzung; sie ist weder Eingabe noch ausgewiesen.

### 2.6 `TirGlBG.Kommissionen`, Kopf „Ende der Fristen“: 30. Juni wird nicht verschoben
Der Kopf sagt, auch der 30. Juni werde „mit und ohne Verschiebung“ gerechnet und sei dazwischen `offen`.
`berichtsfristAntidiskrTir` gibt ein festes Datum zurück (30. 6. 2029 ist ein Samstag).
**Vorschlag:** „30. Juni“ aus dem Satz streichen und die fehlende Verschiebung nennen, oder eine Funktion mit
`rechtzeitigMitOderOhneVerschiebung`.

## Klasse 3: überzogene Behauptungen, fehlende Voraussetzungen

### 3.1 `TirGlBG.kommissionMaengelTir`, `mindestFrauenTir`, `frage_tir_kommission`
§§ 39 Abs 5, 57 Abs 3 und 58 Abs 3 zählen **stimmberechtigte** Mitglieder und Ersatzmitglieder. Die Doc-Kommentare sagen nur
„Mitglieder und Ersatzmitglieder“; wer die beratende Beauftragte mitzählt, erhält ein falsches Ergebnis. Dass Mitglieder und
Ersatzmitglieder zusammengezählt werden, ist eine Lesart ohne Beispiel für die Gegenlesart.
**Vorschlag:** „stimmberechtigt“ in Kommentaren und Antwort; die Lesart mit einem Beispiel zeigen oder `offen` führen.

### 3.2 `BgldGlBG.selbstBestellungBgld`: § 48 Abs 8 Satz 2 fehlt
Das Vorschlagsrecht der Interessenvertretungen (Bürgermeister-Sitz) erlischt nach vier Wochen. Der Satz steht unter `@key … abs8`,
ist aber weder modelliert noch ausgewiesen. **Vorschlag:** unter „Nicht modelliert“ nennen oder eine Funktion dafür.

### 3.3 `BgldGlBG.kontaktpersonHindernisseBgld`
Für die gemeinsame Kontaktperson verlangt § 57 Abs 1 Satz 2 auch denselben Rechtsträger und dass die Lösung den Zielen „am besten
entspricht“; der Kommentar sagt nur, man prüfe jede Dienststelle. Der Vorschlag der Gleichbehandlungskommission (§ 57 Abs 2) ist
keine Eingabe und nicht ausgewiesen. **Vorschlag:** beides im Kommentar und unter „Nicht modelliert“.

### 3.4 `BgldGlBG.bestellungImUebergangBgld`: § 67 Abs 1
Für Kontaktpersonen gilt die Dreimonatsfrist nur, wenn die Funktionsperiode der Kontaktfrau beim Inkrafttreten bereits endet.
Sonst üben die Kontaktfrauen ihre Funktion bis zum Ablauf aus (Satz 1). Die Funktion steht ohne diese Bedingung unter
`@key … abs1`, und „Nicht modelliert“ nennt Satz 1 nicht. **Vorschlag:** Bedingung im Kommentar, Fortdauer der Kontaktfrauen
ausweisen.

### 3.5 `KtnLGlBG.vorrangKtn`: nicht geregelter Fall wird „nein“
`unterrepraesentiertKtn` liefert bei `gesamt = 0` und bei `frauen > gesamt` `none`; `vorrangKtn` macht daraus `some .nein`.
**Vorschlag:** in diesen Fällen `none` (nur die genaue Hälfte ergibt „nein“).

### 3.6 Alte Kommissionen im Übergang
`senatEinsBesetzungKtn ⟨2022, 1, 1⟩` nennt die neue Besetzung, obwohl nach § 79 Abs 2 die alten Mitglieder bis zur Neubestellung im
Amt blieben; der Kopf erwähnt das nicht. `kommissionMaengelTir` misst ebenso eine nach § 88 Abs 3 weiter amtierende alte Kommission
an den neuen Zahlen. **Vorschlag:** beides als Annahme („neu bestellte Kommission“) in Kopf und Kommentar.

## Klasse 4: kleinere Unschärfen

* 4.1 `aktionsplanEndeTir` („letzter Tag“) und `programmTermineBgld` (Ende): Beginn 1. 1. 2027 ergibt den 1. 1. 2037. Ein Zeitraum,
  dessen erster Tag der 1. 1. 2027 ist, endet mit dem 31. 12. 2036. **Vorschlag:** die Bedeutung von `beginn` nennen oder den
  Randtag offen führen.
* 4.2 Kopf von `BgldGlBG.Organe` („Ruhen“): Der Ausbildungsdienst hat in `TirGlBG.Ruhensgrund` keinen eigenen Fall
  (`praesenzOderZivildienst`), die vorläufige Suspendierung ebenso nicht. **Vorschlag:** im Kommentar von `funktionRuhtBgld` sagen,
  welcher Fall dafür steht.
* 4.3 Kopf von `TirGlBG.Kommissionen`: „davor beantwortet das Modell die Fristen mit `none`“ gilt nicht für `aktionsplanEndeTir`,
  `evaluierungUeberfaelligTir`, `funktionsablaufAntidiskrTir`, `verzichtWirksamTir`.
* 4.4 Nicht ausgewiesen: Anhören der Beauftragten (§ 19 Abs 1 Bgld.), Qualifikationen der ständigen Mitglieder (§ 54 Abs 2
  K-LGlBG), erster Bericht binnen zwei Jahren (§ 79 Abs 13 K-LGlBG), Herkunft der Mitglieder nach § 39 Abs 2 lit a und § 57 Abs 2
  lit b Tir. GlBG.
* 4.5 `frage_tir_antwort`: „Ihr Vorschlag an eine Gemeinde …, gerichtet von der Antidiskriminierungsbeauftragten“ ist
  widersprüchlich. **Vorschlag:** „Die Antidiskriminierungsbeauftragte hat einer Tiroler Gemeinde einen Vorschlag übermittelt …“.
* 4.6 `KtnLGlBG.funktionRuhtKtn`: `karenzurlaub` hat keine Daten und bleibt auch bei höchstens drei Monaten `offen`, obwohl dann
  jede Lesart „nein“ ergibt. **Vorschlag:** `von` und `bis` mitführen. Zu § 47 Bgld. GADG kein Fund.

## Erledigung

| Fund | Was geschah |
| --- | --- |
| 2.1 | `BgldGlBG.altesOrganImAmtBgld` nimmt das Organ; Antidiskriminierungskommission, -beauftragte und KRAGES-Beauftragte sind nicht im Amt. |
| 2.2 | `KtnLGlBG.vorrangKtn` hat die Eingabe `ausschreibungVor2022` (§ 79 Abs 15), dann `none`. |
| 2.3 | `beauftragteImAmtBgld`: Jahrestag bei Neubestellung ist `none`. |
| 2.4 | `vorrangFrauenBgld`: bei unverzichtbarem Geschlecht `offen`; Frage geändert. |
| 2.5 | Eintrag `eignungOffen`; Kenntnisse und Erfahrungen im Docstring. |
| 2.6 | Kopf berichtigt; `berichtRechtzeitigAntidiskrTir` und `taetigkeitsberichtRechtzeitigBgld` rechnen die Verschiebung als offene Lesart. |
| 3.1 | „stimmberechtigte“ und die Lesart des Zusammenzählens im Kopf; Frage geändert. |
| 3.2 | `vorschlagsrechtErloschenBgld` (§ 48 Abs 8 Satz 2). |
| 3.3, 3.4 | Grenzen im Docstring und unter „Nicht modelliert“. |
| 3.5 | Leerer oder unmöglicher Bereich: `none`. |
| 3.6 | Annahme (neu bestellte Kommissionen) in beiden Köpfen. |
| 4.1 bis 4.4 | Docstrings, Kopf und „Nicht modelliert“ ergänzt. |
| 4.5 | Frage neu formuliert. |
| 4.6 | `karenzurlaub` führt `von` und `bis`; bis drei Monate `nein`, darüber `offen`. |
