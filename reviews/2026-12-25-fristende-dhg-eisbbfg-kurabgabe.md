# Review Fristende an freien Tagen (§§ 6, 7 DHG, § 6 Abs 2 PFAG) und steirische Kurabgabe (§ 2 Kurabgabegesetz 1980)

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten.

Unabhängiger zweiter Leser. Stand 25. Dezember 2026. Nichts gebaut, nichts mutiert, außer diesem Bericht nichts geändert.

**Vorgehen:** Zuerst nur die Gesetzestexte (§§ 6, 7 DHG, Art 1 und 5 EuFrÜb samt Erklärung Österreichs, § 6 PFAG, §§ 2 und 7
Kurabgabegesetz) und die Fragesätze gelesen und die Antworten sowie die Grenztage selbst bestimmt, dann den Diff. Danach die
Rechtssätze des VwGH zur Kurabgabe abgefragt (Suchworte ‚Kurabgabe Steiermark‘, alle 19 Treffer) und §§ 1, 4, 5, 6 und 6a des
Kurabgabegesetzes gelesen.

**Ergebnis der Grenztage:** DHG § 6: erhebbar 3. Jänner 2027, letzter Tag Montag, 5. Juli 2027; erhebbar 24. Juni 2026, letzter Tag
24. Dezember 2026; erhebbar 26. September 2026, Karfreitag, offen bis 30. März 2027. § 7: Zugang 2. Jänner 2027, letzter Tag
18. Jänner. PFAG: Befassung 15. März 2025, am 16. März 2026 offen, ab 17. März ablehnbar. Kurabgabe: Alter 14 befreit, 15 nicht;
Ankunft 1. Juli 2026, ab der Nacht zum 2. Juli 2027 befreit; Nacht vom 30. Juni 2018 nicht erfasst (damals ‚unter 14 Jahren‘).
Alle stimmen mit dem Modell überein. Bei der Zuzahlung war nach dem Wortlaut allein offen, ob die „gesamten Kosten“ übernommen
werden; der Rechtssatz, den das Modul nennt, trägt das Ergebnis.

**Urteil:** Keine Befunde der Klassen 1 und 2. Befund 1 sollte vor dem Einreichen behoben werden, der Rest ist klein.

## Befunde

1. **Klasse 3, `LandesAbg/KurabgabeBefreiung.lean`, `## Annahmen` (5), `## Rechtsprechung` und `## Nicht modelliert`.** Das Modul
   sagt zur Meldung nach § 2 Abs 4, sie nenne keine Folge, und es treffe ‚keine Aussage darüber, ob die Behörde die Befreiung ohne
   Meldung anerkennt‘. Genau das hat der VwGH entschieden. Gelesen waren nur die ersten zehn von 19 Treffern; unter den übrigen:
   VwGH 2002/17/0346, ECLI:AT:VWGH:2007:2002170346.X02: »In § 2 Abs. 4 Stmk KurabgabeG ist keine Ausschlussregel derart zu
   erblicken, dass das Vorliegen des Befreiungstatbestandes bei Versäumung der in § 2 Abs. 4 Stmk KurabgabeG vorgesehenen Frist
   endgültig nicht mehr nachgewiesen werden könne.« und X03: die Befreiung geht durch die Verletzung der Obliegenheit nicht
   verloren. Gegenbeispiel zur Aussage: Wer die 24 Stunden versäumt und den Nachweis nach lit c später führt, ist nach X03 befreit.
   X05 und X08 betreffen dazu die Mitwirkungspflicht (Umstände initiativ offenlegen), X04 den Nachweis durch den
   Abfuhrpflichtigen. Die Rechnung des Modells bleibt richtig.
   **Vorschlag:** X02 und X03 unter `## Rechtsprechung` anführen, Annahme (5) darauf stützen (den Klammersatz streichen), X05/X08
   nennen und ‚die ersten zehn gelesen‘ auf alle 19 nachziehen.

2. **Klasse 4, `KurabgabeBefreiung.lean`, `## Rechtsprechung`.** Alle Rechtssätze (2007 und 2012) ergingen zur Fassung vor dem
   1. Juli 2018; lit c und Abs 4 sind nach § 7 Abs 5 mit LGBl. Nr. 54/2018 neu gefasst. Der Wortlaut von lit c, lit e, Abs 3 und
   Abs 4 ist gegenüber `LST40010271` bis auf die Rechtschreibung gleich. **Vorschlag:** diesen Satz in den Abschnitt aufnehmen.

3. **Klasse 4, `KurabgabeBefreiung.lean`, `## Befunde`.**
   * ‚Ohne weitere Befreiung stimmt das Ergebnis mit `Sonderabgaben.kurabgabe` überein‘: `ohne_weitere_gruende_wie_bisher` beweist
     nur den zahlenden Fall (kein Hauptwohnsitz, Alter ab 15, keine Ermäßigung, eine Nacht, andere Einheit). Die Befreiungen nach
     lit a und b, die beide Module kennen, sind nicht verglichen. **Vorschlag:** ‚Ein Gast ohne Ausnahmegrund und ohne Ermäßigung
     zahlt in beiden Modulen denselben Betrag‘.
   * ‚eine Zuzahlung schadet nicht, ein bloßer Zuschuss reicht nicht (`ermaessigung_gdw`)‘: Der Satz entfaltet nur `ermaessigt`;
     dass eine Zuzahlung nicht schadet, steht allein in der Beschreibung des Eingabewerts `gesamteKosten`. **Vorschlag:** den Satz im
     Docstring als ausgewiesen kennzeichnen und die Zuzahlung als Einordnung der Eingabe (VwGH 2010/17/0122) benennen, nicht als
     bewiesen. Ein Rechtsprechungssatz mit ECLI im Docstring fehlt ganz.

4. **Klasse 4, `KurabgabeBefreiung.lean`, Instanz `Verfeinerbar Ergebnis`.** Die Instanz steht ohne den verlangten Satz
   `… : Monoton …` aus `Grundlagen.WertungSchnittstelle`; `befreiung_monoton` spricht über `Wertung`, nicht über `Ergebnis`.
   **Vorschlag:** die Monotonie für `kurabgabeNacht` in den Wertungsfeldern als `Monoton` beweisen.

5. **Klasse 4, `DHG/Fristen.lean`, Kopf, Punkt ‚Verlängerung‘.** ‚ein vereinbartes Ende an einem freien Tag verschiebt sich wie das
   gesetzliche (**Analogie**: Art 5 EuFrÜb spricht von der Berechnung einer Frist)‘. Art 1 Abs 1 lit c EuFrÜb erfasst Fristen, die
   „von den Parteien“ festgesetzt sind, wenn die Berechnungsart nicht vereinbart ist. Es ist also keine Analogie, und die Klammer
   begründet keine. **Vorschlag:** ‚Art 1 Abs 1 lit c, Art 5 EuFrÜb; eine vereinbarte andere Berechnung ist nicht modelliert‘.
   Außerdem nennt der Kopf unter ‚Fassung‘ und ‚Zitate‘ weder Art 5 noch `NOR12010626`, obwohl die Verschiebung jetzt darauf beruht.

6. **Klasse 4, `Fragen/Dienstnehmerhaftung.lean`, `frage_frist_samstag`.** ‚nach OGH 1 Ob 55/13i für alle Fristen des Privatrechts‘:
   Die Entscheidung spricht von allen materiell-rechtlichen Fristen des Privatrechts; verfahrensrechtliche sind nicht gemeint.
   **Vorschlag:** ‚materiell-rechtlichen‘ ergänzen (im Modulkopf steht es richtig).

## Geprüft ohne Befund

* Art 5 EuFrÜb gilt für die Klage nach § 6 DHG und den Widerspruch nach § 7 (Handlung vor Ablauf); die Erklärung Österreichs nimmt
  nur Wahlen, Volksabstimmungen und Volksbegehren aus. Der Karfreitag ist notifiziert und bleibt offen, der 24. Dezember nicht.
* Art II Abs 1 DHG (Altfälle) steht im Kopf und ändert für die gerechneten Daten nichts.
* § 6 Abs 2 PFAG: Jahrestag, offene Spanne und Vorrang der feststehenden Mutwilligkeit stimmen; die Anwendung von Art 5 ist als
  Lesart mit Gegenlesart ausgewiesen.
* Die wörtlichen VwGH-Stellen in »…« (2002/17/0346, 2010/17/0196 X02 und X06, 2010/17/0122 X03) stehen so in den Rechtssätzen.
* §§ 1, 4, 5, 6, 6a Kurabgabegesetz: kein Einfluss auf die gerechneten Ergebnisse, wie im Prüfblatt vermerkt. § 2 gilt nach der
  Abfrage mit Datum 1. Juli 2027 unverändert.

## Erledigung

| Fund | Klasse | Was geschehen ist |
|---|---|---|
| 1 Meldung nach § 2 Abs 4 | 3 | Am RIS nachgelesen und bestätigt: VwGH 2002/17/0346 X02 und X03 in `AustrianLawLean/LandesAbg/KurabgabeBefreiung.lean` zitiert, Annahme (5) berichtigt, X05 und X08 (Mitwirkung) ergänzt, alle 19 Treffer gelesen. |
| 2 Rechtssätze zur alten Fassung | 4 | Hinweis im Kopf: Übertragung auf die Fassung LGBl. Nr. 54/2018 ist eine Anwendung. |
| 3 Befunde | 4 | Befund auf den zahlenden Gast eingeschränkt, `ermaessigung_gdw` als ausgewiesen bezeichnet, Zuzahlung als Eingabe benannt, Satz `nachweis_befreit` mit ECLI. |
| 4 Monotonie des Ergebnistyps | 4 | Satz `kurabgabe_monoton` mit Beispiel. |
| 5 Vereinbartes Ende, Art 5 | 4 | `AustrianLawLean/DHG/Fristen.lean`: Art 1 Abs 1 lit c EuFrÜb statt „Analogie“, Art 5 mit Dokumentnummer. |
| 6 „alle Fristen“ | 4 | Frage `frage_frist_samstag`: „alle materiell-rechtlichen Fristen“. |
