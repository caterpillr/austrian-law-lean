# Semantisches Review: K-AGO, Mandat, Ausschüsse, Fragerecht (28. Dezember 2026)

Keine Rechtsauskunft.

## Umfang

`AustrianLawLean/KtnAGO/Mandate.lean`, `Ausschuesse.lean`, `Fragerecht.lean` und `AustrianLawLean/Fragen/KtnGemeindeorgane.lean`
(§§ 19 bis 21, 26, 29 bis 34, 41 bis 50 K-AGO). Zuerst wurden alle Fragen und Grenztage nur aus Wortlaut, Übergangsbestimmungen
und Signaturen beantwortet, danach Code und Prüfblatt verglichen. Zusätzlich im RIS gelesen: §§ 24, 27, 28, 37, 40 und die
künftige Fassung des § 26 (Stichtag 1. Mai 2027, `LKT40017174`). Judikaturabfrage wiederholt (‚GdO Allg Krnt 1998 §26‘, VfGH,
nur Rechtssätze): 0 Treffer, wie angegeben. Kein Build.

Die neun Antworten der Fragendatei und die Grenztage (§ 21: 28./31. März und 11. April 2027; § 31: 15. März; § 41a: 11. Mai;
§ 43: 11. Mai 2026 offen; § 29 Abs 11: 16. März; § 26: kein Ergebnis ab 1. März 2027) stimmen mit der unabhängigen Lösung
überein. Die Wortlautzitate der drei Köpfe stehen im Normtext.

## Funde

Klassen: 1 falsches Ergebnis oder falsche Aussage, 2 irreführend oder fehlende Voraussetzung, 3 kleiner, 4 Prosa.

### 1 (Klasse 1): Zweite Sitzung wird als „nein“ gerechnet

`Mandate.lean`, `aufloesungBeschlossen`; `Fragerecht.lean`, `geschaeftsordnungBeschlossen`. Beide prüfen nur die
Beschlussfähigkeit der ersten Sitzung (zwei Drittel, § 37 Abs 1). In der zweiten Sitzung genügt die Hälfte (§ 37 Abs 2), und
§ 20 Abs 2 spricht von den „in beschlußfähiger Anzahl Anwesenden“. Beispiel: `aufloesungBeschlossen 12 12 23 true` ergibt
`.nein`, obwohl in einer zweiten Sitzung 12 von 23 beschlussfähig sind und 12 Ja-Stimmen reichen.
Vorschlag: Parameter `zweiteSitzung` und `KtnAGO.Vorstand.beschlussfaehig` verwenden; je ein Beispiel.

### 2 (Klasse 2): § 26 Abs 5a Satz 2 als Lesart fest verdrahtet

`Ausschuesse.lean`, `abs5a`. Satz 2 („Sind alle Gemeinderatsparteien im Gemeindevorstand vertreten, so kommt das Recht …“ der
Partei mit zwei oder mehr Mitgliedern und dem geringsten Anteil) wird nur angewandt, wenn der Auslöser des Satzes 1 vorliegt. Dann
ergibt er aber stets wieder `p`, hat also im Modell keine eigene Wirkung. Liest man ihn für sich, scheidet eine Partei mit einem
Mandat aus. Beispiel: `⟨1,8,900,true,true,3,true⟩, ⟨2,2,300,true,true,2,false⟩, ⟨3,1,100,true,true,1,false⟩`: Modell
`zusteht 3`, andere Lesart Partei 2. Die Lesart steht nicht unter ‚Lesarten‘.
Vorschlag: in diesem Fall `nichtGeregelt`, oder die Lesart nennen und mit dem Beispiel zeigen.

### 3 (Klasse 2): § 26 Abs 3 bis 5a ohne die Voraussetzung „alte Amtsperiode“

`Ausschuesse.lean`, `in26`, Abschnitt ‚Geltungsbeginn‘; `frage_ktn_obmann_kontrolle`. Die neue Fassung gilt „mit Beginn der auf
die Kundmachung … folgenden Amtsperiode des Gemeinderates“. Wo nach der Kundmachung von LGBl. Nr. 104/2022 gesondert gewählt
wurde, hat diese Amtsperiode schon vor 2027 begonnen; das Modell antwortet dort mit der alten Regel. Umgekehrt dauert die alte
Amtsperiode nach § 20 Abs 1 bis zum Zusammentritt des neuen Gemeinderates (bis April 2027), nicht bis 28. Februar; `none` ist dort
nur vorsichtig.
Vorschlag: Annahme ‚Amtsperiode aus der allgemeinen Wahl 2021, kein seither neu gewählter Gemeinderat‘ im Kopf und in der
Antwort nennen (oder als Eingabe führen).

### 4 (Klasse 2): Köpfe behaupten einen Stichtag, den viele Funktionen nicht haben

Alle drei Köpfe (‚Geltungsbeginn‘): „Jede Funktion nimmt den Stichtag … mit `none`“ bzw. „die Funktionen zu § 26“. Ohne
Stichtag sind etwa `aufloesungBeschlossen`, `tagesordnungZulaessig`, `vorsitzErsteSitzung`, `mandatEndet`, `erweiterung`,
`weiteresKontrollmitglied` (entfällt in der neuen Fassung in § 26 Abs 2), `veraenderungZulaessig`, `amtEndetImAusschuss`,
`stammRahmen`, `bezuege`, `ruht`, `verlangenZulaessig`.
Vorschlag: Satz auf die Funktionen mit Stichtag einschränken und die übrigen als zeitlos gerechnet ausweisen.

### 5 (Klasse 2): § 29 Abs 6 ohne „nicht während des vollen Monats“

`Fragerecht.lean`, `anteiligerBezug`. Für 31 Tage liefert die Funktion 31/30 des Bezuges, für einen vollen Februar 28/30. Der Text
gilt nur bei Ausübung nicht während des vollen Monats.
Vorschlag: Eingabe `vollerMonat` (dann der ganze Bezug).

### 6 (Klasse 2): § 48 Abs 2 unvollständig

`Fragerecht.lean`, `anfrageZulaessig`. Verlangt ist „nur eine konkrete, kurzgefaßte Frage“. „Konkret“ und „kurzgefasst“ fehlen;
die Funktion sagt dennoch `some true`.
Vorschlag: zwei Wertungen mit Voreinstellung `.offen`, Ergebnis `Wertung`.

### 7 (Klasse 2): § 27 Abs 3 beim Mandatsverlust übergangen

`Mandate.lean`, `verlustGrund`; `frage_ktn_fehlen`. Nach § 27 Abs 3 hat der Bürgermeister ein säumiges Mitglied schriftlich unter
Hinweis auf § 31 Abs 1 lit c zum Erscheinen bei der nächsten Sitzung aufzufordern. Ob der Verlustgrund diese Aufforderung
voraussetzt, ist offen; das Prüfblatt führt § 27 als ‚no effect‘, das Modul nennt ihn nicht.
Vorschlag: unter ‚Lesarten‘ oder ‚Nicht modelliert‘ nennen (oder Eingabe `aufgefordert`, ohne sie `offen`) und in der Antwort
erwähnen.

### 8 (Klasse 3): Lose vor Abs 5a

`Ausschuesse.lean`, `obmann`. Bei mehreren vorläufig Berechtigten geht es ohne `abs5a` ins Los. Zwei Vorstandsparteien mit je zwei
Mandaten, gleichem Anteil und gleichen Stimmen neben einer Ein-Mandats-Partei außerhalb ergeben `los`, obwohl jede für sich in die
Lücke von `luecke_abs5a` fiele. Vorschlag: dann `nichtGeregelt`.

### 9 (Klasse 3): Lücke nach Abs 5a ohne Gegenlesart

`Ausschuesse.lean`, ‚Befunde‘, `luecke_abs5a`. Möglich ist auch, dass das Recht mangels Empfängers bei der Partei nach Abs 5
bleibt. Vorschlag: als Gegenlesart nennen.

### 10 (Klasse 3): `nie_buergermeisterpartei` deckt das Los nicht

Der Docstring sagt „in keinem Fall“, der Satz spricht nur über `.zusteht`. Vorschlag: auch für die Ids in `.los` beweisen.

### 11 (Klasse 3): § 26 Abs 1, 5b, 8 nach dem 28. Februar 2027

`groesseZulaessig`, `ersteSitzungZulaessig`, `nachwahlRechtzeitig`, `kontrollGroesse`. Die künftige Fassung (`LKT40017174`) lässt
Abs 1, 5b, 8 und 12 unverändert; der Kopf sagt, sie sei nicht gelesen. Vorschlag: Kopf berichtigen, für diese Absätze weiter
antworten (oder das `none` begründen).

### 12 (Klasse 3): § 29 Abs 11 Satz 2 ohne Abs 12

`Fragerecht.lean`, `ruht`. Ergibt auch für den Bürgermeister nach Abs 12 `.ja`; Abs 11 gilt dort nicht. Vorschlag: Eingabe
`ausnahmeAbs12` wie in `vertretung`.

### 13 (Klasse 3): § 41a, Sonntag am Ende der Wartefrist

`fristSetzbar`. Am Ende hängt eine Handlung; die Lesart ‚nicht verschoben‘ steht ohne Gegenlesart (10. Mai 2026 ist ein Sonntag,
nach der Gegenlesart wäre am 11. Mai noch `offen`). Vorschlag: Gegenlesart nennen oder `offen`.

### 14 (Klasse 3): `aufrufbar` sagt mehr, als geprüft ist

Nur § 48 Abs 5; Anwesenheit des Fragestellers (§ 49 Abs 2) und 60 Minuten (§ 46 Abs 2) fehlen. Vorschlag: im Docstring nennen.

### 15 (Klasse 3): § 29 Abs 3, „in seiner Sitzung“

`sitzungsgeld`, `frage_ktn_sitzungsgeld_obmann`. Dass das doppelte Ausmaß nur für Sitzungen des eigenen Ausschusses gilt, sagt der
Text nicht; die Antwort behauptet es. Vorschlag: als Lesart führen oder den Zusatz streichen.

### 16 (Klasse 3): Randeingaben in Mandate

`wahlUnterbleibt` ergibt `true` auch, wenn der Wahlabschnitt vor der Auflösung endete. `aufloesungBeschlossen` prüft „vor Ablauf
des Wahlabschnittes“ nicht. `verlustGrund` bejaht am 15. Jänner 2027 einen Zeitraum, der erst am 10. März endet.
`einberufungRechtzeitig` sagt bei späterer Nichtigerklärung rückwirkend `.nein`. Vorschlag: abfangen oder als Annahme nennen.

### 17 (Klasse 3): „abgelegt, oder verweigert“

`geloebnisAbgelegt`. `false` heißt auch ‚noch nicht abgelegt‘ (später Eintretende, § 21 Abs 5); verweigert ist nicht dasselbe.
Vorschlag: Docstring ändern.

### 18 (Klasse 3): Reichweite der Judikaturabfrage

`Ausschuesse.lean` ‚Rechtsprechung‘: § 34 wurde nach der Liste in `Mandate.lean` nur bei der Justiz gesucht. `Fragerecht.lean`: §§ 43
und 47 bis 50 wurden nicht abgefragt (steht nur im Prüfblatt). Vorschlag: so angeben oder nachholen.

### 19 (Klasse 4): Prosa

* `sitzungsgeld`: „§ 29 Abs 2 Satz 8“ ist Satz 5; `sitzungsgelderJeSitz`: „Satz 3“ ist Satz 2.
* `ersteSitzungRechtzeitig`: Der Text verlangt eine Einberufung, sodass der Gemeinderat binnen sechs Wochen „zusammentreten kann“;
  der Docstring verkürzt das.
* Beispiel zur Wahl am 28. Februar 2027: „offen bzw. nach dem verschobenen Ende verspätet“ ist unklar; 29. und 30. März sind offen,
  ab 31. März nein.
* `frage_ktn_obmann_kontrolle`: Die Antwort spricht von der nicht vertretenen Partei mit zwei Mandaten, die in der Frage nicht
  vorkommt; der Sachverhalt des Beispiels gehört in die Frage.
* `frage_ktn_verzicht_bedingung`: der 3. Mai 2027 steht nur in der Antwort.
* `frage_ktn_haftung_uebertragen`: „Verkauf“ ist enger als „Veräußerung“, bei den Darlehen fehlen die Leasingverträge.

## Erledigung

| Fund | Erledigt |
| --- | --- |
| 1 | Geändert: `aufloesungBeschlossen` und `geschaeftsordnungBeschlossen` nehmen `zweiteSitzung` und verwenden `KtnAGO.Vorstand.beschlussfaehig`; Beispiele. |
| 2 | Geändert: neuer Ausgang `Ergebnis.lesartenOffen`; Lesart im Kopf von `Ausschuesse.lean`; Beispiel. |
| 3 | Annahme im Kopf von `Ausschuesse.lean` genannt. |
| 4 | Die Sätze zum Geltungsbeginn in den drei Köpfen sind auf die Funktionen mit Stichtag eingeschränkt. |
| 5 | `anteiligerBezug` nimmt `vollerMonat`. |
| 6 | `anfrageZulaessig` nimmt `konkret` und `kurzgefasst` als Wertungen und liefert eine Wertung. |
| 7 | Feld `Mitglied.aufgefordert`; ohne Aufforderung `offen`; § 27 Abs 3 im Kopf zitiert, Lesart genannt. |
| 8 | Gleichstände, auf die Abs 5a trifft, ergeben `lesartenOffen`. |
| 9 | Gegenlesart zu `luecke_abs5a` im Kopf. |
| 10 | Docstring von `nie_buergermeisterpartei` eingeschränkt: Er spricht nur über zugeschriebene Wahlvorschläge. Für das Los wird nichts bewiesen. |
| 11 | Kopf berichtigt (nicht modelliert). Das `none` ab 1. März 2027 bleibt auch für unveränderte Absätze, mit dieser Begründung im Kopf. |
| 12 | `ruht` nimmt `ausnahmeAbs12`. |
| 13 | Gegenlesart im Kopf von `Fragerecht.lean`. |
| 14 | Docstring von `aufrufbar` nennt, was nicht geprüft ist. |
| 15 | Als Lesart geführt, Antwort der Frage angepasst. |
| 16 | `wahlUnterbleibt` ergibt für eine Auflösung nach Ende des Wahlabschnittes `none`. Die übrigen Funktionen beantworten nur die benannte Voraussetzung: `aufloesungBeschlossen` den Beschluss, `verlustGrund` den eingegebenen Zeitraum, `einberufungRechtzeitig` die Frist zum eingegebenen Stand der Wahl. Keine Änderung. |
| 17 | Docstring von `geloebnisAbgelegt` berichtigt. |
| 18 | Nachgeholt: §§ 34, 43 und 47 bis 50 bei VwGH, VfGH und LVwG. VwGH Ra 2018/05/0218 ist mit `uebertragbar` vereinbar und steht im Kopf; die übrigen Treffer betreffen die modellierten Regeln nicht. |
| 19 | Satznummern, Docstrings und Fragen berichtigt. |
