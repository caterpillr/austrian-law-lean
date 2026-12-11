# Semantisches Review vom 11. Dezember 2026: BTVG, Volltexte der Entscheidungen und Wertung der Zurückbehaltung

Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`, `AGENTS.md` Abschnitt 3 und 4. Gegenstand ist die eine Änderung an
`AustrianLawLean/BTVG/Ratenplan.lean`, `AustrianLawLean/BTVG/Ruecktritt.lean`, `AustrianLawLean/Fragen/Bautraeger.lean` und
`AustrianLawLean/Faelle/Neubauwohnung.lean`: (a) was die Volltexte der OGH-Entscheidungen sagen, (b) die Eingabe
`maengelTragenZurueckbehaltung : Wertung` statt `maengelUnbehoben : Bool` in `zahlungVerlangbar`, (c) § 1 Abs 1 Satz 2 und Abs 2,
der zeitliche Geltungsbereich (§ 18 Abs 6, 7) und weitere Punkte unter „Nicht modelliert“, (d) RS0017537 im Rücktrittsmodul.

Ein reines Review: Keine Datei des Beitrags wurde geändert, es gab keinen Commit. Quellen waren nur die am 11. 12. 2026
gespeicherten Seiten der RIS-Webseite (ganzes BTVG, Volltexte der Entscheidungen, Trefferlisten der Rechtssätze, RS0017537); es wurde
nichts aus dem RIS geholt. Gebaut habe ich `AustrianLawLean.Faelle.Neubauwohnung` und `AustrianLawLean.Fragen.Bautraeger` mit
`--wfail` (grün), dazu den Namensindex der Bibliothek und `site/build.py --check-only` (ohne Meldung).

## Gesamturteil: übernehmen, mit zwei Klarstellungen und einigen Kleinigkeiten

Alle neuen Wortlaut-Zitate stehen im gespeicherten Quelltext wörtlich und sind der richtigen Entscheidung, dem richtigen
Rechtssatz und dem richtigen Absatz zugeordnet. Daten, Geschäftszahlen und ECLI stimmen. Die Wertung folgt den Regeln aus
`Grundlagen/Wertung.lean` (keine Voreinstellung, Offen-Ausgang, Annahme in Frage und Fall genannt), jeder Ausgang von
`zahlungVerlangbar` wird von einem Beispiel erreicht (Ausnahme: Fund 10), und die Sätze sagen, was ihre Docstrings sagen. Es gibt
keine verdrehte Ungleichung und keinen direkten Widerspruch zwischen Prosa und Code.

Zu klären bleiben zwei Lücken der Köpfe (Klasse 3): ein Teil der eigenen Trennung von Fälligkeit und Mängeln stützt sich auf
Aussagen der Volltexte, die der Kopf als „nicht Modelliertes“ abtut (Fund 1), und der Geltungsbereich des Ratenplans nach § 9 Abs 1
fehlt (Fund 2). Dazu elf Unschärfen der Klasse 4 (Funde 3 bis 13).

Funde: **Klasse 1: 0. Klasse 2: 0. Klasse 3: 2 (Funde 1 und 2). Klasse 4: 11 (Funde 3 bis 13).**

## Geprüft ohne Fund

* **Wortlaut § 1 Abs 1 Satz 2 und Abs 2** (Kopf `Ratenplan.lean`, Zitate): beide Sätze stehen im gespeicherten Gesetzestext genau so.
* **§ 18 Abs 6** (Kopf, „Zeitlicher Geltungsbereich“): Der Text nennt „§§ 1, 4, 5, 6, 7, 8, 9, 10, 12, 13, 14 und 18 Abs. 3“, in
  Kraft am 1. 7. 2008, anzuwenden auf Verträge, die „nach dem 30. Juni 2008 abgeschlossen werden“. Der Kopf gibt das richtig wieder.
  **§ 18 Abs 7** (§ 9 Abs 4 in der Fassung BGBl. I Nr. 58/2010 ab 1. 8. 2010) stimmt ebenfalls. Der Satz „die Gesamte Rechtsvorschrift
  zum 1. 1. 2028 ist gleichlautend“ stimmt: Die beiden gespeicherten Seiten unterscheiden sich nur in Kopf- und Druckzeilen.
* **Aussage zu § 13 Abs 1** (Abschluss eines Bauabschnitts nach dem Fertigstellungsgrad der Hauptanlage, bei mehreren Bauwerken nach
  dem Bauwerk des Anspruchs) und **zu §§ 15 bis 17** (Haftung bei Zahlungen an Dritte, Abtretung, Strafen bis 14 000 und 28 000 Euro):
  stimmen mit dem Gesetzestext.
* **1 Ob 121/14x** (22. 10. 2014, ECLI wie angegeben): Beide wörtlichen Zitate („bei Vorliegen ins Gewicht fallender Mängel … jedenfalls
  die - abgesehen vom Haftrücklassbetrag - (bei vollständiger Fertigstellung fällige) letzte Rate bis zu deren Behebung ‚zurückbehalten‘ kann“;
  das Recht „nicht besteht, wenn der Übernehmer die vom Übergeber angebotene Verbesserung verweigert oder aus unsachlichen Gründen
  unzumutbar verzögert“) stehen im Volltext.
* **4 Ob 128/23m** (4. 4. 2024, ECLI wie angegeben): „insoweit etwas verkürzend der RS0129938“ steht in Rz 9, die Schikane in Rz 17
  (und Rz 19, 20), die Mitwirkung in Rz 21. Der Fall betrifft einen Teil der Rate nach Bezugsfertigstellung (Punkt 5e, 17 %), nach der
  Übergabe noch offen (Rz 1, 5, 6).
* **3 Ob 123/13d** (29. 10. 2013, ECLI wie angegeben): Materialien „RV 312 BlgNR 20. GP 26“ und „Tag vor Eintritt der Fälligkeit“ stehen
  im Volltext (Rz 16.2, 16.4).
* **7 Ob 177/25t** (17. 12. 2025, ECLI wie angegeben): Die Entscheidung ist ein Zurückweisungsbeschluss; der Kopf behauptet nichts
  darüber hinaus. Rz 21 bestätigt die Unabhängigkeit vom Rücktritt (RS0129152 [T1]); Rz 14 trägt die Aussage zur Fertigstellungsanzeige.
* **8 Ob 113/04g** (17. 2. 2005) und RS0119704 (im RIS zuletzt 25. 10. 2018): Daten stimmen.
* **6 Ob 85/04z** (26. 8. 2004): Das wörtliche Zitat „Anders als § 3 KSchG normiert § 5 BTVG in seinem Abs 1 nur einen
  Grundtatbestand für das Rücktrittsrecht und sieht keine Ausnahme für den Ausschluss des Rücktrittsrechtes vor.“ steht im Volltext.
* **RS0017537** (4 Ob 546/92 u. a., ECLI wie angegeben): Rechtssatz und Beisatz T1 (9 ObA 44/08y) sind wörtlich; der Kopf
  kennzeichnet die Übertragung auf § 5 Abs 2 und 3 ausdrücklich als „Anwendung“.
* **Trefferzahlen** der Webseitensuche: 7 (§ 10), 4 (§ 14), 5 (§ 7), 1 (§ 5) stimmen mit den gespeicherten Listen. Die fünf als
  „nicht verwendet“ genannten Rechtssätze sind richtig beschrieben (RS0119705, RS0134749, RS0134750, RS0132311, RS0119706).
* **Wertung:** `zahlungVerlangbar` hat keine Voreinstellung; `offen` ist ein eigener Ausgang (`Verlangbar.offen`), `nein` gibt nur
  dann `ja`, wenn die Wertung entschieden ist. Die Annahme `ja` steht in `rechtsprechung_faellig_heisst_nicht_zahlen`,
  `kaeuferin_maengel`, `frage_letzte_rate_maengel` und im Text von Frage und Fall dort, wo der Leser das Ergebnis liest.
  `verlangbar_ausgaenge` (fünf Teile) entspricht seinem Docstring. Frage 4 und Fall rechnen richtig (98 % von 300 000 € = 294 000 €;
  Plan B bis Fassade 72 %; 9 % nach lit f).

## Funde

Schwere: **Klasse 1** (verdrehte Richtung, falsches Recht), **Klasse 2** (direkter Widerspruch von Prosa und Code oder Quelle),
**Klasse 3** (stille Annahme, Lücke, unmarkierte Lesart), **Klasse 4** (Kleinigkeit).

### Klasse 1 und 2

Keine.

### Klasse 3

**Fund 1: Mängel und Fälligkeit: Die Trennung, auf der `zahlungVerlangbar` beruht, stützt sich auf Aussagen der Volltexte, die der Kopf
als „nicht Modelliertes“ ablegt.**
* Ort: `AustrianLawLean/BTVG/Ratenplan.lean`, Kopf „Rechtsprechung“ (Absatz „Nicht verwendet, weil sie nicht Modelliertes betreffen“,
  nennt RS0119706) und „Nicht modelliert“ (Punkt „Ob ein Bauabschnitt ‚fertiggestellt‘ ist“); `zahlungVerlangbar`, Parameter `faellig`.
* Beleg: `zahlungVerlangbar` nimmt die Fälligkeit aus `pruefen` (also aus der Eingabe `erreicht`) und behandelt Mängel nur über die
  Zurückbehaltung. Das setzt voraus, dass Mängel dem Erreichen eines Bauabschnitts nicht entgegenstehen. RS0119706 („Gewährleistungsansprüche
  sind nicht Gegenstand der Sicherungspflicht“) und 3 Ob 123/13d Rz 10.3 sagen genau das: „also der Annahme der Fertigstellung einzelner
  Bauabschnitte nicht entgegenstehen“; aber: „Zur Frage, welchen Einfluss in diesem Zusammenhang sogenannte gravierende Mängel haben …
  braucht hier nicht Stellung genommen zu werden“. 7 Ob 177/25t Rz 19 lässt dieselbe Frage für lit e offen („ob vorhandene – gravierende
  oder sonstige – Baumängel … der Fälligkeit … zusätzlich entgegenstehen“), das Berufungsgericht hatte sie bejaht (Rz 8).
* Gegenbeispiel: Plan B, `erreicht := some .gesamtanlage`, ein gravierender Mangel: `pruefen` liefert `eingehalten`, `zahlungVerlangbar`
  liefert `ja` (bei Wertung `nein`) oder `zurueckbehaltung`/`offen`. Ob schon die Fälligkeit fehlt, kennt das Modell nicht.
* Vorschlag: In „Nicht modelliert“ einen Punkt: „Ob gravierende Mängel schon den Abschluss eines Bauabschnitts hindern
  (3 Ob 123/13d Rz 10.3, 7 Ob 177/25t Rz 19: offen gelassen; gewöhnliche Mängel hindern ihn nach RS0119706 nicht); das Modell behandelt Mängel
  nur über die Zurückbehaltung.“ RS0119706 dort als gestützte Annahme nennen, nicht als „nicht verwendet“.

**Fund 2: Der Ratenplan gilt nach § 9 Abs 1 nur für den Erwerb von Eigentum, Wohnungseigentum und Baurecht; der Kopf sagt es nicht.**
* Ort: `AustrianLawLean/BTVG/Ratenplan.lean`, Kopf (Zitate und „Nicht modelliert“); `pruefen`.
* Beleg: § 9 Abs 1 (gespeicherter Gesetzestext): „Der Erwerber aus einem Bauträgervertrag über den Erwerb des Eigentums, des
  Wohnungseigentums oder des Baurechts kann auch durch eine ausreichende bücherliche Sicherstellung … in Verbindung mit der Zahlung nach
  Ratenplan (§ 10) gesichert werden.“ Der Kopf zitiert § 2 Abs 1 (auch Bestandrecht, Nutzungsrecht, Leasing) und von § 9 nur Abs 4, nennt
  also die Beschränkung nicht. `pruefen` hat keinen Vertragsart-Parameter und liefert für einen Mietvertrag mit Ratenplan ebenfalls
  `eingehalten`.
* Vorschlag: Punkt unter „Nicht modelliert“: „Der Ratenplan setzt nach § 9 Abs 1 einen Vertrag über Eigentum, Wohnungseigentum oder
  Baurecht voraus; für Bestand- und sonstige Nutzungsrechte (§ 2 Abs 1) ist er so nicht vorgesehen, das Modell prüft es nicht.“

### Klasse 4

**Fund 3: Die Annahme „Vertrag nach dem 31. Juli 2010“ ist strenger als § 18 Abs 7 und nicht als Annahme begründet.**
* Ort: `Ratenplan.lean`, Kopf, Absatz „Zeitlicher Geltungsbereich“.
* § 18 Abs 7 sagt nur, dass § 9 Abs 4 in der Fassung BGBl. I Nr. 58/2010 am 1. 8. 2010 in Kraft tritt; er enthält anders als Abs 6 keine
  Regel zum Abschlusstag. Der Satz „Das Modell setzt einen Vertrag voraus, der nach dem 31. Juli 2010 geschlossen wurde“ ist daher eine
  vorsichtige Annahme, keine Folgerung aus Abs 7. Vorschlag: „§ 18 Abs 7 enthält keine Übergangsregel; das Modell setzt einen Vertrag voraus,
  der nach dem 31. Juli 2010 geschlossen wurde, damit die Fassung nach BGBl. I Nr. 58/2010 sicher gilt.“

**Fund 4: Das Rücktrittsmodul nennt den zeitlichen Geltungsbereich nicht.**
* Ort: `AustrianLawLean/BTVG/Ruecktritt.lean`, Kopf. § 5 gilt in der modellierten Fassung nach § 18 Abs 6 nur für Verträge, die nach dem
  30. Juni 2008 abgeschlossen werden (der Kopf nennt nur „ab 1. 7. 2008“). Ein Satz wie im Kopf von `Ratenplan.lean` fehlt.

**Fund 5: Frage und Fall nennen die Annahme zum Abschlusstag nicht.**
* Ort: `AustrianLawLean/Faelle/Neubauwohnung.lean` („Sachverhalt“) und `AustrianLawLean/Fragen/Bautraeger.lean`. Das Modell gilt (Fund 3)
  nur für Verträge nach dem 31. Juli 2010; weder Fall noch Frage sagen, dass der Vertrag nach diesem Tag geschlossen wurde. Ein Halbsatz
  („Der Vertrag wird 2026 geschlossen“) genügt.

**Fund 6: RS0119704: „Stammfassung 1997“ und „bei Eigentum“ gehen über die Quelle hinaus.**
* Ort: `Ratenplan.lean`, Kopf, Absatz zu RS0119704.
* Der Volltext von 8 Ob 113/04g zitiert § 10 Abs 2 Z 1 mit „30 % des Entgelts, wenn dem Erwerber Wohnungseigentum zu übertragen ist“,
  nicht „bei Eigentum“. Dass es die „Stammfassung 1997“ war, sagt die Entscheidung nicht (sie nennt nur das Inkrafttreten am
  1. 1. 1997); das ist eine Schlussfolgerung. Vorschlag: „zur damals geltenden Fassung (erste Rate 30 % bei Übertragung von
  Wohnungseigentum)“.

**Fund 7: 3 Ob 123/13d: Anwendung und Begründung ungenau.**
* Ort: `Ratenplan.lean`, Kopf, Absatz zu RS0129152.
* Der Kopf sagt, die Entscheidung stütze den Zinsenlauf „auf die Materialien“. Sie folgt zusätzlich dem Wortlaut des § 14 Abs 1, der
  Lehre und der Generalprävention (Rz 16.2). Dass „das so viele Tage sind, wie `rueckforderung` zählt (Fälligkeitstag minus Zahlungstag)“,
  ist eine Rechnung des Beitrags, nicht des Gerichts. Sie stimmt an der Tabelle in Rz 16.4 (Zahlung 29. 6., Fälligkeit 1. 7.: zwei Tage;
  Zahlung am Tag der Fälligkeit: null Tage), sollte aber als Anwendung (Zählung beider Endtage) gekennzeichnet sein.

**Fund 8: Befund „Fällig heißt nicht: jetzt zu zahlen“ schreibt „ins Gewicht fallende Mängel“ dem RS0129938 zu.**
* Ort: `Ratenplan.lean`, Kopf „Befunde“; Kopf „Rechtsprechung“ („nennt den Rechtssatz deshalb ‚insoweit etwas verkürzend‘“).
* Der Wortlaut von RS0129938 sagt „wenn der Bauträger die vorhandenen Mängel nicht behebt“. „Ins Gewicht fallende“ steht in 1 Ob 121/14x
  und in 4 Ob 128/23m Rz 9, und 4 Ob 128/23m nennt den Rechtssatz „insoweit etwas verkürzend“; ein „deshalb“ gibt es dort nicht, das
  ist die Verknüpfung des Beitrags. Vorschlag: im Befund „nach 1 Ob 121/14x (RS0129938 gibt es verkürzt wieder)“ und „deshalb“ streichen.

**Fund 9: 4 Ob 128/23m hat die Zurückbehaltung bei einer früheren Rate entschieden; das Modell antwortet dort `offen`, der Kopf sagt es nicht.**
* Ort: `Ratenplan.lean`, Kopf „Rechtsprechung“ (RS0134756) und `zahlungVerlangbar` (`letzteRate = false`).
* In 4 Ob 128/23m ging es um einen Teil der Rate lit e nach der Übergabe, und der OGH bejaht „das grundsätzliche Zurückbehaltungsrecht“
  (Rz 15); nach Rz 11 hatte schon 1 Ob 121/14x Beträge der letzten und der vorletzten Rate betroffen. Das Modell gibt für `letzteRate = false`
  bei Wertung `ja` stets `offen`. Das ist ehrlich, aber der Kopf sollte sagen, dass genau diese Lage entschieden ist und das Modell
  sie nur wegen der Beschränkung auf lit f offen lässt. Vorschlag: einen Satz und, wenn gewollt, ein Beispiel mit lit e als Anwendungsfall.

**Fund 10: `verlangbar_ausgaenge` erreicht `Ergebnis.offen` als Eingabe nicht; der Docstring von `Verlangbar.offen` nennt diesen Zweig nicht.**
* Ort: `Ratenplan.lean`, `inductive Verlangbar` (Konstruktor `offen`), `zahlungVerlangbar` (Zweig `| .offen => .offen`), `verlangbar_ausgaenge`.
* Der Zweig `faellig = .offen` (Garantie-Band, Fälligkeit selbst offen) liefert `offen`, wird in keinem Beispiel von `zahlungVerlangbar`
  durchlaufen, und der Docstring zählt ihn nicht auf („Wertung offen, oder die Mängel tragen sie, aber … frühere Rate … oder kein
  Verbraucher“). Vorschlag: sechster Teil in `verlangbar_ausgaenge` (`zahlungVerlangbar .offen true .nein true = .offen`) und ein Halbsatz im Docstring.

**Fund 11: Der Fall führt die neuen Quellen nicht unter „Verwendete Normen“, und „Nicht modelliert“ ist überholt.**
* Ort: `AustrianLawLean/Faelle/Neubauwohnung.lean`, Abschnitte „Verwendete Normen“ und „Nicht modelliert“.
* Unter „Verwendete Normen“ stehen RS0129938, RS0129152, RS0132450, nicht aber 1 Ob 121/14x und 4 Ob 128/23m, auf die „Was der Fall zeigt“
  jetzt verweist. Unter „Nicht modelliert“ steht noch „ob die Mängel wesentlich sind“; das ist jetzt die Eingabe `.ja` (Wertung). Besser:
  „ob die Mängel ins Gewicht fallen und ob die Zurückbehaltung zur Schikane ausartet, ist die Wertung, die der Fall mit `ja` annimmt;
  wie viel zurückbehalten werden darf, ist nicht modelliert“.

**Fund 12: „§ 4 Abs 1 und 2 (Vertragsinhalt)“ beschreibt Abs 2 falsch.**
* Ort: `Ratenplan.lean`, Kopf „Nicht modelliert“. § 4 Abs 2 regelt, dass bei fehlender rechtskräftiger Baubewilligung Verzugsfolgen der
  verspäteten Übergabe ausgeschlossen werden können (bis ein Jahr); das ist kein Vertragsinhalt im Sinn des Abs 1. Vorschlag: „§ 4 Abs 1
  (Vertragsinhalt) und Abs 2 (Verzögerung wegen fehlender Baubewilligung)“.

**Fund 13: RS0017537 ist die günstigere Lesart; RS0017546 gilt nach seinem Wortlaut nur für rechtsgeschäftliche Fristen. Das Rücktrittsmodul sagt es nicht.**
* Ort: `AustrianLawLean/BTVG/Ruecktritt.lean`, Kopf „Rechtsprechung“ (RS0017537) und „Lesarten“ („Fristende an einem freien Tag“).
* Der Beisatz T1 spricht von „Setzung einer Rücktrittsfrist“, also einer von einer Partei gesetzten Frist. Die Fristen des § 5 Abs 2 und 3 sind
  gesetzlich. Der Kopf kennzeichnet das als „Anwendung“ (richtig). Im Repository (`AustrianLawLean/GlBG/Fristen.lean`) steht aber RS0017546:
  „§ 903 Satz 3 ABGB gilt nur für rechtsgeschäftliche Fristen oder Termine, nicht aber für Verjährungsfristen und Klagsausschlußfristen.“
  Auch dieser Rechtssatz lässt offen, ob eine gesetzliche Frist darunter fällt. Der Abschnitt „Lesarten“ erwähnt nur den Streit um
  Ausschlussfristen. Vorschlag: einen Halbsatz, dass auch die Einordnung einer gesetzlichen Rücktrittsfrist als „rechtsgeschäftlich“ nicht
  entschieden ist.

## Was nicht beanstandet wurde, aber beachtet werden sollte

* Die Wertung bündelt drei Voraussetzungen (ins Gewicht fallende Mängel; Erwerber verweigert und vereitelt die Verbesserung nicht; keine Schikane)
  in einen Parameter. Das ist für das Modell zulässig und im Docstring ausgewiesen; der Aufrufer muss alle drei bedacht haben. Eine Aufspaltung
  mit `Wertung.und` wäre eine spätere Verbesserung, kein Fehler.
* Das Zurückbehaltungsrecht gilt nach 1 Ob 121/14x „abgesehen vom Haftrücklassbetrag“. Das Modell behandelt den Haftrücklass getrennt
  (`haftruecklassReicht`) und die Zurückbehaltung nur als Ja/Nein ohne Betrag („wie viel zurückbehalten werden darf, ist nicht modelliert“);
  das ist im Kopf gesagt.

Zahlen: **Klasse 1: 0. Klasse 2: 0. Klasse 3: 2. Klasse 4: 11.**

## Erledigung

| Nr. | Was getan wurde |
| --- | --- |
| 1 | „Nicht modelliert“ in `BTVG/Ratenplan.lean`: gewöhnliche Mängel hindern den Abschluss eines Abschnitts nicht (3 Ob 123/13d Rz 10.3, wörtlich, mit RS0119706); ob gravierende Mängel ihn hindern, lassen 3 Ob 123/13d und 7 Ob 177/25t Rz 19 offen; das Modell behandelt Mängel nur über die Zurückbehaltung, wer anderer Ansicht ist, gibt einen früheren Abschnitt ein. RS0119706 steht im Kopf jetzt als Stütze, nicht mehr als „nicht verwendet“. |
| 2 | „Nicht modelliert“: Der Ratenplan setzt nach § 9 Abs 1 einen Vertrag über Eigentum, Wohnungseigentum oder Baurecht voraus; `pruefen` fragt die Vertragsart nicht ab. |
| 3 | Kopf: § 18 Abs 7 ohne eigene Übergangsregel; „nach dem 31. Juli 2010“ ist als Annahme bezeichnet. |
| 4 | Kopf von `BTVG/Ruecktritt.lean` nennt § 18 Abs 6 (Verträge nach dem 30. Juni 2008) und dass keine künftige Fassung angekündigt ist. |
| 5 | Der Fall nennt den Vertragsschluss 2026, der Kopf der Fragen-Datei die Annahme „nach dem 31. Juli 2010“. |
| 6 | RS0119704: „zur damals geltenden Fassung (erste Rate 30 % bei Übertragung von Wohnungseigentum)“. |
| 7 | RS0129152: Begründung vollständig (Wortlaut, Materialien, Lehre, Generalprävention); die Zählung „Fälligkeitstag minus Zahlungstag“ ist als Anwendung gekennzeichnet. |
| 8 | Befund und Rechtsprechung: „ins Gewicht fallende“ Mängel werden 1 Ob 121/14x zugeschrieben, „deshalb“ ist gestrichen. |
| 9 | Kopf zu RS0134756: 4 Ob 128/23m hat die Zurückbehaltung bei einem Teil der Rate nach lit e bejaht (Rz 15); das Modell lässt frühere Raten nur offen, weil es die Umstände nicht allgemein fassen kann. Kein Beispiel mit lit e, weil das Modell dort bewusst nicht entscheidet. |
| 10 | `verlangbar_ausgaenge` hat einen sechsten Teil (`faellig = .offen`), der Docstring von `Verlangbar.offen` nennt den Zweig. |
| 11 | Fall: „Verwendete Normen“ mit 1 Ob 121/14x und 4 Ob 128/23m; „Nicht modelliert“ nennt die Wertung, die der Fall mit `ja` annimmt. |
| 12 | „§ 4 Abs 1 (Vertragsinhalt) und Abs 2 (Verzögerung wegen fehlender Baubewilligung)“. |
| 13 | Kopf von `BTVG/Ruecktritt.lean`: auch RS0017546 entscheidet nicht, ob eine gesetzliche Rücktrittsfrist eine „rechtsgeschäftliche“ ist. |
