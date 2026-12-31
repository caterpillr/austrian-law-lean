# Review: Weingesetz 2009, Qualitätsstufen, Prüfnummer, Lese, Strafen (31. 12. 2026)

Geprüft: `WeinG/Qualitaetsstufen.lean`, `WeinG/Pruefnummer.lean`, `WeinG/Lese.lean`, `WeinG/Strafen.lean`,
`Fragen/WeinStufen.lean`. Keine Rechtsauskunft.

## Was geprüft wurde und wie

* Zuerst der Gesetzestext (gespeicherte Gesamtfassung der Gesetzesnummer 20006524: §§ 2 bis 6, 9 bis 12, 16, 18, 25, 57, 61,
  71 bis 74) und die Fragen; Grenzfälle wurden von Hand aus dem Wortlaut hergeleitet, erst dann wurden die Module gelesen.
  Beim Lesen der Fragen waren auch die Antworten sichtbar, die Fragen sind also nicht blind beantwortet.
* Grenzwerte (KMW, Alkohol, Säure, Restzucker, 2,4 g/l, 9/19/21 Uhr, vier und fünf Wochen, zwei Jahre, Strafhöchstmaße)
  stimmen mit dem Wortlaut überein; keine verdrehte Ungleichung gefunden.
* Einzelne Gegenbeispiele mit `#eval` nachgerechnet (Befunde 1, 6, 7, 10, 13 sowie die Meldung am Vortag).
* Bestätigt: § 61 Abs 3 Z 2 verweist weiter auf § 11 Abs 3, dessen Fassung vor 2016 die Abgabe an den Verbraucher regelte.
  Die Kette § 11 Abs 2 Z 4, § 16 Abs 2, § 18 Abs 1 Z 3, § 57 Abs 1 Z 1 trägt. In der gespeicherten Gesamtfassung folgt auf
  § 37 der § 41. Ob §§ 38 bis 40 aufgehoben sind, wurde nicht geprüft (RIS-Abfrage außerhalb des erlaubten Zeitfensters).
* Judikatur an gespeicherten Seiten: VwGH Ra 2017/10/0015 stimmt mit der Darstellung überein. Die Behauptung zur Wortsuche
  „Prüfnummer“ stimmt nicht (Befund 3).
* Während der Prüfung wurden `Pruefnummer.lean` und `Qualitaetsstufen.lean` im Arbeitsbaum ergänzt (Abschnitt
  „Nicht modelliert“); die Funde unten sind davon nicht erledigt.

## Klasse 1

Keine.

## Klasse 2

1. **`Qualitaetsstufen.praedikatImVerkehr` prüft die Qualitätsweineigenschaft nicht.** § 11 Abs 1 und 2 setzen
   Qualitätswein voraus (§ 10 Abs 1). Die Funktion hat keine Eingabe für Säure, Alkohol, Herkunft, Rebsorten, Eigenart,
   Fehler und Menge und gibt `.erfuellt`, obwohl zum Beispiel die Säure unter 4 g/l liegen kann.
   *Vorschlag:* `Wein` als Eingabe, `qualitaetswein stichtag true w` einrechnen, Gegenbeispielsatz.
2. **Strohwein nach genau zwei Monaten: Prosa gegen Modell.** Der Abschnitt ‚Wortlautfragen‘ sagt, das Modell gebe
   `offen`. `strohweinReif .genauZwei` ist aber `Bool`, und `stufeErfuellt` gibt `.nichtErfuellt`; keine Funktion rechnet
   Satz 4. *Vorschlag:* Text berichtigen: Kein Strohwein (Satz 2 verlangt 30°); offen ist nur die Folge als
   Qualitätswein, und die ist nicht modelliert.
3. **Aussage zur Rechtsprechung falsch.** `Pruefnummer.lean` sagt, die VwGH-Treffer zu „Prüfnummer“ beträfen die
   Weingesetze 1985 und 1999 oder andere Fragen. VwGH 2013/10/0090 (21. 1. 2015) wendet § 25 Abs 1 und § 10 Abs 1 Z 4
   Weingesetz 2009 an (Prüfnummer nach negativer sensorischer Prüfung versagt, Beschwerde abgewiesen). Damit ist auch der
   Satz in `Qualitaetsstufen.lean`, keine Entscheidung lege § 10 Abs 1 aus, nicht haltbar. *Vorschlag:* Entscheidung
   lesen, in beiden Köpfen nennen, Sätze berichtigen.
4. **Befund in `Pruefnummer.lean` zu weit.** „Mehr als fünf oder mehr als 20 000 Liter: der Tarif muss nichts Kostenloses
   vorsehen“. Die ersten fünf Untersuchungen bleiben kostenlos. *Vorschlag:* ‚Für eine sechste Untersuchung oder eine
   Untersuchung mit mehr als 20 000 Litern muss der Tarif keine Kostenfreiheit vorsehen.‘
5. **`Strafen.lean`, Annahme zur Subsidiarität.** „Für § 61 gilt dieselbe Subsidiarität“ trifft auf Abs 4 nicht zu: Dort
   tritt die Verwaltungsübertretung nur hinter eine gerichtlich strafbare Handlung zurück, nicht hinter jede strengere
   Bestimmung. `geldstrafeZulaessig … .abs4 .ja` gibt auch bei einer strengeren Verwaltungsstrafe `none`.
   *Vorschlag:* für Abs 4 eine eigene Eingabe (gerichtlich strafbar).
6. **`Strafen.gericht` unterstellt den Tatbestand.** `gericht … 3 .vorsatz .nein` gibt den Strafrahmen ohne
   Täuschungszweck (ebenso Z 4; Z 5 und Z 7 verlangen eine bestimmte Person). Ohne Täuschungszweck gilt § 61 Abs 3 Z 6.
   *Vorschlag:* Eingabe `tatbestandErfuellt : Wertung` (oder Täuschungszweck), mindestens ausdrücklich in Docstring und
   Annahmen.

## Klasse 3

7. **`Lese.vorfuehrung` ohne Ausnahme für Spätlese.** § 12 Abs 5 Satz 3: Spätlesetrauben müssen beim Einsatz von
   Vollerntern nicht in loser Schüttung vorgeführt werden. Die Funktion gibt etwa um 21:40 `.nichtFristgerecht`, auch
   wenn gar keine Vorführpflicht besteht; Sätze 2 bis 5 stehen nicht unter „Nicht modelliert“. *Vorschlag:* Eingabe
   Spätlese mit Vollernter (`.keinePflicht`), Rest ausweisen.
8. **Zweite Bezeichnung.** `stufeErfuellt` gibt für Beerenauslese mit `zweiteStufe = true` `.erfuellt`
   (`keine_zweite_bezeichnung`, dritter Teil). Ist die zweite Bezeichnung Eiswein oder Strohwein, ist sie nach Z 6 und 7
   verboten. *Vorschlag:* `zweiteStufe : Option Stufe`.
9. **Nicht ausgewiesene Teile von § 11 Abs 1:** ‚Ruster Ausbruch‘ und das Verbot der Bezeichnung ‚Ausbruch‘ (Z 5),
   die Verschnittverbote und der Rückfall auf Qualitätswein beim Strohwein (Z 6 und 7). *Vorschlag:* unter „Nicht
   modelliert“ nennen.
10. **`Strafen.veroeffentlichung` ohne § 57 Abs 4 Satz 2** (Verurteilung nach strengerem Strafgesetz): ohne zwei
    Vorverurteilungen ein sicheres `.nein`. Ob Satz 2 die Voraussetzungen des Satzes 1 verlangt, ist eine Frage des
    Wortlauts („auch“). *Vorschlag:* Eingabe mit Ausgang `.offen`, oder ausdrücklich ausnehmen.
11. **`Strafen.verfolgungUnzulaessig`** setzt den späteren Erfolg fest auf `none` (§ 31 Abs 1 VStG, auf den die eigene
    Lesart verweist). *Vorschlag:* als Eingabe durchreichen oder als Annahme nennen.
12. **`Strafen.lean`, Abdeckung.** Die Tatbestände des § 61 Abs 1 bis 3 und § 57 Abs 1 Sätze 2 und 3 (Geldstrafe neben
    Freiheitsstrafe, Nutzen) stehen nicht unter „Nicht modelliert“; die `@key` für § 61 Abs 1, 3 und 4 sitzen an
    Funktionen, die nur die Höchstbeträge rechnen. *Vorschlag:* ausweisen.
13. **Frage zur Jahresfrist zu allgemein.** ‚Vor mehr als einem Jahr beendet‘ führt nicht immer zu ‚Nein‘: Tatende
    3. 10. 2025, am 5. 10. 2026 gibt das Modell selbst `some false` (Fristende am Samstag verschoben); auch ein späterer
    Erfolg verschiebt den Beginn. *Vorschlag:* ‚in der Regel‘ mit beiden Vorbehalten, oder Daten in die Frage.

## Klasse 4

14. § 61 Abs 3 Z 2: Die alte Fassung nannte den 1. Mai (auch für Auslese) und nur in Flaschen abgefüllte Weine; bei
    statischer Lesart des Verweises wäre das `.nein` ab 1. Jänner bzw. 1. April zu früh. Die Gegenlesart nennen.
15. § 25 Abs 4: Die Gegenlesart (Sperre schon während der vier Wochen) ist nicht genannt; der Befund steht als Tatsache.
16. § 12 Abs 3: Eine Meldung am Vortag ist `.nichtFristgerecht`; die Gegenlesart (‚bis 9 Uhr‘ als spätester Zeitpunkt)
    nennen.
17. § 11 Abs 3: `erntejahr` ist das Kalenderjahr der Ernte, nicht der Jahrgang (Eisweinlese im Jänner); im Docstring sagen.
18. Frage zur sechsten Untersuchung: ‚Der Tarif muss höchstens fünf … kostenlos stellen‘ ist missverständlich; besser ‚Der
    Tarif muss nur bis zu fünf … kostenlos stellen‘.
19. `Pruefnummer.weitereVersagen` gibt für `tag` vor der Zustellung `.ja` (unmögliche Eingabe); abfangen.

## Erledigung (Autor, 31. Dezember 2026)

Jeder Fund wurde gegen Code und Normtext gelesen, Fund 3 gegen den gespeicherten Text von VwGH 2013/10/0090.

* 1: `praedikatImVerkehr` nimmt den ganzen `Wein` und verlangt § 10 Abs 1; Gegenbeispiele im Satz ergänzt.
* 2, 9, 17: Kopf von `Qualitaetsstufen` berichtigt bzw. ergänzt (Strohwein-Rückfall, Ruster Ausbruch, Verschnittverbote,
  Erntejahr).
* 3: VwGH 21. 1. 2015, 2013/10/0090 in beiden Köpfen genannt.
* 4, 15: Befund und Gegenlesart in `Pruefnummer` berichtigt.
* 5: Eingabe `vorrang` mit der Regel je Absatz.
* 6: `gericht` hat die Eingabe `tatbestandErfuellt`; Satz `gericht_tatbestand`.
* 7: `vorfuehrung` mit der Ausnahme für Spätlesetrauben aus dem Vollernter; übrige Sätze als nicht modelliert markiert.
* 8: `zweiteStufe : Option Stufe`, Verbot in beide Richtungen.
* 10: § 57 Abs 4 Satz 2 ausdrücklich ausgenommen (Docstring und Marke).
* 11: `verfolgungUnzulaessig` nimmt den später eingetretenen Erfolg als Eingabe.
* 12: im Kopf von `Strafen` als nicht modelliert genannt.
* 13, 18: Fragen auf feste Daten bzw. „nur bis zu fünf“ umgestellt.
* 14, 16: Gegenlesarten in die Köpfe geschrieben.
* 19: Tag vor der Zustellung ergibt `offen`.
