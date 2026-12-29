# Review: Wiener Baulärmgesetz §§ 2–4 und Kärntner Wegfreiheit § 2 Abs 1 (29. 12. 2026)

Geprüft: `AustrianLawLean/WrBaulaermG/Baulaerm.lean`, `AustrianLawLean/KrntWegfreiheitG/Wegfreiheit.lean`,
`AustrianLawLean/Fragen/Baulaerm.lean` gegen den Gesetzestext (Methode: `semantische-pruefung`). Zuerst eigene Antworten aus Text,
Fragen und Signaturen, dann Vergleich mit den Rümpfen. Die Funde F2, F9 und F13 sind mit `#eval` nachgerechnet. Es wurde nichts am
Code geändert.

## Übereinstimmung

* Nachtzeit: 5.59 Uhr ist Nacht, 6.00 Uhr nicht mehr; Ende um 20.00 Uhr berührt die Nacht nicht, 20.01 Uhr schon; 19–21 Uhr und
  22–2 Uhr berühren sie.
* 5 Prozent: genau 5 % ist `offen`, darüber `ja`, nie `nein`; die Ungleichung `5 * gesamt < 100 * belastung` ist richtig.
* Treibjagd: 1. bis 14. sind 14 Tage (`ja`), 1. bis 15. sind 15 Tage; Sperre über die Jagd hinaus `nein`; zweite Sperre in Juni bis
  August `nein` (eine Zählung für alle drei Monate, je Jahr).
* Die Angaben zu LVwG Wien VGW-001/069/14888/2018, VwGH Ra 2019/05/0107 und LVwG Kärnten KLVwG-2483/29/2019 stimmen mit dem im RIS
  Gelesenen überein.

## Klasse 1 (verdrehte Ungleichung, falsche Rundung)

Keine.

## Klasse 2 (sachlicher Widerspruch)

**F1. Falsche Fundstelle der 5-Prozent-Grenze bei den Grenzwerten.** `kostenGrund` („§ 3 Abs 5 lit b, mit der Grenze aus § 2 Abs 4
Satz 2“), `ueberFuenfProzentFestgestellt`, der Kopf, der Befund zur 5-Prozent-Grenze und die Antworten in
`frage_kosten_sechs_prozent` und `frage_kosten_fuenf_prozent` stützen die Ausnahme auf § 2 Abs 4. Dieser gilt nach seinem Wortlaut
nur „im Sinne der Abs. 2 und 3“ des § 2. § 3 Abs 5 lit b hat eine **eigene** Definition mit derselben 5-%-Regel. Das Kopfzitat
bricht lit b vor diesen Sätzen ab. Das Ergebnis bleibt gleich, die Begründung nicht.
Vorschlag: § 3 Abs 5 lit b vollständig zitieren, in den Antworten und Docstrings dort verankern, `@key 20000056/p3/abs5/litb` an
`ueberFuenfProzentFestgestellt`; § 2 Abs 4 nur als gleichlautende Regel für § 2 Abs 2 und 3 nennen.

**F2. Unmögliche Sperre ergibt `ja`.** `absperrungStehtNichtEntgegen` prüft nicht, ob `sperrBeginn ≤ sperrEnde`. `inJagdzeit`
prüft nur Beginn der Jagd ≤ Sperrbeginn und Sperrende ≤ Ende der Jagd. Jagd 1.–14. 10., Sperre „5. 10. bis 1. 9.“ ergibt `ja`,
ebenso „20. 11. bis 5. 10.“.
Vorschlag: `Datum.le a.sperrBeginn a.sperrEnde` verlangen (sonst `offen`), mit Beispiel.

**F3. 15-Tage-Jagd: Lesart entschieden, obwohl die Fragen `offen` versprechen.** Der Kopf von `Fragen/Baulaerm.lean` sagt „Wo der
Text schweigt, ist die Antwort offen.“ `frage_kaernten_15_tage` antwortet `nein` für eine Sperre am fünften Jagdtag, und die Antwort
sagt selbst, der Text ordne das nicht ausdrücklich an. § 2 Abs 1 Satz 2 begrenzt die Dauer der Jagd; ob eine Sperre innerhalb der
ersten 14 Tage dadurch unzulässig wird, sagt er nicht. Die Lesart steht nur im Modulkopf, nicht am Docstring der Funktion, und kein
Satz zeigt den Unterschied.
Vorschlag (bevorzugt): Sperre innerhalb der ersten 14 Tage bei längerer Jagd `offen`, Sperre ab dem 15. Tag `nein`. Sonst die Lesart
am Docstring von `absperrungStehtNichtEntgegen` nennen, ein Gegenbeispiel ergänzen und den Kopf der Fragen einschränken.

## Klasse 3 (überzogene Behauptung, nicht mitbewiesen)

**F4. `@key` deckt nicht Modelliertes.** `absperrungMitStichtag` trägt `@key 10000006/p2`, also auch Abs 2 (Anzeige) und Abs 3
(Bürgermeister), die „Nicht modelliert“ sind. `nachtarbeitMitStichtag` trägt `@key 20000056/p4`, also auch Abs 2 (Auflagen) und
Abs 4 (Frist). Die Stellenabdeckung meldet sie so als modelliert.
Vorschlag: diese Schlüssel entfernen, `@key` je modelliertem Absatz (`p2/abs1`; `p4/abs1`, `abs3`, `abs5`), für den Rest
`@nicht-modelliert` mit Grund; danach `tools/stellen.py`.

**F5. „oder nach 20.00 Uhr endet“ ist nicht bewiesen.** `nacht_beginn_vor_sechs_uhr_ist_nacht` hat nur die Hypothese
`beginn < 360`. Docstring und Befund behaupten auch den zweiten Fall.
Vorschlag: zweiter Satz mit `1200 < ende`.

**F6. „oder darunter … offen“ nur an einem Punkt bewiesen.** `fuenf_prozent_genau_offen` zeigt nur genau 5 %. Der erste Wert darüber
(`5000001`) fehlt.
Vorschlag: `¬ 5 * g < 100 * b → kostenGrund b g = offen` und ein Beispiel `kostenGrund 5000001 100000000 = ja`.

**F7. `sommer_september_erlaubt` zeigt nicht „erlaubt“.** Bewiesen ist nur `sommerSperreOk … = true`. Docstring („ist erlaubt“),
Name und Befund sagen mehr.
Vorschlag: den Satz über `absperrungStehtNichtEntgegen` (mit Jagd im September, `ja`) führen, sonst „die Sommerregel steht nicht
entgegen“.

**F8. Rechtskräftige Bewilligung ohne festgestellten Grund.** `bewilligungGreift` gibt `offen`, auch bei `grund = nein`. Nach eigener
Lesart wirkt ein rechtskräftiger Bescheid: lit a bis c sind Voraussetzungen der Erteilung, § 4 Abs 3 knüpft an die rechtskräftige
Erteilung (nicht an Rechtsprechung geprüft). Der Befund („Eine rechtskräftige Bewilligung … sind die Wege“) und die Antwort zu
`frage_nachts_21_uhr` („Ausnahmen gibt es nur bei rechtskräftiger Bewilligung, …“) lesen ebenso und passen nicht zum `offen`.
Außerdem fasst `grund` drei Merkmale in einer Wertung zusammen.
Vorschlag: bei Rechtskraft `ja`; soll `offen` bleiben, Befund und Antwort um „mit nachgewiesenem Grund“ ergänzen.

**F9. Arbeiten ab 24 Stunden werden als Tagarbeit gerechnet.** `beruehrtNachtzeit` kennt nur Uhrzeiten. `⟨480, 480, …⟩` (8 Uhr bis
8 Uhr) und `⟨600, 660, …⟩` (10 Uhr bis 11 Uhr des Folgetags) ergeben `ja`. Die Annahme „Zeitraum“ nennt die Grenze nicht.
Vorschlag: Annahme „Dauer unter 24 Stunden“ in Kopf und Feld-Docstring; `beginn = ende` (und Werte über 1440) als `offen`.

**F10. Sechs-Prozent-Frage.** Die Frage gibt eine Behauptung des Bauherrn wieder, die Antwort sagt „Damit ist der wirtschaftliche
Grund da“. Nach § 3 Abs 5 lit b zählen die geschätzten Gesamtkosten nach behördlich geprüften Kostenvoranschlägen; außerdem „kann“
die Behörde bewilligen.
Vorschlag: „Trifft die Belastung nach der behördlichen Prüfung zu, …“ und das „kann“ nennen.

## Klasse 4 (kleinere Unschärfen)

* **F11.** `beruehrtNachtzeit`: „1200 (20.00 Uhr) schon“ gehört zur Nacht, das Beispiel zeigt aber, dass ein Ende um 1200 die Nacht
  nicht berührt. Vorschlag: „Die Arbeit läuft in [beginn, ende)“ dazuschreiben.
* **F12.** `grenzwert_ohne_grund_nein`: Docstring allgemein, Satz nur für Interessen `offen`. Vorschlag: `∀ i`.
* **F13.** `kostenGrund 1 0 = ja`: Gesamtkosten 0 (unmöglich oder unbekannt) sollten `offen` ergeben.
* **F14.** Kopf von `WrBaulaermG/Baulaerm.lean` und der Fragen nennen „und 6“; § 6 ist nicht modelliert. Vorschlag: streichen oder
  als „nur Strafrahmen zitiert“ kennzeichnen.
* **F15.** `KrntWegfreiheitG/Wegfreiheit.lean`, „Nicht modelliert“: „kein Stand für Fristen“ zu §§ 3 und 4 ist unverständlich; zu
  § 2 Abs 2 wird die Verschiebung der Rückwärtsfrist „auf den vorangehenden Werktag“ als feststehend dargestellt, sie ist eine offene
  Lesart.
* **F16.** `frage_kaernten_15_tage`: „Lesart dieser Auskunft“ widerspricht „Keine Rechtsauskunft“; „Lesart des Modells“.

Keine Rechtsauskunft.

## Erledigung

| Fund | Erledigung |
|---|---|
| F1 | Fünf-Prozent-Regel an § 3 Abs 5 lit b verankert, Zitat ergänzt |
| F2 | Sperrende vor Sperrbeginn: `offen` |
| F3 | Gegenlesart in der Antwort genannt |
| F4 | Sammel-Schlüssel an den Stichtagsfunktionen entfernt |
| F5, F6, F7, F12 | Sätze ergänzt oder an die Hauptfunktion gebunden |
| F8 | Texte nennen die Bewilligung mit Grund |
| F9, F13 | Gleicher Beginn und Ende und Gesamtkosten 0: `offen` |
| F10, F14 bis F16 | Antwort und Köpfe berichtigt |
| F11 | unverändert, die Lesart steht in den Annahmen |

## Nachtrag: blinde Nachrechnung

Ein weiterer Agent hat die Fragen zu den neuen Gesetzen (Wiener Baulärm, Wegfreiheit, K-ChG, Katastrophenhilfe NÖ, Wien,
Steiermark) nur aus den Gesetzestexten beantwortet. Die Antworten stimmen mit dem Modell überein, bis auf einen Punkt: Bei einer
Treibjagd von 15 Tagen und einer Sperre am 5. Tag antwortete das Modell „nein“, obwohl der Text die Folge nicht nennt. Jetzt
antwortet es dort `offen` (`sperrdauerWertung`); eine Sperre über den 14. Tag hinaus bleibt `nein`.
