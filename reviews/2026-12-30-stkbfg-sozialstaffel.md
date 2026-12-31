# StKBFG 2019 (Sozialstaffel, Kürzung, Betriebsmonate, Überbrückungshilfe): unabhängiges Review

## Gelesen

`StKBFG/Sozialstaffel.lean`, `StKBFG/Kuerzung.lean`, `StKBFG/Ueberbrueckung.lean`, `Fragen/KinderbetreuungFoerderungSteiermark.lean`.
Gesetzestext (Fassung 29. 12. 2026): §§ 1 bis 4, 8 bis 11, 28 bis 29a. Zuerst der Text mit eigenen Antworten, dann das Modell.

## Bestätigt

- Alle vier Sozialstaffel-Tabellen (§ 9 Abs 2, § 10 Abs 2) und die neun Stufengrenzen stimmen zeichengenau; Grenzen inklusiv.
- Fiktive Stufen: 3 386,67 Euro Stufe 10, 3 386,68 Euro Stufe 11. Rückstufung mit Untergrenze 1.
- Kürzung 10/30/50/70/100, Minderausstattung 20 je Monat, 407 minus vereinbarte Stunden, 63/37, § 29a-Daten, 23./24. Dezember.
- Wörtliche Zitate der drei Modulköpfe stehen im Text. Nicht gebaut; die Beweise sind nicht nachgeprüft.

## Funde

Klassen: 1 falsches Ergebnis, 2 fehlende Voraussetzung oder Überdehnung, 3 Ungenauigkeit, 4 Prosa.

1. **Klasse 1, `monatsbeitrag`, `hoechstbeitragMonat`:** Für ein Kind im Pflichtjahr ist bis 30 Wochenstunden kein Kostenbeitrag
   einzuheben (§ 4 Abs 1 lit e, § 8 Abs 1 Z 2). Beide Funktionen kennen das Pflichtjahr nicht: bei acht Stunden und 2 500 Euro
   `some 12044`, nach dem Text höchstens der Beitrag für die zwei Stunden darüber (3011). Vorschlag: Eingabe für die freien Stunden
   (Hauptferien ausgenommen).
2. **Klasse 1, `ersatzfaehigeStunden` mit `ersatzMonat`:** Die Hilfsfunktion liefert bei acht Stunden 2, bei zehn 4; `ersatzMonat`
   verlangt mindestens 6 und gibt dafür `none`. Der Pflichtjahr-Ersatz lässt sich für acht und zehn Stunden nicht rechnen.
   Vorschlag: die Halbtags-Schranke an der Einschreibung prüfen, den Ersatz für die verbleibenden Stunden rechnen, Satz über die
   Zusammensetzung. Außerdem (Klasse 2) gilt § 8 nicht in den Hauptferien (Abs 2): dort sind alle Stunden ersatzfähig.
3. **Klasse 2, `tabelle`:** Für Zweijährige im Kindergarten und im heilpädagogischen Kindergarten wird fest `abDrei` gegeben, also
   die Lesart, nach der das 3. Lebensjahr mit dem zweiten Geburtstag beginnt. Nach der anderen Lesart (ab drei Jahren) trifft keine
   Tabelle zu. Bei alterserweiterten Gruppen hält das Modell die Frage offen. Vorschlag: auch hier `none` für 2
   (`tabelle_zweijaehrige` anpassen) oder die Lesart im Kopf mit Gegenlesart nennen.
4. **Klasse 2, `hoechstbeitragMonat`:** `f.staffelAngeboten = false` wird nicht gelesen. Ohne angebotene Staffel gibt es keinen
   Höchstbeitrag nach § 9, die Funktion nennt trotzdem einen. Vorschlag: `none`.
5. **Klasse 2, `Antrag`, `foerderungBetrag`:** Es fehlt „im eigenen Haushalt tätig“ und bei der Förderungsnehmerin beschäftigt
   (§ 3 Abs 5 erster Satz). Die monatliche Wahl (Z 6) und die Auszahlung (Z 7) sind Voraussetzungen, gehen aber nicht in den Betrag
   ein: ohne Wahl gibt es denselben Betrag. Vorschlag: als Eingaben aufnehmen.
6. **Klasse 2, `ferienAlsBetriebszeit`:** `.nein` ab vier Wochen. Z 4 ist eine Höchstgrenze („bis zu“): bis zu drei Wochen zählen
   weiterhin. Vorschlag: anrechenbare Wochen ausgeben (bei Weihnachtsferien mindestens zwei, die dritte offen).
7. **Klasse 3, `foerderStunden`:** Unter 100 und über 407 Stunden ist Z 4 nicht erfüllt, also keine Förderung, nicht „keine
   Antwort“ (`stkbfg_stunden_grenzen`, `foerderungBetrag`). Der Docstring von `foerderungBetrag` sagt außerdem `none` bei weniger als drei
   Monaten, der Code gibt `some 0`.
8. **Klasse 3, `frage_stmk_kuerzung`:** Der vierte Monat ab September 2026 ist Dezember 2026, der Satz rechnet `⟨2027, 1, 1⟩`.
9. **Klasse 3, Gate:** `python3 tools/stellen.py AustrianLawLean/StKBFG/*.lean` meldet 44 Fehler. Die Köpfe schreiben die
   Gesetzesnummer ohne Code-Schrift, so greift die Kurzform der Tags nicht. Vorschlag: „Gesetzesnummer `20001504`“, dann erneut
   laufen lassen (die Abdeckung ist dadurch noch ungeprüft).
10. **Klasse 3, Fassungen:** `gesetzstaffel` gibt Beträge nur für 2023/24, `Fall.voraussetzungen` und `ersatzMonat` folgen § 9
    Abs 1 Z 1, 2 und Abs 6 in der Fassung ab 14. 9. 2026. Vorschlag: im Abschnitt Geltungsbeginn nennen.
11. **Klasse 4, `frage_stmk_geschwister`:** Ein Kind im Pflichtjahr mit sechs Stunden zahlt in beiden Familien nichts; die Antwort
    „Ja, außer …“ nennt das nicht und steht auf einem Zahlenbeispiel („im Modell“ dazusetzen).
12. **Klasse 4, `frage_stmk_ueberbrueckung`:** „nur wenn 100 bis 407“ liest sich als einzige Bedingung; Z 1 bis 3, 5 bis 7 und die
    drei Monate kurz erwähnen. Der Satz von 5,69 Euro ist seit 2024 anzupassen.
13. **Klasse 4, `Kuerzung`:** Die Zählung „je angefangene vier Wochen“ für wochenweise geöffnete Einrichtungen (§ 4 Abs 4) fehlt
    unter Nicht modelliert. Die 100-Prozent-Grenze steht im Text bei der Aufrechnung; `gesamtkuerzung` wendet sie allgemein an
    (vertretbar, als Lesart nennen).
14. **Klasse 4:** `Betreuung.lean` führt die Sozialstaffeln noch als nicht modelliert. Im Kopf von `Sozialstaffel.lean` steht der
    Abschnittsname in „…“ (Hausstil: ‚…‘).

## Erledigung

Jeder Fund wurde gegen den Gesetzestext geprüft. Danach wurden die RIS-Seiten zu den früheren Fassungen, zur
Durchführungsverordnung 2023 und zur Rechtsprechung gelesen (30. 12. 2026).

| Nr. | Ergebnis |
|---|---|
| 1 | Behoben: `monatsbeitrag` und `hoechstbeitragMonat` haben die Eingaben Pflichtjahr und Hauptferien (`beitragsStunden`, `pflichtjahr_beitrag`). |
| 2 | Behoben: `ersatzMonat` prüft die Einschreibung an allen Stunden und rechnet die beitragspflichtigen; in den Hauptferien zählen alle. |
| 3 | Lesart mit Gegenlesart im Kopf benannt; `tabelle` unverändert. |
| 4 | Behoben: ohne angebotene Sozialstaffel `none`. |
| 5 | „Im eigenen Haushalt“ ist ein Feld von `Antrag`. Z 6 und Z 7 bleiben eigene Funktionen, der Docstring sagt, dass sie nicht in den Betrag eingehen. |
| 6 | Behoben: `ferienBetriebswochen` gibt die anrechenbaren Wochen (höchstens drei; neben Weihnachten über zwei `none`). |
| 7 | Betrag: außerhalb des Stundenrahmens `some 0`, Docstring berichtigt. `foerderStunden` bleibt `none` (keine geförderte Stundenzahl). |
| 8 | Behoben: 1. Dezember 2026. |
| 9 | Behoben: Gesetzesnummer in Code-Schrift; fehlende Sätze des § 3 zugeordnet. |
| 10 | Im Abschnitt Geltungsbeginn genannt, mit dem Vergleich zur Vorfassung. |
| 11 | Antwort ergänzt (Pflichtjahr, „im Regelfall“). |
| 12 | Antwort nennt Stundenrahmen, drei Monate und weitere Voraussetzungen; die Anpassung des Stundensatzes steht im Modulkopf. |
| 13 | Unter „Nicht modelliert“ und „Lesarten“ ergänzt. |
| 14 | `Betreuung.lean` und die Anführungszeichen berichtigt. |

Zusätzlich aus den früheren Fassungen: Die Prozentsätze des § 4 Abs 4 und Abs 5 gelten wortgleich seit 1. 1. 2024, der Stichtag von
`kuerzungSpaetAm` wurde entsprechend vorgezogen. Die Regeln des § 1 Abs 4 zu September, Ferien, Schließtagen und Zusammenlegung sind
erst seit 14. 9. 2026 im Text; der Modulkopf sagt das. Diese Änderungen nach dem Review hat der Reviewer nicht gesehen.

Nach dem Review außerdem ergänzt (vom Reviewer nicht gesehen): `wochenBetrag` (§ 9 Abs 2 zweiter Satz, Abs 5 dritter und vierter Satz), weil das Stellen-Gate diese drei Sätze als nicht zugeordnet meldete.
