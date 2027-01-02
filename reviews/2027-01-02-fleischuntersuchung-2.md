# Review: Fleischuntersuchung Salzburg (S.FlUGebVO 2024) und Steiermark (StFlUEV 2024)
Zusammenfassung: Klasse 1: 6, Klasse 2: 4, Klasse 3: 5, Klasse 4: 1. Wortlaut-Zitate der Modulköpfe stimmen (Sichtvergleich); nicht gebaut.
Pfade: St = StmkFleischUEV/Entschaedigung.lean, Sb = SlbgFleischUGV/Gebuehren.lean, Fr = Fragen/FleischuntersuchungLaender.lean.

## Klasse 1
1. St `pauschaleGesamt` (sicher). § 2 Abs 1 Z 3 lit b: mobil wird die Lebenduntersuchung nach Zeit (98,60/h) und die Fleischuntersuchung mit der HÄLFTE der Pauschale vergütet; Z 2: Großbetriebe nur Zeit (91,90/h).
   Modell: `.mobil` und `.grossbetrieb` bekommen 45,90 + 12,00 je Einheit (`… .grossbetrieb .werktag 600 false false 1 = .betrag 4590`), über 6 Einheiten `.zeitgebuehr` (lit d steht nur in Z 1).
   Richtig: groß nur `zeitGesamt`; mobil 22,95 plus Zeit für die Lebenduntersuchung. Auch `sieben_einheiten_zeitgebuehr` (∀ b) und Docstring "Kleinbetrieb oder mobile Schlachtung" anpassen.
2. Fr `frage_slbg_schafe_ermaessigung` (sicher). "Zahlt er weniger als den Regelsatz? Ja ... 32,40, sonst 37,80." § 1 Abs 2: Mindestgebühr 41,11 je Arbeitsgang.
   `gebuehrArbeitsgang` gibt bei zehn Schafen in beiden Fällen 4111. Richtig: nein, beide Male 41,11 (oder Tierzahl so wählen, dass die Mindestgebühr nicht greift, z. B. 20: 64,80 / 75,60).
3. Sb `zuschlagProzent`, Lesart 5, `zuschlag_samstag_nacht_offen`, Fr `frage_slbg_samstag_nacht` (recht sicher). § 2 Abs 1: "an Werktagen in der Zeit zwischen 22:00 und 5:30 Uhr ... um 100 %".
   § 1 Abs 1 sagt "an Werktagen, ausgenommen Samstage": Werktage schließen also Samstage ein; § 2 nimmt sie nachts nicht aus. Modell: offen ("Einen Samstagabend nennt sie nicht"). Richtig: Samstag 22:30 = 100 %.
4. Sb `mindestentschaedigung` und `gebuehrArbeitsgang` (sicher). § 3 Abs 1 "mindestens jedoch 38,67 €". `mindestentschaedigung 4111` (die Mindestgebühr selbst) = offen, weil 60 % = 24,666; jede Rundung liegt unter 38,67, also 3867.
   Ebenso ein einzelnes Schwein über 25 kg am Samstag: 725 + 50 % = 1087,5 → offen, obwohl nach Lesart 3 sicher 41,11. Offen nur, wo die Rundung das Ergebnis ändert.
5. Sb Lesart 3, `gebuehrArbeitsgang` (mittel). § 1 Abs 2 Mindestgebühr ist selbst eine "Gebühr gemäß § 1", § 2 Abs 1 erhöht diese. Modell: Ferkel am Sonntag = 41,11 (Zuschlag fällt weg).
   Gegenlesart: 82,22. Nach AGENTS.md: dort offen (oder Lesart als Eingabe) und ein Satz oder Beispiel, das den Unterschied zeigt.
6. St `zuschlagProzent`, Samstag nachts mit Verlangen (mittel bis schwach). Abs 2 Z 1 bis 3: "an Werktagen zwischen 19:30 Uhr und 5:30 Uhr ... um 100 %" (groß ab 22:00). Modell: none.
   Samstag ist gewöhnlich Werktag; Lesart 1 begründet nur den Ausschluss aus Abs 1. Vertretbar ist 100 % oder offen, aber die Lesart für die Nacht ist nicht in der Lesartenliste; ergänzen.

## Klasse 2
7. St `zeitGesamt` (sicher): `satz` ist frei und von `b` unabhängig (Großbetrieb mit 9860 rechnet). § 2 Abs 1 Z 1 lit d/g: 98,60; Z 2 lit a: 91,90. Satz aus `b` ableiten.
8. Fr `frage_stmk_zwei_einheiten` (sicher): "Bekommen Sie dafür 34,95 Euro? Ja". Nach Z 1 lit a gebührt zusätzlich der (halbe) Aufwandersatz nach Anlage 1. Richtig: "34,95 Euro Pauschalen, dazu der Aufwandersatz".
9. St "Nicht modelliert" zu Z 1 lit e (sicher): "kein Zeitmaß je Probe, also keine Rechenregel" ist falsch. "eine Entschädigung in Höhe 1/6 des Stundensatzes gemäß lit. d sowie 9,20 Euro" ist ein fester Betrag je Entnahme (98,60/6 nicht ganzcentig).
10. Sb `rueckstandZuschlag`, `mindestentschaedigung` (schwach): kein Stichtag (§ 5), anders als `gebuehrArbeitsgang`; die 38,67 gelten nur für SFU, Trichinen, Überprüfungen, die Funktion wendet sie auf jede Gebühr an (auch TP 4) ohne Eingabe oder Annahme.

## Klasse 3
11. St Befund "Ohne Verlangen ... für Samstag, Sonntag und Werktag außerhalb der Zeit keinen Satz (`ohne_verlangen_offen`)": der Satz beweist nur den Samstag (sicher).
12. Sb `mindestentschaedigung_untergrenze`: Docstring "nie niedriger als die Gebühr mal 60 % ... und nie unter 38,67", bewiesen ist nur `3867 ≤ v` (sicher).
13. Sb Lesart 2 sagt, TP 1 und 2 würden je Einheit gerechnet, "Nicht modelliert" sagt, TP 2 sei nicht modelliert (Letzteres stimmt). TP 4 (30,21 je Viertelstunde) fehlt dort ganz. In St fehlt Z 3 lit b in "Nicht modelliert" (sicher).
14. Fr `frage_stmk_samstag_verlangt`: ohne Verlangen ist nicht der Zuschlag offen (Abs 2 gibt ihn nur auf Verlangen), sondern der Grundbetrag; "68,85 Euro statt 45,90 Euro" unterstellt 45,90 ohne Verlangen, wo das Modell offen sagt (sicher).
15. St Befund "Ab der siebten Einheit gilt die Zeitentschädigung": lit d sagt "von mehr als sechs Untersuchungseinheiten in einem Schlachtvorgang"; naheliegend gilt sie dann für den ganzen Vorgang. "Ab der siebten" liest sich als nur für die Einheiten 7+. Lesart nennen.

## Klasse 4
16. Sb: Docstring samt `@key p2/abs1` von `zuschlagProzent` hängt an `inductive Tagesart`; `@key p1/abs1`, St `@key p2/abs1` beanspruchen den ganzen Absatz trotz großer Lücken; Befund "Eine Zahl, die keine volle Einheit ergibt" ist nur für Hühner bewiesen, und "volle Einheit" fehlt in den Lesarten; "senkt nie über den Regelsatz hinaus" ist verunglückt.

## Hinweise ohne Zählung
- St 2027 = offen wegen LGBl Nr 118/2026: in den vorliegenden Texten und im INDEX kommt diese Kundmachung nicht vor (§ 2 am 2.1.2027 ist die Fassung 119/2025). Nicht prüfbar; Fundstelle belegen, dass sie diese Verordnung ändert.
- Sb 29.3.2024 = offen ist vertretbar (Vorgängerin tritt gleichzeitig außer Kraft, daher gilt wohl schon der Tag selbst). Samstag/Feiertag und "Samstag nicht in Abs 1" (St) sind vertretbar und genannt.

Anzahl je Klasse: 1: 6, 2: 4, 3: 5, 4: 1.

## Erledigung

| Nr | Befund | Was geschehen ist |
| --- | --- | --- |
| 1 | Stmk `pauschaleGesamt`: Großbetrieb und mobil mit Pauschale | behoben: `pauschaleGesamt` gibt außerhalb des Kleinbetriebs `offen`; Beispiele und Theorem auf Kleinbetrieb |
| 2 | Slbg Frage Schafe: Mindestgebühr greift bei zehn Schafen | behoben: Frage auf zwanzig Schafe (64,80 / 75,60 Euro) umgestellt |
| 3 | Slbg Samstag nach 22:00 Uhr: Werktag im Sinne des § 1 Abs 1 | nicht geändert: der Wortlaut lässt beide Lesarten zu (§ 1 Abs 1 nennt Samstage nur als Ausnahme, § 2 Abs 1 nennt sie nicht); `offen` bleibt, Grund steht in der Lesart 5 |
| 4 | Slbg Mindestentschädigung: 4111 ergibt `offen` | nicht geändert: 60 % von 4111 Cent sind keine ganzen Cent; Ergebnis bleibt `offen`, offener Punkt |
| 5 | Slbg Zuschlag vor oder nach der Mindestgebühr | nicht geändert: Lesart 3 benannt; offener Punkt mit dem Gegenbeispiel (Ferkel am Sonntag 41,11 oder 82,22 Euro) |
| 6 | Stmk Samstag nachts mit Verlangen | nicht geändert: `none` (`offen`); offener Punkt |
| 7 | Stmk `zeitGesamt`: Satz unabhängig vom Betrieb | behoben: `zeitSatz` leitet den Satz aus der Betriebsart ab (98,60 / 91,90 Euro) |
| 8 | Stmk Frage zwei Einheiten: Aufwandersatz fehlt | behoben: Frage fragt nach den Pauschalen; Aufwandersatz nach Anlage 1 im Antworttext als nicht modelliert |
| 9 | Stmk Z 1 lit e: „kein Zeitmaß“ falsch formuliert | behoben: Nicht-modelliert-Text berichtigt (Zeit je Probe nicht gesetzt, deshalb offen) |
| 10 | Slbg `rueckstandZuschlag`, `mindestentschaedigung` ohne Stichtag, Mindestentschädigung auf TP 4 | teilweise: Befund-Text zur Mindestentschädigung bleibt; Anwendung nur auf Arbeitsgang offener Punkt |
| 11 | Stmk Befund „ohne Verlangen“ zu weit | behoben: Befund auf Samstag eingegrenzt; Lemma-Docstring angepasst |
| 12 | Slbg `mindestentschaedigung_untergrenze` Docstring zu weit | behoben: nur `3867 ≤ v` wird behauptet |
| 13 | Slbg Lesart 2 / TP 4 fehlt; Stmk Z 3 lit b fehlt in Nicht modelliert | teilweise: Z 3 lit b nicht aufgenommen (offen); TP 4 in Slbg nicht in Nicht modelliert aufgenommen (offener Punkt) |
| 14 | Stmk Frage Samstag: „statt 45,90“ unterstellt Grundbetrag ohne Verlangen | nicht geändert: die Antwort sagt `offen` und nennt den Grund; die Formulierung „statt 45,90“ bleibt als Vergleich mit Verlangen; offener Punkt |
| 15 | Stmk „ab der siebten Einheit“ Lesart | behoben: Lesart im Docstring des Theorems ausgewiesen |
| 16 | Slbg `@key` hängt an `inductive Tagesart` | nicht geändert: Tags liegen an den Definitionen, die sie betreffen; Kosmetik, offener Punkt |
| H1 | Stmk 2027 `offen` wegen LGBl 118/2026 | nicht geändert: die Änderung steht im Gazette-Eintrag, nicht im Text; `offen` bleibt, bis der Text gelesen ist |
