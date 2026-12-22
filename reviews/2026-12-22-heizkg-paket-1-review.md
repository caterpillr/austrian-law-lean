# Review HeizKG Paket 1 (Commit 7a6c45cd), 22. 12. 2026

## Befunde

1. **Klasse 1, § 14 Abs 1 (`p14/abs1/satz1-3`), WechselGrundbuch.lean:73.** `nachWechsel` sagt vor der Betriebsaufnahme `none`, also auch nichts zum Aufteilungsschlüssel; die Bedingung „nach Aufnahme des Betriebes“ steht aber nur in Abs 2. Richtig: Abs 1 (Schlüssel unberührt) ohne diese Bedingung als eigene Funktion oder eigener Satz, nur der Eintritt nach Abs 2 an die Betriebsaufnahme gebunden.
2. **Klasse 2, § 29 Abs 10 zu §§ 9, 10 Abs 2, Erfassung.lean:99 und :148 (Ergebnis `altesRecht`).** Abs 10 nennt nur die Aufteilungsgrundsätze, und die neuen §§ 9, 10 sind nach Abs 1e seit 5. Juni 2021 in Kraft; für eine Periode mit Beginn etwa am 1. Juli 2021 behauptet `altesRecht` die Geltung einer außer Kraft getretenen Fassung. Richtig: ein offener Übergangsausgang (wie `uebergangOffen` bei der Flächengrenze im selben Modul) samt Eintrag unter ‚Spannungen‘; `altesRecht` höchstens für Perioden, die vor dem 5. Juni 2021 enden.
3. **Klasse 2, § 11 Abs 4 Vorfassung / § 29 Abs 1d, Erfassung.lean:331 (Kommentar :323).** Die Pandemiefläche wird für jede Periode mit Ende bis 31. Dezember 2020 abgezogen (auch 2015); Abs 1d regelt nur In- und Außerkrafttreten und knüpft an kein Periodenende. Richtig: das Kriterium als Annahme ausweisen und außerhalb des belegbaren Zeitraums `uebergangOffen` liefern.
4. **Klasse 2, § 11 Abs 2a (`p11/abs2a/satz1-3`), Erfassung.lean:230, :246, :269.** Abs 2a kam erst mit BGBl. I Nr. 101/2021 (die Vorfassungen `NOR12078883`, `NOR40222982`, `NOR40223005` haben ihn nicht), die drei Funktionen haben keinen Stichtag und antworten auch für frühere Zeiten (`selbstablesungZulaessig 2 = false`). Richtig: Stichtag 5. Juni 2021 wie bei §§ 7 und 8.
5. **Klasse 2, § 2 Z 10 (`p2/z10`), Begriffe.lean:332 und :363.** Der Grundtatbestand „alle übrigen Kosten des Betriebes“ fehlt: `Kostenart` kennt nur die Beispiele (Betreuung, Verschleißteil, Abrechnung) und die Ausschlüsse, andere Betriebskosten sind nicht darstellbar. Richtig: ein Fall `uebrigeBetriebskosten` mit Ergebnis `sonstigeKosten`.
6. **Klasse 2, § 8 Abs 2 (`p8/abs2/satz1-2`), Ausstattung.lean:410/413.** „Ohne Unternehmen nennt der Absatz keinen Prüfer“ stimmt nicht: „anstelle des Abgebers“ setzt voraus, dass sonst der Abgeber prüft. Richtig: ohne Unternehmen prüft der Abgeber (mindestens je Abrechnungsperiode, als Lesart gekennzeichnet).
7. **Klasse 2, § 7 Abs 2 Satz 1 (`p7/abs2/satz1`), Ausstattung.lean:353.** `wieErhaltungsarbeit` hat den eigenen Tatbestand „Arbeiten zur Veränderung bestehender Anlagen“ nicht und antwortet `ja` für jede Arbeit mit den zwei Wertungen. Richtig: diese Eingabe ergänzen.
8. **Klasse 2, § 7 Abs 1 und 2 mit § 4 Abs 2 Schlussteil, Ausstattung.lean:308, :353.** Bei Versorgung nach § 4 Abs 2 richten sich die Erhaltungspflichten nach dem Liefervertrag, § 7 gilt nur mangels Vereinbarung; weder Funktion noch Modulkopf erwähnt das. Richtig: Eingabe dafür oder ausdrücklicher Vorbehalt.
9. **Klasse 2, § 14 Abs 3 (`p14/abs3/satz1-2`), WechselGrundbuch.lean:94.** `regelnBeiWechsel` nimmt nur Daten; Abs 3 gilt nur beim Wechsel eines Abnehmers, ein Abgeberwechsel bekommt dieselbe Antwort. Richtig: `Wechsel` als Eingabe.
10. **Klasse 2, § 10 Abs 2 (`p10/abs2`), Erfassung.lean:148.** Der Tatbestand „in den Fällen der Versorgung nach § 4 Abs. 2“ ist keine Eingabe (nur `liefervertragTrennt`). Richtig: Eingabe ergänzen oder Parameter und Kommentar so fassen, dass der Fall nach § 4 Abs 2 Teil der Eingabe ist.
11. **Klasse 3, § 7 Abs 1, Ausstattung.lean:308.** `erhaltungspflichtVerletzt [] = .nein`: ohne geprüften Teil wird die Verletzung verneint (stille Voreinstellung). Richtig: leere Liste `offen`.
12. **Klasse 3, § 6 Abs 1 Eingang, Ausstattung.lean:208/218.** Der Vorrang von `sonstigePflicht` vor einem nicht lohnenden Vergleich ist ungetestet (Mutant A überlebt). Richtig: Beispiel `ausstattungsanspruch true .ja ⟨10, 99, 1000, 0, 0⟩ = .nichtGeregelt`.
13. **Klasse 4, Begriffe.lean:35 und :65, Erfassung.lean:31.** Die Umschreibung von § 29 Abs 10 fügt „nur“ ein (Text: „insoweit …, als“), und Annahme 1 nennt ‚nicht geregelt‘, das Ergebnis ist aber `none` bzw. `altesRecht`. Richtig: Wortlaut ohne „nur“ zitieren und das tatsächliche Ergebnis nennen.

## Werkzeuge

* **stellen --streng:** 41/41 Absätze, 99/99 Sätze; 0 Fehler, 0 Warnungen. Die `@nicht-modelliert`-Begründungen tragen (§ 1, § 2 Einleitung, Z 11, Z 12, RIS-Anmerkungen; § 9 Abs 3 und § 10 Abs 1 werden in `Aufteilung` gerechnet).
* **hinweise:** 0 Fehler, 0 Hinweise; 17 Rechtssatz-Zitate geprüft.
* **mutiere (Bericht des Agenten, nicht neu gelaufen):** erster Lauf 324 Mutanten, 295 gültig, 281 getötet, 14 überlebt. Die acht Datums-, Konstruktor- und Listenmutanten sind laut Paketbericht durch neue Grenzfälle getötet; sechs vertauschte Wertungsoperanden sind gleichwertig. Sätze ohne brechenden Mutanten (`energieart_beispiele`, `versorgungskosten_beispiele`, `schluessel_bleibt`) sind behandelt. `schluessel_bleibt` ist schwach (folgt aus der Strukturaktualisierung). Nichts Unbehandeltes im Protokoll.

## Satz für Satz

| § | Ergebnis |
|---|---|
| 0, 1 | in Ordnung (Zuordnung) |
| 2 | Befund 5, 13 |
| 5 | in Ordnung |
| 6 | Befund 12 |
| 7 | Befunde 7, 8, 11 |
| 8 | Befund 6 |
| 9 | Befund 2 |
| 10 | Befunde 2, 10 |
| 11 | Befunde 3, 4 |
| 14 | Befunde 1, 9 |
| 15 | in Ordnung |

## Zusatzfragen

**1. Übergangsrecht.** § 29 hat keinen Abs 11; er endet mit Abs 10.
* Abs 1c: § 2 Z 5, 6 nur für Perioden, die nach dem 30. Juni 2002 beginnen (umgesetzt; 30. 6. nein, 1. 7. ja).
* Abs 1d: § 11 Abs 4 in Kraft vom Tag nach der Kundmachung bis 31. 12. 2020 (Befund 3).
* Abs 1e: §§ 1 bis 6, § 7 Abs 1, §§ 8 bis 15 neu seit Ablauf des Kundmachungstages (5. 6. 2021); § 25 nicht auf anhängige Verfahren. § 7 Abs 2 ist nicht genannt.
* Abs 2 bis 7: Altfälle (Periodenbeginn vor 1. 10. 1992, Fortgeltung der Grundsätze, nicht verbrauchsabhängiger Teil, § 5 Abs 2 und 3 auch bei alten Schlüsseln). Abs 7 macht die Geltung in bestimmten Altfällen von einer schriftlichen Vereinbarung aller abhängig; kein Modul erwähnt das (Liste für Paket 2). Abs 8 erstreckt auf § 4 Abs 2; Abs 9 betrifft Einwendungen gegen Abrechnungen vor 1993 (kein Paragraph dieses Pakets).
* Abs 10: Stichwort ist der **Periodenbeginn** („begonnen hat“), Grenztage 30. 12. 2021 (alt) und 31. 12. 2021 (neu); im Code richtig. Er nennt nur die Aufteilungsgrundsätze (als nach § 13 Abs 1 vereinbart). Dass §§ 9, 10 Abs 2 und die Kostenbegriffe für solche Perioden nicht gelten, trägt der Text nicht eindeutig: ‚nichts‘ (`none`) ist vertretbar, die Behauptung ‚altes Recht‘ nicht (Befund 2).
* Art. 9 (Z 9: § 24a nicht auf am 1. 9. 1999 anhängige Verfahren; Z 11: auch für ältere Verträge), Art. 10 § 2 (anhängige Verfahren, zu § 25) und Art. 32 (Z 14: § 25, Datum der Entscheidung zweiter Instanz nach 31. 12. 1997) schränken keinen Paragraphen des Pakets ein.

**2. § 11.** Wortlaut der 25-vH-Grenze, Zeiträume und Nummern stimmen: `NOR12078883` 1. 10. 1992 bis 5. 5. 2020, `NOR40222982` 6. 5. bis 31. 12. 2020, `NOR40223005` 1. 1. bis 4. 6. 2021. Heute: nicht erfasst trotz zumutbarer Bemühungen → Hochrechnung, sofern nach dem Stand der Technik möglich; sonst sagt § 11 nichts (`nichtGeregelt`, richtig). Selbstablesung höchstens eine Periode: richtig gerechnet (Lesart ‚in Folge‘ ausgewiesen), ohne Stichtag (Befund 4).

**3. § 2.** Nutzfläche Z 6: lit a „jedenfalls“, lit b mit Versorgungsbedingung, Loggien ausgenommen: richtig. Abgeber (zwei Wege) und Abnehmer (lit a bis c, „entweder … oder“) sind abschließende Definitionen; Wohnungseigentümer, Fruchtnießer, unmittelbar berechtigte Mieter erfasst, mittelbar berechtigte ausgeschlossen (RS0117385): vollständig. Versorgungskosten Z 8: abschließend (Energie plus sonstige, bzw. Preise). Z 9 Energieträger „wie“ beispielhaft, in Ordnung; Z 10 „alle übrigen“ ist Auffangtatbestand und fehlt (Befund 5).

**4. § 5.** Überwiegende Beeinflussbarkeit ist eine Wertung ohne Prozentsatz. Wirtschaftlichkeit (Abs 4): Summe der laufenden Kosten (Betrieb der Vorrichtungen und Erfassung) gegen die Energiekosten; kein Zeitraum und kein Prozentsatz im Text; Gleichstand genügt nicht (richtig, getestet). Verhältnis zu `Aufteilung`: `unwirtschaftlich` verwendet deren Funktion, aber `aufteilung`/`verbrauchsprozent` kennen den Ausspruch ‚zur Gänze nach Fläche‘ nicht (Liste unten).

**5. §§ 6 bis 8.** Verlangen (§ 6 Abs 1), Zulässigkeit (Abs 2) und Duldung (Abs 3) sind getrennt, Unnötigkeit, Beeinflussbarkeit und Interesse sind Wertungen (keine als Bool). 10 vH mindestens, Einsparung echt höher: richtig. §§ 7, 8 kennen keine Frist in Tagen; Prüfanlässe: Auftragsübernahme und jede Abrechnungsperiode (Befunde 6 bis 8, 11).

**6. §§ 9, 10.** Messung, sonst Ermittlung, sonst 50 bis 70 vH; 55 bis 85 vH (Heizung), mindestens 80 vH (Kälte); Abs 2 nur Untergrenzen; Grenzwerte beidseitig getestet; mangels Vereinbarung 60/40, 70/30, 90/10 (in `Aufteilung`). Kein Widerspruch in den Zahlen; die 85-vH-Grenze (Abs 1) und die offene Obergrenze (Abs 2) sind verschiedene Fälle, `Aufteilung` hat aber keine Eingabe für den Fall nach § 4 Abs 2. Die Übergangsantwort ist innerhalb des Projekts doppelt: `Erfassung` `altesRecht`, `Aufteilung` rechnet ohne Zeitpunkt.

**7. §§ 14, 15.** Wechsel während der Periode → §§ 21, 23 (erster Periodentag zählt nicht, als Annahme ausgewiesen). Zwischenermittlung nur über den Verweis; § 23 Abs 1 bis 4 liegt außerhalb des Pakets. § 15: Gericht von Amts wegen; sonst beglaubigte Unterschrift und Antrag des Abgebers oder eines Abnehmers: richtig (Befunde 1, 9).

**8. Häufige Fehler und Liste für Paket 2** (vorhandene Texte, die nach diesem Paket falsch oder unvollständig sind):
* `Aufteilung.verbrauchsprozent`/`aufteilung` und Kopfbefund ‚Der Rahmen hält immer‘ (Aufteilung.lean:81): Nach § 5 Abs 2 ist nach dem Ausspruch „zur Gänze“ nach Fläche aufzuteilen (0 vH Verbrauch); ohne Ausspruchseingabe liefert die Funktion 70 bzw. 90. Zweite Antwort auf dieselbe Frage.
* `Aufteilung.verbrauchsprozent`, `trennungsprozent`: kein Periodenbeginn; nach § 29 Abs 10 gelten für ältere Perioden die letzten Grundsätze (die Vorfassung des § 9 kannte 60 bis 80 vH).
* `Aufteilung.Vereinbarung`: `einstimmig`, `schriftlich`, `nachfolgendePeriode` voreingestellt `true`.
* `Aufteilung.jedenfallsUnwirtschaftlich`: kein Zeitpunkt (§ 5 Abs 4 erst seit 5. 6. 2021; `NOR12078877` hat keinen Abs 4).
* `Faelle/Heizkostenabrechnung` (Kopf, ‚Nicht modelliert‘, Z. 66 f.): „rechnet mit den Kosten für Heizung und Warmwasser zusammen, wie in § 10 Abs 1 vorgesehen“: § 10 Abs 1 setzt die nach § 9 ermittelten Kostenanteile voraus; § 9 Abs 1 verlangt die Trennung. Folge: Der Satz ist falsch.
* `Fragen/Heizkosten.frage_standard_aufteilung`: ‚Ja, 70 vH‘ ohne Vorbehalt zu § 29 Abs 10 und § 5 Abs 2.
* `Fragen/Heizkosten.frage_neunzig_prozent`: „Alle Wohnungseigentümer und die Hausverwaltung“: § 13 Abs 1 verlangt Abnehmer und Abgeber; die Hausverwaltung ist nicht schon deshalb Abgeber.
* `Aufteilung`, `Abrechnung`, `Verhaeltnis`: § 29 Abs 7 (Geltung nur bei schriftlicher Vereinbarung in Altfällen) nirgends.
* MRG, WEG, WGG: nur Verweise auf das HeizKG gesehen (Suchtreffer), nichts als falsch erkannt.

## Eigene Mutanten

* A: `ausstattungsanspruch`, Reihenfolge `sonstigePflicht`/`lohntSich` vertauscht (Ausstattung.lean:208): überlebt (Befund 12).
* B: `folgeSelbstablesung`, `.nein, some true` zu `.nein, _` verallgemeinert (Erfassung.lean:269): getötet.

## Gegenprobe Offenes Recht

nicht gemacht.

## Nicht geprüft

Gate, Vollbau, Negativkontrollen, Seitenbau; `mutiere.py` nicht neu gelaufen; Zitate, Hashes und `stand/` (Automatik); Rechtssatztexte über die Werkzeugprüfung hinaus; VwGH/VfGH; `Abrechnung` und `Verhaeltnis` nur auszugsweise; Vorfassungen der §§ 10, 14, 15 (nicht im Zwischenspeicher gelesen).

## Behebung

Alle 13 Befunde am Normtext geprüft; alle tragen.

1. Behoben: `schluesselNachWechsel` (§ 14 Abs 1) ohne Betriebsaufnahme; `schluessel_bleibt` für jede Wechselart mit und ohne Aufnahme.
2. Behoben: `periodenEnde` als Eingabe, `uebergangOffen`; `altesRecht` nur bei Ende vor dem 5. Juni 2021; Spannung und Grenze (Abs 2 bis 9) im Kopf.
3. Behoben: Pandemiefläche nur bei Periodenende 6. Mai bis 31. Dezember 2020 (Kundmachung 5. Mai 2020), als Annahme 4 ausgewiesen.
4. Behoben: Stichtag bei allen drei Funktionen zu Abs 2a; gemeinsame Konstante `inkrafttreten2021`.
5. Behoben: `Kostenart.uebrigeBetriebskosten`, Ausschlüsse gehen vor.
6. Behoben: `pruefpflicht`; ohne Unternehmen der Abgeber je Abrechnungsperiode, als Lesart gekennzeichnet.
7. Behoben: Eingabe `veraenderungBestehenderAnlage`.
8. Behoben: Eingabe `liefervertragRegeltErhaltung` bei `erhaltungspflichtVerletzt` und `wieErhaltungsarbeit`; für die Betriebsanpassung nur Vorbehalt unter ‚Spannungen‘.
9. Behoben: `regelnBeiWechsel` nimmt `Wechsel`.
10. Behoben: Eingabe `versorgungNach4Abs2`.
11. Behoben: leere Liste ergibt `offen`.
12. Behoben: Beispiel ergänzt; Mutant A wird gebrochen.
13. Behoben: Wortlaut ohne „nur“; Annahme 1 nennt `none`.

Die Liste für Paket 2 ist in den Paketbericht übernommen und nicht umgesetzt.
