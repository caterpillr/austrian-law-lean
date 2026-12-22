# Review GBG, Paket 3 (§§ 105 bis 140, Art 10, 11 § 2, 31, 32, 41), Commit d09a7b24 (Stand 22. Dezember 2026)

Geprüft durch Lesen und Nachrechnen von Hand. Nicht gebaut, nicht mutiert, kein Gate, im Worktree nichts geändert.

## Befunde

### Klasse 1 (falsches Recht)

1. **§§ 125/126 mit § 203 Abs 7 AußStrG, Anknüpfung 2005** (`p125/abs1`; `GBG/Rekursfolgen.lean:96`, Annahme `:70`). `revisionsrekursUnzulaessig62Abs3` vergleicht den Tag der Rekursentscheidung mit dem 1. Jänner 2005; § 203 Abs 7 AußStrG stellt für §§ 45 bis 71 auf das Datum der Entscheidung **erster** Instanz ab (Erstbeschluss 15. 12. 2004, Rekursentscheidung 1. 3. 2005: die Funktion rechnet neues Recht). Richtig: für 2005 das Datum der ersten, für 2009 das der zweiten Instanz als zwei Eingaben (ebenso § 203 Abs 8 für den Abänderungsantrag, `Rekursverfahren.anfechtungZulaessig122`).
2. **§ 131 Abs 2 lit c, frühere Fassungen** (`p131/abs2/litc`; `GBG/Bereinigung.lean:139`). Vor dem 1. Mai 2012 war nur ein Recht erfasst, das für den Berechtigten einen **lediglich wirtschaftlichen** Wert darstellt; die Funktion hat diese Voraussetzung nicht und gibt etwa für eine Dienstbarkeit mit ideellem Wert und kleinem Betrag `ja`. Richtig: Eingabe als `Wertung` (im Modulkopf wird die Voraussetzung nur wiedergegeben).
3. **§ 134 lit d mit § 132 Abs 2** (`p134/litd/satz1`; `GBG/Loeschungsverfahren.lean:173`). Die Ablehnung der Einleitung fällt unter `.sonstige` und ergibt `ausserstreitrecht`, ebenso die Anordnung der Anmerkung nach § 133 Abs 2; `anfechtbar132` und `anmerkungsanordnung133` sowie RS0060962/RS0060928 sagen: kein Rechtsmittel. Richtig: eigene Fälle mit `.keines`, `.sonstige` entsprechend eng beschreiben.

### Klasse 2 (fehlende Stelle, unehrlicher Ergebnistyp, stille Voreinstellung)

4. **§ 129 Abs 2 Satz 1 mit § 123** (`p129/abs2/satz1`; `GBG/Rekursfolgen.lean`, `revisionsfristVerstrichen129`). `verfahrenshilfeBeantragt` und der Dritterwerbsfall sind fest `false`; bei Antrag auf Verfahrenshilfe sagt die Funktion `ja` (verstrichen), während `rekursRechtzeitig123` für denselben Sachverhalt `offen` sagt. Richtig: beide Eingaben durchreichen.
5. **§§ 125, 129 mit Art 41 Z 5 und Art 32 Z 14** (`GBG/Rekursfolgen.lean:118`, `massnahme129`, `wiederherstellen129`). Die Funktionen haben kein Datum und wenden still die Neufassung an; `aenderungAnzuwenden125` ist mit keiner verbunden, obwohl die §§ 125, 126 und 129 1989, 1997 (und bei den Verweisen 2005) geändert wurden. Richtig: Datum als Eingabe, für ältere Fälle `offen`, oder in den Annahmen ausdrücklich „nur geltendes Recht“.
6. **§ 135 Satz 2** (`p135/t1/satz2`; `GBG/Loeschungsverfahren.lean:184`). „§§ 61 ff sinngemäß“ erfasst auch die Fristen der §§ 63 und 64 gegen gutgläubige Dritte; `wiederherstellungsklage135` sagt ohne Frist `ja`, der Modulkopf führt nur „Einzelheiten“ als nicht modelliert. Richtig: mit `klagerecht63`/§ 64 verbinden oder die Fristenfrage ausdrücklich offen führen.
7. **§ 107 Abs 2** (`p107/abs2`; `GBG/Simultanhypothek.lean:117`). Ist das Pfandrecht schon in mehreren Einlagen eingetragen, erklärt `verstaendigung107` still die erste der Liste zur Haupteinlage; der Satz sagt nicht welche, und eine schon bestehende Haupteinlage (§ 105) wird nicht berücksichtigt. Richtig: bestehende Haupteinlage als Eingabe, sonst `none` bei mehreren.
8. **§ 137 Abs 4 Satz 3 mit RS0126075** (`GBG/Eintragung.lean:311`, Paket 1). `maengel` nimmt den Tag der **ersten** Unterfertigung; für vor dem 1. 8. 2009 eingebrachte Gesuche zählt nach RS0126075 die letzte, was nun nur `massgeblicheUnterfertigung137` weiß. Zwei Antworten auf dieselbe Frage. Richtig: `maengel` auf den maßgeblichen Tag umbenennen und im Doc-Kommentar auf die neue Funktion verweisen.
9. **§ 131 Abs 2 lit c, Stichtag 1985** (`GBG/Grundbuchsfristen.lean:98`, `Bereinigung.lean:145`). `NOR12025646` (1 000 S/300 S) gilt laut RIS ab **1. April 1976**, nicht ab 1985; von 1976 bis 1984 ergibt die Funktion unnötig `offen`, und „ältester gelesener Stand“ nennt ein falsches Datum. Richtig: Stichtag 1. 4. 1976.
10. **§ 131 Abs 1, RS0102184** (`p131/abs1`; `GBG/Bereinigung.lean:119`). Nach abgewiesener Rechtfertigung ergibt `loeschungGegenstandslos131` auch dann `nein`, wenn die Vormerkung aus anderem Grund gegenstandslos ist (`gegenstandslos = ja`); der Rechtssatz sagt nur, dass die §§ 130 ff nach der Abweisung allein keine Grundlage bieten, und lässt den Rest offen. Richtig: `offen`, wenn `gegenstandslos = ja`.

### Klasse 3 (schwacher Satz)

11. **§ 130 Satz 1 / RS0060931** (`GBG/Bereinigung.lean:100`). `antragsrecht130 (anregung := false)` ergibt `offen`, obwohl die Parteien nach dem Rechtssatz nie ein Antragsrecht haben; der Parameter entscheidet nichts Rechtliches. Richtig: ohne Parameter `nein`.

### Klasse 4 (Prosa)

12. `GBG/Berichtigung.lean:24` (RS0061010): Das Zitat bricht nach »sie kommt dann zur Anwendung« ab; die Bedingung (nachträgliche außerbücherliche Rechtsänderung, nur deklarative Eintragung) fehlt, also gerade der tragende Teil.
13. `GBG/Rekursfolgen.lean:63` (Befund): „nur gelöscht, wenn ein Revisionsrekurs wegen des Wertes unzulässig ist“ ist ein Umkehrschluss; § 129 Abs 2 Satz 2 ordnet die Löschung auch nach Bestätigung durch die dritte Instanz an, und die Funktion sagt sonst `offen`.
14. `GBG/Rekursverfahren.lean:218`: `muendlichZuProtokoll122` trägt `@key p122/abs1/satz1`; der Satz stand in § 122 Abs 3 Satz 2 alter Fassung (am RIS nachgelesen, `NOR12025637`).
15. Übergangsrecht in Modulköpfen und Paketbericht: 2005 und 2009 stammen nicht „nur aus Fassungsdaten“ und sind nicht ungeprüft, es gibt echte Vorschriften (siehe Tabelle: BGBl. I Nr. 112/2003 Art XXXII § 1; BGBl. I Nr. 52/2009 Art 16 Abs 1 und 4). Diese anführen; die Annahme zur Wertgrenze 2009 („nicht geprüft“) ist erledigt: zweite Instanz nach dem 30. 6. 2009, wie gerechnet.
16. `GBG/Grundbuchsfristen.lean:23` und `:125`: „einmal für alle Module“ stimmt nicht (`Urkundennachweis.lean:161` bis 164 rechnet 2009 und 2018 weiter mit festen Daten); die Docstrings nennen „Abs 5 Satz 5“ und „Abs 5 Z 2“, im Gesetz ist das § 137 Abs 6 Z 1 und 2 (der Schlüssel der Stellenzerlegung darf bleiben).
17. `Fragen/Wohnungskauf.lean:174` (`altes_pfandrecht_loswerden`): Für Laien fehlt der gewöhnliche Weg (bei bezahlter Forderung selbst die Einverleibung der Löschung mit Löschungserklärung des Gläubigers beantragen); Annahmen (Wert als heutiger Betrag der Forderung, Recht ist ein Pfandrecht) sind nicht genannt.

## Werkzeuge

* **stellen** (`--streng`, zehn neue Module): 91/91 Absätze, 154/154 Sätze; 0 Fehler, 0 Warnungen.
* **hinweise:** 0 Fehler, 0 Hinweise; 80 Rechtssatz-Zitate geprüft, 2 nicht prüfbar. Das Werkzeug fängt Befund 12 nicht (ein abgeschnittenes Zitat ist ein Teilstring).
* **zitate_gate:** Ausgang 0; keine Datei über ihrem Bestand (1571 Fehlzitate, Bestand 1581).
* **mutiere:** nicht gelaufen (Auftrag: nichts bauen); kein JSON-Bericht übergeben. Die Kennzahlen im Paketbericht (494 Mutanten, 468 gültig, 8 Überlebende, behandelt; Handmutanten) sind **nicht nachgeprüft**.
* Satznamen der zehn neuen Module: keiner mehrfach im Repo.

## Satz für Satz

| § | Ergebnis |
|---|---|
| 105, 106, 108 bis 110 | in Ordnung; `rang110` rechnet je Gericht richtig |
| 107 | Befund 7 |
| 111 bis 117 | in Ordnung (112 deckt RS0109176, RS0109177) |
| 118 bis 121 | in Ordnung |
| 122 | in Ordnung; Befund 1 (Abänderung), 14 |
| 123, 124 | in Ordnung |
| 125 | Befunde 1, 5, 13 |
| 126 | in Ordnung außer Befund 1 |
| 128 | in Ordnung |
| 129 | Befunde 4, 5 |
| 130 | Befund 11 |
| 131 | Befunde 2, 9, 10; geltende lit c richtig (≤ 1 000 Euro, mehr als 40 Jahre strikt, Schilling 13,7603) |
| 132, 133 | in Ordnung |
| 134 | Befund 3 |
| 135 | Befund 6 |
| 136 | in Ordnung; Befund 12 |
| 137 | Stichtage des Wortlauts richtig; Befunde 8, 16 |
| 138 bis 140 | in Ordnung |
| Art 10, 11 § 2, 31, 32, 41 | in Ordnung (siehe Zusatzfrage 7) |

## Zusatzfragen

### 1. Übergangsrecht

| Regel | Quelle | Ereignis | Stichtag, Grenztage | Wo gerechnet | Urteil |
|---|---|---|---|---|---|
| Stammgesetz in Kraft, Aufhebungen | § 137 Abs 1 bis 3 | Kundmachung | +3 Monate; § 10 Abs 2 VO: 31. 12. 1959 / 1. 1. 1960 | `inkrafttretenStamm137`, `ausserKraft137` | richtig |
| §§ 125 bis 129 (WGN 1989) | Art 41 Z 5 | Entscheidung 2. Instanz | 31. 12. 1989 / 1. 1. 1990 | `aenderungAnzuwenden125` | richtig, aber nirgends verwendet (B5) |
| §§ 125 bis 127, 129 (WGN 1997) | Art 32 Z 14 | Entscheidung 2. Instanz | 31. 12. 1997 / 1. 1. 1998 | ebenso | richtig, ebenso |
| §§ 20, 75 Abs 2, 81 Abs 2, 122 Abs 1 Satz 2, 124 Satz 4, 125 ff (Verweise), 126 Abs 2 Satz 3, 134 | BGBl. I Nr. 112/2003 Art XIV; Art XXXII § 1 | Inkrafttreten; keine eigene Übergangsregel für das GBG | 31. 12. 2004 / 1. 1. 2005 | `.jaenner2005` | Datum richtig |
| Rekurs und Revisionsrekurs nach AußStrG (§§ 45 bis 71), Abänderung | § 203 Abs 7, 8 AußStrG | Datum der Entscheidung **erster** Instanz | 31. 12. 2004 / 1. 1. 2005 | Rekursgerichtsdatum | falsch (B1) |
| §§ 83, 92 Abs 5, 120 Abs 1, 122 Abs 3 | BGBl. I Nr. 52/2009 Art 10; Art 16 Abs 1 | Inkrafttreten; keine Sonderregel | 30. 6. / 1. 7. 2009 | `.juli2009` | richtig |
| Wertgrenze Revisionsrekurs §§ 62, 63 AußStrG (20 000 / 30 000 Euro) | BGBl. I Nr. 52/2009 Art 16 Abs 4 | Entscheidung 2. Instanz nach dem 30. 6. 2009 | 30. 6. / 1. 7. 2009 | `revisionsrekursUnzulaessig62Abs3` | richtig |
| §§ 27 Abs 2, 3; 31 Abs 6; 33 Abs 1; 82a; 98 | § 137 Abs 4 Satz 1 (BGBl. I Nr. 100/2008) | Einlangen (Lesart; RS0125360) | 31. 12. 2008 / 1. 1. 2009 | `.jaenner2009` | richtig |
| Urkunden vor 2009 | Abs 4 Satz 2, 3 | Datum der Urkunde; RS0126075 | 31. 12. 2008 / 1. 1. 2009; Gesuch 31. 7. / 1. 8. 2009 | `urkundeNurAltesRecht137`, `massgeblicheUnterfertigung137` | richtig; B8 |
| §§ 27 Abs 1 … 131 Abs 2 | Abs 5 Satz 1 | Einlangen, Entscheidung bzw. Prüfung | 30. 4. / 1. 5. 2012 | `.mai2012` | richtig |
| § 83 | Abs 5 Satz 2 | Einlangen | 31. 10. / 1. 11. 2012 | `.november2012` | richtig |
| Urkunden vor 2012 | Abs 5 Satz 3, 4 | Datum der Urkunde | 30. 4. / 1. 5. 2012 | `maengel`, `urkundeNurAltesRecht137` | richtig |
| § 33 Abs 1 (ErbRÄG 2015) | Abs 6 Z 1 | Tod | 16. / 17. 8. 2015 | `.august2015` | richtig (`offen` davor) |
| §§ 23, 24 | Abs 6 Z 2 | Inkrafttreten | 31. 12. 2016 / 1. 1. 2017 | `.jaenner2017` | richtig |
| §§ 20, 31 | Abs 7 Satz 1 (BGBl. I Nr. 58/2018) | Inkrafttreten | 31. 7. / 1. 8. 2018 | `.august2018` | richtig |
| Sachwalter-Anmerkungen | Abs 7 Satz 2 | Prüfungstag | 30. 6. / 1. 7. 2019 | `.juli2019` | richtig |
| §§ 57a Abs 2a, 5, 6; 76a; 119 Abs 1 | Abs 8 (BGBl. I Nr. 81/2020) | Einlangen bzw. Entscheidung | 30. 9. / 1. 10. 2020 | `.oktober2020` | richtig |

Still heutiges Recht für ältere Fälle: die Funktionen zu §§ 125 und 129 (B5). `rekursTage123` ohne Datum ist unbedenklich (`NOR12025638` steht laut RIS seit 11. 6. 1955 unverändert; die Annahme „frühere nicht geprüft“ kann entsprechend gefasst werden). Die §§ 105 bis 117 wurden auf ältere Fassungen nicht geprüft.

### 2. Pakete 1 und 2

Die Umstellung auf `neuesRecht` (`maengel`, `sachwalterAnmerkungZuLoeschen`, europäisches Nachlasszeugnis) ist für jedes gültige Datum ergebnisgleich, auch an den Grenztagen (`Datum.lt u S` entspricht `!le S u`; „nach Ablauf des 30. 6.“ entspricht „ab 1. 7.“). `Grundbuchsfristen` und die Stichtage von Paket 2 passen zu § 137, wie ihn Paket 3 liest; `Rechtfertigung` hängt an keinem Stichtag des § 137. Abweichung nur bei den Urkunden (B8).

### 3. §§ 122 bis 129

Fristlängen (30/60/90), Zustellungstag nicht mitgezählt, freier Endtag, Einlangen beim Erstgericht, Zurückweisung bei Verspätung, Neuerungsverbot, keine Beantwortung: richtig. Ein Verbesserungsrecht wird nirgends behauptet (§ 82a gilt nur für Gesuche). Revisionsrekurs: Frist des § 123 auch für die Zulassungsvorstellung (§ 126 Abs 2), Grenzen 20 000/30 000 Euro richtig, Anknüpfung 2005 falsch (B1). Folgen nach §§ 128, 129 richtig; B4, B5. Rekursberechtigung (§ 9 AußStrG, RS0006710) ist als nicht modelliert geführt, § 119 (Empfänger) ist richtig und von der Legitimation getrennt (RS0060731).

### 4. Simultanhypothek

Haupt-/Nebeneinlage, Rang je Gericht, Eintragung nur in der Haupteinlage, Anmerkung bei Löschung, Umwandlung nach § 113: richtig. Eine fehlende Anmerkung hat nach den modellierten Bestimmungen keine Folge für den Bestand: der Schuldner kann sie begehren, Kostenersatz nur bei Verschulden, Schaden trägt der Gläubiger nur bei Verschweigen (§§ 106, 107). Die Module behaupten nichts Weitergehendes.

### 5. §§ 130 bis 135

„Soweit“ und lit a bis c richtig verknüpft; Ermessen und Unanfechtbarkeit richtig; Widerspruchsfrist, Beschluss nach lit c und Ankündigung richtig. Beträge und Euro-Rundung richtig (109,00 Euro ja, 109,01 nein); frühere Fassung B2, B9. Wiederherstellungsklage B6; Rechtsmittel B3.

### 6. § 136

RS0060992 verlangt im Wortlaut eine nachträgliche außerbücherliche Rechtsänderung; RS0079847 und RS0061010 (vollständig) sagen dasselbe. Das trägt. Die Spannung ist echt (der Wortlaut ist weiter) und richtig zugeordnet. § 104 Abs 3 betrifft Fehler des Grundbuchsvollzugs, § 136 die Abweichung von der materiellen Rechtslage; kein Widerspruch.

### 7. Artikel

Art 10 und 31 sind erledigte Verordnungsermächtigungen, heute nur noch für die Wirksamkeit damals erlassener Verordnungen bedeutsam; die Funktion rechnet das richtig, `ja` bezieht sich freilich nur auf die zeitlichen Schranken. Art 11 § 2 ohne Rechtsfolge. Art 32 und 41 nur für sehr alte Verfahren; richtig. `inKraft41` betrifft die Novelle 1989, nicht das GBG selbst, und gibt bei abweichender Bestimmung im Wesentlichen die Eingabe zurück.

### 8. Nicht modellierte Stellen

§ 118 Satz 3, § 120 Abs 3, § 130 Satz 2, § 134 Satz 1 und 2, § 138, Art 11 § 2, RIS-Anmerkungen: berechtigt. § 126 Abs 1 (§ 59 AußStrG): vertretbar, die Aussprüche gehen als Eingaben in § 62 ein. Rechtsfolgen stecken in den §§ 63, 64 über § 135 Satz 2 (B6).

### 9. Fragen

`rekursfrist_grundbuch`: richtig und verständlich, Stand genannt; das Beispiel trägt die Fristrechnung. `faelschung_loeschen`: neuer Text richtig (30 Tage im Inland, § 123). `altes_pfandrecht_loswerden`: die Aussagen sind richtig, B17. Weitere geänderte veröffentlichte Ergebnisse habe ich nicht gefunden.

### 10. Rechtsprechung

Die geprüften Einordnungen passen (RS0060996, RS0124683, RS0060727, RS0105990, RS0126488, RS0060962, RS0060911, RS0060942, RS0060986, RS0126075, RS0125360, RS0109176, RS0109177). Widersprüche zu Funktionen: B3, B8, B10; Zitatfehler B12. RS0020254 nennt eine Dreijahresfrist, die Funktion lässt `offen` (vertretbar). VwGH-Stichprobe in den Entscheidungstexten zu „§ 122 GBG“ (15) und „§ 131 GBG“ (18 bei heutiger Suche): nach den Normenlisten überwiegend andere Gesetze; die Vermutung des Paketberichts bestätigt sich. Volltexte nicht gelesen.

### 11. Häufige Fehler

Umkehrschluss B13; `nein`/`ja` statt offen B4, B10; fehlender Tatbestand B2; stille Voreinstellung B4, B5, B7; Parameter ohne Gehalt B11; zwei Antworten B3, B8. `vorrang114` und `vorrang128` sind bloße `compare` der Eingaben, aber am Satz begründet.

### 12. zitate_gate

Keine Datei über ihrem Bestand.

### RIS-Schreibfehler (nur genannt)

RS0060942: „gegenstandloser“; BGBl. I Nr. 30/2012 Art 9: „Artikel 8 dieses Bundesgesetz“; § 137 Abs 7: überzähliges Komma nach „BGBl. I Nr. 58/2018“.

## Eigene Mutanten

Keine (Auftrag: nichts bauen).

## Gegenprobe Offenes Recht

Nicht gemacht.

## Nicht geprüft

Build, Gate, Mutation, Handmutanten des Paketberichts; frühere Fassungen der §§ 105 bis 121, 123 bis 129 (außer den Verweisangaben im Modulkopf), 132, 133, 135, 136; BGBl. Nr. 343/1989 und BGBl. I Nr. 140/1997 nur in der im GBG wiedergegebenen Form; Art-Rechtsprechung; Entscheidungstexte.

## Zusammenfassung

Klasse 1: 3 · Klasse 2: 7 · Klasse 3: 1 · Klasse 4: 6

* B1 (1): 2005 knüpft an die erste Instanz, gerechnet wird die zweite.
* B2 (1): § 131 alt ohne „lediglich wirtschaftlichen Wert“.
* B3 (1): `rechtsmittel134 .sonstige` gibt ein Rechtsmittel, wo keines ist.
* B4 (2): `revisionsfristVerstrichen129` setzt Verfahrenshilfe still auf `false`.
* B5 (2): §§ 125, 129 ohne Datum, Art 32/41 unverbunden.
* B6 (2): § 135 ohne die Fristen der §§ 63, 64.
* B7 (2): § 107 Abs 2 wählt still die erste Einlage.
* B8 (2): `maengel` und `massgeblicheUnterfertigung137` uneins.
* B9 (2): Stichtag 1985 statt 1. 4. 1976.
* B10 (2): RS0102184 zu weit als `nein`.
* B11 (3): `antragsrecht130` mit Scheinparameter.
* B12 (4): RS0061010 am tragenden Teil abgeschnitten.
* B13 (4): Befundsatz mit Umkehrschluss.
* B14 (4): falscher `@key` bei `muendlichZuProtokoll122`.
* B15 (4): Übergangsvorschriften 2005/2009 nicht angeführt.
* B16 (4): „einmal für alle Module“ und „Abs 5“ statt Abs 6.
* B17 (4): Laienantwort ohne den gewöhnlichen Löschungsweg.

## Behebung

Alle Befunde am Normtext geprüft (RIS, BGBl. I Nr. 112/2003 Art XXXII § 1 und BGBl. I Nr. 52/2009 Art 16); alle tragen.

* B1: behoben: `revisionsrekursUnzulaessig62Abs3` mit Daten beider Instanzen (2005 erste, 2009 zweite), Grenztage auch gemischt; `anfechtungZulaessig122` knüpft an die erste Instanz.
* B2: behoben: ‚lediglich wirtschaftlich‘ als Wertung in `pfandrechtKlein131`.
* B3: behoben: eigene Fälle `einleitungOderDurchfuehrung132` und `anmerkungsanordnung133` ohne Rechtsmittel; `rechtsmittel_wie_132_und_133`.
* B4: behoben: Verfahrenshilfe und Dritterwerb durchgereicht; `revisionsfrist_und_rekursfrist_einig`.
* B5: behoben: Datum der zweiten Instanz in `rekursanmerkungLoeschen125`, `zurueckweisungDurchVorinstanz126`, `massnahme129` über `aenderungAnzuwenden125`; alte Fassungen gerechnet; § 129 Abs 1 ist unverändert (kein Datum).
* B6: behoben: `wiederherstellungsklage135` mit `klagerecht63`; der Tag an Stelle des Ansuchens (§ 64) ist Eingabe, ohne ihn offen.
* B7: behoben: bestehende Haupteinlage ist Eingabe; bei mehreren ohne sie `none`.
* B8: behoben: `maengel`, `einverleibbar`, `vormerkbar35` erhalten den Tag der maßgeblichen Unterfertigung (`massgeblicheUnterfertigung137`); Aufrufer rechnen unverändert; `maengel_nach_massgeblicher_unterfertigung`.
* B9: behoben: Stichtag `april1976`.
* B10: behoben: nach abgewiesener Rechtfertigung `offen`, wenn aus anderem Grund gegenstandslos (oder offen), `nein` nur, wenn nicht gegenstandslos.
* B11: behoben: Parameter gestrichen.
* B12: behoben: Zitat RS0061010 bis zum Ende der tragenden Aussage.
* B13: behoben: Befund neu gefasst, ohne Umkehrschluss.
* B14: behoben: `muendlichZuProtokoll122` ohne `@key`, als alte Fassung bezeichnet.
* B15: behoben: Übergangsvorschriften 2005 und 2009 in Modulköpfen und Paketbericht angeführt.
* B16: behoben: `Urkundennachweis` über `neuesRecht`; Docstrings nennen Abs 6 Z 1 und 2; Kopfsatz auf die Stichtage der Novellen eingeschränkt.
* B17: behoben: gewöhnlicher Weg zuerst, Annahmen (Pfandrecht, heutiger Betrag) genannt.

## Gate

Volles Gate am 22. 12. 2026 auf 4b62ec52: alle Prüfungen grün; Negativkontrollen übersprungen, weil kein Prüfcode geändert ist.
