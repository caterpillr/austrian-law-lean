# Review UGB Paket 20: Seeversicherung §§ 850 bis 884

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

Stand 24. Dezember 2026. Zweig `ugb-20`, `git diff main...ugb-20`. Nichts gebaut, keine Mutanten, nichts geändert.

**Urteil: nicht reif.** Fünf Stellen geben falsches Recht (B1 bis B5); jede ist lokal zu beheben.

## Befunde

### Klasse 1: falsches Recht

**B1. § 858 mit § 800 (`10001702/p858/t1`), `UGB/SeeversicherungTotalverlust.lean:131`.** Bei Unterversicherung wird der ersparte Betrag voll von der Summe abgezogen, während § 881 in diesem Paket erst § 800 und dann das Verhältnis anwendet. Fall: Wert 100 000, Summe 80 000, erspart 10 000: `zahlung858Cent` 70 000, `ersatz881` mit Schaden = Wert 72 000. Richtig: § 800 sagt „für denjenigen Teil … keinen Ersatz“; dieser Teil wäre nur zu 80 % ersetzt worden, also 72 000 (oder Spanne mit ‚offen‘ und ausgewiesener Wortlautfrage). `zahlung859` erbt den Abzug. Kein Test hat Unterversicherung mit Ersparnis.

**B2. § 859 Abs 3 (`p859/abs3/satz1`, `satz2`), `SeeversicherungTotalverlust.lean:135, 154`.** `anteil859Cent` kappt das Gerettete beim Versicherungswert. Fall: Wert = Summe = 100, nachträglich gerettet 150: Ergebnis 100. Richtig: „auf das nachträglich Gerettete nur der Versicherer Anspruch“, also 150; bei Summe 80 „ein verhältnismäßiger Teil des Geretteten“ = 120, nicht 80. In Abs 1 schadet die Kappung nicht (das Ergebnis ist dort ohnehin null).

**B3. § 884 Z 4 (`p884/z4`), `SeeversicherungNachweis.lean:42, 105, 112`; Paketbericht ‚Fassungen‘.** Modulkopf und Bericht behaupten, beim Dokument gebe es keine RIS-Anmerkung zum ‚deutschen Konsul‘. Das ist falsch: `NOR12022421` trägt die Anmerkung „Anstelle des deutschen nun der österreichische Konsul (letzter Halbsatz).“ Richtig: Konstruktor `oesterreichischerKonsul` statt `deutscherKonsul` mit ‚ja‘ (der deutsche Konsul genügt nicht mehr), Anmerkung im Kopf zitieren, die Wortlautfrage streichen.

**B4. § 870 Abs 1 (`p870/abs1`), `SeeversicherungAbandonWirkung.lean:188, 266`.** `rettungspflicht870 .nein …` ergibt ‚nein‘: keine Sorgepflicht ohne Abandonerklärung. Der Text sagt „auch nach der Abandonerklärung … nach § 819“; davor besteht die Pflicht nach § 819 schon. Richtig: ‚offen‘ (Abs 1 regelt nur die Zeit nach der Erklärung), Satz anpassen.

**B5. § 866 Abs 1, 2 (`p866/abs1`, `abs2`), `SeeversicherungAbandonWirkung.lean:95`.** Der nötige Umfang wird beim Versicherungswert gekappt. Fall: ausgesetzt 150, Wert = Summe = 100 (Taxe unter dem wirklichen Wert), abandonniert 100: ‚ja‘; bei Summe 80 genügen 80. Richtig: „auf den ganzen versicherten Gegenstand …, soweit dieser … ausgesetzt war“, also 150, bei Unterversicherung das Verhältnis davon (120). Gegenstandsanteil = ausgesetzt × min(Summe, Wert) / Wert, ohne Kappung des Ausgesetzten.

### Klasse 2: fehlende Voraussetzung oder unehrlicher Ergebnistyp

**B6. § 875 Abs 3 (`p875/abs3`), `SeeversicherungTeilschadenGut.lean:136`.** Vor 1940 liefert `ersatz875` Kosten 0 statt keiner Antwort (der Satz `beschaedigung_875` schreibt das fest). Richtig: `Option Nat` und `none`.

**B7. § 868 Abs 1 mit § 867 Satz 1 (`p868/abs1`), `SeeversicherungAbandonWirkung.lean:120`.** Bei ungültiger oder wirkungsloser Erklärung (‚nein‘) ist der Übergang ‚offen‘. § 867: „ohne rechtliche Wirkung“. Richtig: ‚nein‘ (Übergang durch diese Erklärung).

**B8. § 873 Abs 1 (`p873/abs1`), `SeeversicherungTeilschadenSchiff.lean:104`.** `schaden873` verlangt nur ‚verkauft‘; weder die Feststellung nach § 530 noch der öffentliche Verkauf geht ein, obwohl „im Falle des Verkaufs“ den Verkauf nach diesem Recht meint. Richtig: `verkaufsrecht873` und ‚öffentlich‘ als Voraussetzungen.

**B9. §§ 873 Abs 2, 877 Abs 2, `SeeversicherungTeilschadenSchiff.lean:111`.** `gefahrLaeuft873 none` ergibt ‚ja‘ ohne jede Voraussetzung: die Gefahr liefe in jedem Fall ohne Verkauf weiter, gegen die Enden nach §§ 823 ff. Die Verlängerung gilt nur im Verkaufsfall der §§ 873, 877. Richtig: Parameter ‚Fall des § 873/§ 877‘, sonst ‚offen‘.

**B10. § 862 Abs 1 (`p862/abs1`), `SeeversicherungAbandonFristen.lean:182`.** Die zweite Voraussetzung „auch innerhalb dieser Frist den Beteiligten keine Nachrichten über das Schiff zugegangen sind“ ist kein Parameter; der Doc-Text schiebt sie in den Fristbeginn nach § 863 („Nachrichten von ihm“). Eine Nachricht über das Schiff, die den Beginn nicht verschiebt, lässt sich nicht ausdrücken; das Ergebnis ist dann ‚ja‘. Richtig: Parameter ‚keine Nachricht innerhalb der Frist‘.

**B11. § 868 Abs 4 (`p868/abs4`), `SeeversicherungAbandonWirkung.lean:141`.** `frachtversicherer = none` heißt sowohl ‚Anteil unbekannt‘ als auch ‚Fracht nicht selbständig versichert‘. Richtig: unterscheidbarer Ergebnistyp. Auch Versicherungssumme und Wert der Frachtversicherung bleiben ungenannt.

**B12. § 860 (`p860/t1`), `SeeversicherungTotalverlust.lean:194`.** `gewinnZahlung860Cent` zahlt die eingegebene Summe auch über dem Versicherungswert des Gewinns; `zahlung858Cent` kappt dort (§ 786). Richtig: die wirksame Summe verlangen oder den Wert als Parameter führen.

### Klasse 3: schwacher Satz oder Test

**B13. § 850 Abs 2 Z 2, `SeeversicherungKlauseln.lean:285`.** `angekommene_850_ohne_widerspruch` behauptet, die Sätze widersprächen sich nie, gilt aber nur unter der Annahme `v = .nein`; mit `v = .ja` sagt `gueter850` ‚nichtBefreit‘, `beschaedigungAngekommener850` ‚befreit‘. Richtig: Name und Befund auf den Fall ohne Verkauf einschränken oder den Verkauf in `gueter850` an die Nichtankunft binden.

**B14. Fehlende Grenztests.** § 858 Unterversicherung mit Ersparnis; § 859 Abs 3 Gerettetes über dem Wert; § 866 ausgesetzt über dem Wert. Genau dort liegen B1, B2, B5.

### Klasse 4: Prosa

**B15.** `SeeversicherungKlauseln.lean:53`: ‚als irreparabel verkauft‘ lässt die Reparaturunwürdigkeit weg. Richtig: ‚nicht reparierbar oder nicht reparaturwürdig‘.

**B16.** `SeeversicherungKlauseln.lean:54`: ‚durch Feuer … bleibt gedeckt‘ gilt nur für Feuer ohne Selbstentzündung.

**B17.** `SeeversicherungTeilschadenSchiff.lean:46`: Der Befund zu § 874 lässt „ohne sein Verschulden unbekannt geblieben“ weg.

**B18.** `SeeversicherungAbandonFristen.lean:85`: ‚§ 862 nennt für die Häfen dieselbe Teilung‘ samt Mittelmeer im Konstruktor widerspricht der eigenen Wortlautfrage, ob Mittelmeerhäfen für § 862 europäisch sind.

**B19.** `SeeversicherungTeilschadenGut.lean:62` und Kopf: Die Franchise des § 845 wird in `ersatz881` nicht angewendet; der Laie liest, auch ein Schaden von 1 % werde bezahlt. Richtig: ein Satz zur Drei-Prozent-Grenze.

**B20.** `SeeversicherungTeilschadenGut.lean:189`: `teilWertCent` muss der Versicherungswert des nicht angelangten Teils sein (§ 860), nicht sein Wert nach § 879 Abs 2; Name und Doc-Text sagen das nicht.

## Werkzeuge

* `tools/stellen.py --streng`: 73/73 Absätze, 104/104 Sätze; 0 Fehler, 0 Warnungen.
* `tools/hinweise.py` (auch `--nur-fehler`): 0 Fehler, 0 Hinweise.
* `verify/zitate_gate.py`: keine Meldung zu den sieben Modulen.
* `verify/kernlogik.py`: 0 harte Verstöße; die 2 Warnungen betreffen nicht dieses Paket.
* `doppelte-saetze.py`, `spannung-namen.py`: ohne Ausgabe.
* Mutation: nicht gelaufen (Auftrag). Laut Paketbericht 404 gültig, 358 getötet, 46 überlebt; nicht nachgeprüft.
* Jeder Modulkopf hat einen verständlichen **Befund**. Es gibt keine Spannungen mit ‚Art‘, nur ‚Wortlautfragen‘.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `gefahrEndet850` | 850 Abs 1 | stimmt |
| `schiff850` | 850 Abs 2 S 1, Z 1 | stimmt |
| `gueter850` | 850 Abs 2 Z 2 S 1 | stimmt; widersprüchliche Eingabe möglich (B13) |
| `beschaedigungAngekommener850` | 850 Abs 2 Z 2 S 2 | stimmt |
| `posten834Frei` | 850 Abs 3, 851 Abs 3 S 2 | stimmt |
| `strandungGleich` | 851 Abs 1 S 2 | stimmt |
| `strandung853` | 853 | stimmt |
| `feuerOderBeschiessen` | 851 Abs 4 | stimmt |
| `folgeDesUnfalls` | 851 Abs 2 S 2 | stimmt |
| `ueberDreiProzent` | 851 Abs 2, 845 | stimmt (genau drei nicht) |
| `klauselBeschaedigung` | 851, 852 | stimmt; Einheit der ‚Beschädigung‘ siehe Frage 2 |
| `totalverlust854` | 854 | stimmt |
| `totalverlustFracht855` | 855 | stimmt |
| `totalverlustGewinn856` | 856 | stimmt |
| `totalverlustBodmerei857` | 857 | stimmt |
| `abzug800Cent` | 800 | stimmt als Aufruf |
| `zahlung858Cent` | 858 | Abweichung B1 |
| `anteil859Cent` | 859 | Abweichung B2 |
| `zahlung859` | 859 Abs 1 | stimmt bis auf den Abzug aus B1 |
| `anspruchNachZahlung859` | 859 Abs 3 | Abweichung B2 |
| `uebergang859` | 859 Abs 2 | stimmt |
| `ueberschuss860Cent` | 860 | stimmt |
| `gewinnZahlung860Cent` | 860 | Abweichung B12 |
| `anhaltungsMonate`, `anhaltungsEnde` | 861 Abs 1 Z 2, Abs 2 | stimmt |
| `abandonRecht861` | 861 Abs 1 | stimmt; Z 1 reicht die Eingabe durch |
| `fristMonateBestimmt` | 862 Abs 2 | stimmt, alle Zeilen |
| `verschollenheitsMonate` | 862 Abs 3 | stimmt |
| `fristBeginn`, `verschollenheitsEnde` | 863 | stimmt |
| `verschollen862` | 862 Abs 1 | Abweichung B10 |
| `abandonMonate` | 864 Abs 2 | stimmt |
| `bisEnde`, `abandonfristGewahrt` | 864 Abs 1 bis 3 | stimmt (Lesart: freier letzter Tag rückt) |
| `nachFristversaeumnis865` | 865 | stimmt |
| `rueckerstattung865` | 865 Abs 2 | stimmt |
| `gueltig866` | 866 Abs 1, 2 | Abweichung B5 |
| `wirkung867`, `bindend` | 866 Abs 3, 867 | stimmt |
| `uebergang868` | 868 Abs 1 | Abweichung B7 |
| `gewaehr868` | 868 Abs 2 | stimmt |
| `fracht868` | 868 Abs 3, 4 | Rechnung stimmt; B11 |
| `zahlungVerlangbar869` | 869 Abs 1 | stimmt; ‚ja‘ heißt nur, dass diese Voraussetzungen erfüllt sind (Gültigkeit geht nicht ein) |
| `verweigerung869` | 869 Abs 2 | stimmt |
| `fristbeginn869` | 869 Abs 2 S 2 | stimmt; ‚imstande‘ geht anders als bei `verweigerung869` nicht ein |
| `rettungspflicht870` | 870 Abs 1 | Abweichung B4 |
| `wiedergefunden870` | 870 Abs 2 | stimmt |
| `kosten870` | 870 Abs 3 | stimmt; gibt im Wesentlichen die Eingaben zurück |
| `revers871` | 871 | stimmt |
| `postenSchaden872`, `schaden872` | 872, 709, 710 | stimmt |
| `verkaufsrecht873` | 873 Abs 1 | stimmt |
| `schaden873` | 873 Abs 1 | Abweichung B8 |
| `gefahrLaeuft873` | 873 Abs 2 | Abweichung B9 |
| `ausfallKaufpreis873Cent` | 873 Abs 2 | stimmt |
| `unwuerdig873` | 873 Abs 3 | stimmt |
| `ausgeschlossenDurchBeginn874` | 874 Abs 1 | stimmt |
| `sondervergutung874` | 874 Abs 2 | stimmt |
| `schaden875`, `wertUnbeschaedigt875` | 875 Abs 1, 2 S 2 | stimmt |
| `ermittlung875` | 875 Abs 2 S 1 | stimmt (abweichende Werte: Lesart) |
| `ersatz875` | 875 Abs 3 | Abweichung B6 |
| `schaden876` | 876 | stimmt |
| `schaden877Cent` | 877 Abs 1 | stimmt (Reinerlös nie negativ: Lesart) |
| `schaden878` | 878 | stimmt |
| `gewinnSchadenBeschaedigt879`, `gewinnSchadenFehlend879` | 879 Abs 1, 2 | stimmt |
| `nachAbzug860_879` | 879 Abs 3 | stimmt; B20 |
| `schaden880Cent` | 880 | stimmt |
| `ersatz881` | 881 | stimmt; B19 |
| `forderbar882` | 882 | stimmt; ‚ja‘ nur notwendige Voraussetzungen |
| `zusatznachweis883` | 883 | stimmt |
| `bestellungGenuegt` | 884 Z 4 | Abweichung B3 |
| `beispiel884`, `genuegend884` | 884 | stimmt |
| `schiffsgutachtenBedingung884` | 884 Z 4 | stimmt |

## Satz für Satz

§§ 850 (B13, B15), 851 (B16), 852 bis 857 in Ordnung; 858 (B1); 859 (B2); 860 (B12); 861 in Ordnung; 862 (B10, B18); 863 bis 865 in Ordnung; 866 (B5); 867 in Ordnung; 868 (B7, B11); 869 in Ordnung; 870 (B4); 871, 872 in Ordnung; 873 (B8, B9); 874 (B17); 875 (B6); 876 bis 878 in Ordnung; 879 (B20); 880 in Ordnung; 881 (B19); 882, 883 in Ordnung; 884 (B3).

## Zusatzfragen

1. **§ 850.** ‚ja oder offen‘ ist bei Abs 1 richtig: Der Satz nennt nur das frühere Ende. Ende der Gefahr, Trennung Schiff/Güter, Verkauf vor dem Hafen und Abs 3 sind richtig abgebildet.
2. **§§ 851 bis 853.** Beschädigung gegen anderen Schaden, gleichgestellte Unfälle, nur Folgen, genau drei Prozent, Vermutung, Kosten je Nummer, Abs 4 und § 852 stimmen. ‚Jede Beschädigung für sich‘ ist vertretbar, aber nicht zwingend: „jede … Beschädigung, die infolge eines solchen Seeunfalls entstanden ist“ trägt eine Messung je Unfall; § 845 rechnet besondere Havereien je Reise. Eine Messung je einzelnem Schadensstück gibt der Wortlaut nicht her; der Aufrufer muss den Schaden des Unfalls zusammen eingeben, was der Doc-Text sagen sollte. § 847 (vereinbarte Prozente) ändert nur §§ 845, 846; ob er auf § 851 durchschlägt, ist nirgends erwähnt. § 853 ist eine Definition (‚ist vorhanden, wenn‘): ‚fehlt ein Merkmal, keine Strandung‘ ist getragen; Grundtatbestand und Folgen, Gegenausnahme in Z 1 und Schlussteile stimmen.
3. **§§ 854 bis 860.** Eigene Fälle (Wert 100): voll 100; erspart 10, voll versichert 90; Summe 80, erspart 10: Modul 70, richtig 72 (B1); Summe 80, gerettet 50 vor Zahlung 40; nach Zahlung Anspruch 40; Summe 120: 100; Taxe 150 = Summe, nach Zahlung 200 gerettet: Modul 150, richtig 200 (B2). Unter null geht nichts (Nat). `zahlung_858_deckel`, `zahlung_859_deckel`, `gewinn_860_deckel` beweisen die Obergrenzen allgemein; für den Gewinn nur gegen die Summe, nicht gegen den Wert (B12). Übergang der Rechte und § 860 Überschuss stimmen.
4. **§§ 861 bis 865.** 6/9/12 und alle Zeilen des § 862 samt genau zwei (sechs) und genau drei Monaten (neun) stimmen; Beginn (Anzeige, Abreise, letzte Nachricht) und längere Frist im Zweifel stimmen. Eigene Rechnungen mit Monatsende: Anzeige 31. 8. 2026 + 6 = 28. 2. 2027, Anzeige 31. 5. 2026 + 9 = 28. 2. 2027; Abreise 31. 10. 2025, Dampfer, europäisch + 4 = 28. 2. 2026, Segler + 6 = 30. 4. 2026; Vorfrist bis 31. 8. 2026 + 6 = Sonntag 28. 2. 2027, rückt auf 1. 3.; + 9 = 31. 5. 2027. Am Code nachvollzogen (`plusMonate` klemmt), nicht ausgeführt. Zugang und Rückversicherung stimmen; Zugang am Tag des Abandons an den Rückversicherten ergibt ‚nein‘ (streng nach Abs 3, als Lesart erwähnenswert). § 865 stimmt. Vor 1980 rechnet `bisEnde` still mit dem Kalender ab 1980.
5. **§§ 866 bis 871.** Vorbehalt, Bedingung, Zeitpunkt der Mitteilung, Nettofracht, Fälligkeit, Gewähr stimmen; Teil der Gefahr ausgesetzt und Unterversicherung siehe B5; ungültiger Abandon ergibt ‚offen‘ statt ‚nein‘ (B7).
6. **§§ 872 bis 874.** §§ 709, 710 richtig aufgerufen (Taxe als Obergrenze, neu für alt, alte Stücke); § 479 richtig. Schaden = Wert minus Reinerlös und Haftung für den Eingang stimmen (B8, B9). § 874 Abs 2 stimmt.
7. **§§ 875 bis 881.** Bruttowerte und Prozentsatz vom Versicherungswert stimmen. Eigene Fälle: (a) Wert 100, Summe 80, brutto 50 → 30, Versicherungswert 100, erspart 5: (40 − 5) × 0,8 = 28; (b) Güter 60, verloren 20, Versicherungswert 90, Summe 45: 15; (c) Erlös 30, Fracht 4, Zölle 1, Kosten 1, Versicherungswert 80: 56; (d) Fracht 10 000, Taxe 12 000 mit Abrede, verloren 2 500: 3 000; (e) Wert 3, Summe 2, Schaden 2: Spanne 1 bis 2. Rundung beidseitig; § 881 zuerst § 800, dann Verhältnis (vertretbar, aber siehe B1).
8. **§§ 882 bis 884.** Stimmen bis auf B3. ‚Im allgemeinen‘: außerhalb der Beispiele ‚ja oder offen‘, richtig. Die doppelte Bedingung der Z 4 gehört zu Besichtigungs- und Abschätzungsurkunden und Kostenanschlägen, nicht zu Versteigerungsurkunden und Quittungen; richtig umgesetzt.
9. **Geltung.** Am RIS für §§ 844 bis 884 abgefragt: §§ 860, 875 seit 1. 1. 1940, übrige seit 1. 3. 1939, keine Außerkrafttretensdaten; einzige Anmerkung bei § 884 (B3). ‚Davor keine Antwort‘ ist bei den an §§ 860, 875 hängenden Funktionen vertretbar (B6 bricht es). Abandon, Strandung, imaginärer Gewinn und Kondemnation sind erklärt.
10. **Rechenprobe.** Klauseln: 300 001 von 10 000 000 ist über 3 %. Totalverlust: 80 − 40 = 40. Fristen: siehe 4. Wirkung: 1 000 × 1/3 = 333 bis 334. Schiff: Taxe 900, neu für alt: 600. Güter: 10 000 → 6 000 bei 8 000: 3 200. Nachweis: fehlt der Unfallbeleg, ‚nein‘.
11. **Nicht modelliert.** § 877 Abs 3 (Vorbehalt zugunsten §§ 834 bis 838): trägt. Die übrigen Aufzählungen der Köpfe (Prüffrist, Vorschuss, sonstige Grundsätze, Zurechnung, Kosten § 840 Abs 2): keine Frist oder Folge aus dem Text ableitbar. Bei der Franchise fehlt der Hinweis (B19).
12. **Ergebnisarten.** ‚nein‘ statt ‚offen‘: B4. ‚offen‘ statt ‚nein‘: B7. Null oder `none` doppeldeutig: B6, B11. `Bool`, wo Unkenntnis möglich ist: `auftragErteilt`, `anzeigeUnterblieben`, `vorschussVerlangt` (gering). `bindend` hat absichtlich wirkungslose Parameter; `kosten870` und `abandonRecht861` (Verschollenheit) reichen Eingaben durch.
13. **@key.** An jeder Stelle steht eine Definition; bloß durchgereicht wird bei `p861/abs1/z1`, `p867/t1/satz2` (Parameter ignoriert) und großteils `p870/abs3`. Unvollständig gerechnet: `p862/abs1` (B10), `p873/abs1` (B8).
14. **Paket 19 (`ugb-19`, gelesen).** `ueberDreiProzent` und `ueberschreitetFranchise` ohne Abrede rechnen gleich; nach der Zusammenführung aufrufen. `Posten834` gibt es dann zweimal (verschiedene Namensräume, verschiedene Konstruktoren): zusammenlegen. Die Posten widersprechen sich nicht (‚nicht befreit‘ lässt die Voraussetzungen des § 834 offen). § 844 und § 867 Satz 2 betreffen Verschiedenes. § 831 Abs 3 nimmt das Fristende als Eingabe (dort `Zeit`, hier `Datum`: beim Verbinden umrechnen). `entschaedigung`, `wirksameSumme`, `Police` aus Paket 18 sind richtig aufgerufen, auch bei Taxe und Fracht; der Wert ist bei §§ 858, 859, 881 Eingabe (bei Taxe die Taxe).
15. **Andere Module.** Zu Seehandel (§§ 479, 630, 631, 658, 709, 710) und VersVG kein Widerspruch gefunden; die übrigen Seehandelsmodule nicht einzeln gegengelesen. Fristende: Abandonfrist rückt, Anhaltung und Verschollenheit nicht; stimmig ausgewiesen.
16. **Werkzeuge.** Siehe oben; Grenztests B14.

## Rechtsprechung

| Nummer | Einordnung im Paket | Ergebnis |
|---|---|---|
| OGH RS0004149 (2Ob142/75) | Haftpflichtversicherung, nicht Abandon des UGB | passt |
| OGH RS0033711 (2Ob176/75) | ebenso | passt |
| OGH RS0080747 (2Ob176/75) | ebenso | passt |
| OGH RS0033833 (2Ob618/57) | ebenso | passt (Rechtssatz zum Gerichtserlag, Abandon im Beisatz T2) |
| OGH 7Ob12/99m | AÖTB 1988, Tankkähne, ‚frei von Beschädigung‘ als Vertragsbedingung | passt |
| OGH 7Ob44/83 | Jachtkasko, ‚Strandung‘ in Bedingungen | passt |
| OGH 7Ob161/17b | Jachtkasko | passt |
| OGH 7Ob24/25t (nicht genannt) | Jachtbedingungen | berührt §§ 850 ff nicht |
| OGH 6Ob590/88 (nicht gelesen laut Paket) | Donau- und Seetransport, AÖS | berührt §§ 850 ff nicht |
| OGH 1Ob517/52 (nicht gelesen laut Paket) | Überseetransport; §§ 778 ff HGB statt VersVG, ‚imaginärer Gewinn‘ im Sachverhalt | kein Ergebnis ändert sich; für den Kopf brauchbar |

Die Entscheidungen wurden an den Stellen zu den Suchworten gelesen, nicht durchgehend. VwGH und VfGH (‚Totalverlust‘, ‚Transportversicherung‘, ‚Verschollenheit‘): Trefferlisten und angeführte Normen durchgesehen, keine Volltexte; nach den Normen (Steuer, Reisegebühren, Asyl, Todeserklärung, Arzneimittel u. a.) kein Bezug zu §§ 850 ff. Die Trefferzahlen der Köpfe für Justiz und VfGH, soweit nachgeholt, stimmen. Nicht nachgeprüft: 7Ob116/17k, 7Ob212/10t, 6Ob295/98w im Geltungssatz (aus dem Bestand übernommen; dort steht unklar ‚§§ 474 bis 480‘).

## Eigene Mutanten

Keine (Auftrag).

## Gegenprobe Offenes Recht

Nicht gemacht.

## RIS-Schreibfehler

§ 884 Z 1 schreibt „Konnossomente“, Z 2 „Konnossemente“.

## Nicht geprüft

Kein Build, kein Gate, keine Mutation; die Sätze wurden gelesen, nicht ausgeführt. Links der Webseite. Allgemeine Seeversicherungsbedingungen, Literatur.

## Zahl und Zeilen

Klasse 1: 5 · Klasse 2: 7 · Klasse 3: 2 · Klasse 4: 6

* B1 (1) § 858: Ersparnis bei Unterversicherung voll statt anteilig abgezogen.
* B2 (1) § 859 Abs 3: Gerettetes beim Versicherungswert gekappt.
* B3 (1) § 884: RIS-Anmerkung ‚österreichischer Konsul‘ übersehen und bestritten.
* B4 (1) § 870 Abs 1: ‚keine Rettungspflicht‘ ohne Abandon.
* B5 (1) § 866: ausgesetzter Gegenstand beim Wert gekappt.
* B6 (2) § 875 Abs 3: vor 1940 Kosten 0.
* B7 (2) § 868 Abs 1: ungültiger Abandon ‚offen‘ statt ‚nein‘.
* B8 (2) § 873 Abs 1: Schaden ohne Feststellung und öffentlichen Verkauf.
* B9 (2) § 873 Abs 2: Gefahr läuft ohne Verkaufsfall.
* B10 (2) § 862 Abs 1: ‚keine Nachrichten‘ fehlt als Voraussetzung.
* B11 (2) § 868 Abs 4: `none` doppeldeutig.
* B12 (2) § 860: Gewinnsumme nicht beim Wert begrenzt.
* B13 (3) § 850: Satz behauptet mehr, als er beweist.
* B14 (3) Grenztests zu §§ 858, 859, 866 fehlen.
* B15 (4) Befund § 850: Reparaturunwürdigkeit fehlt.
* B16 (4) Befund § 851: Selbstentzündung fehlt.
* B17 (4) Befund § 874: Verschulden fehlt.
* B18 (4) Doc `Gewaesser` widerspricht der Wortlautfrage.
* B19 (4) § 881: Franchise nicht erwähnt.
* B20 (4) § 879 Abs 3: Parameter `teilWertCent` missverständlich.

**Urteil: nicht reif.**

## Erledigung

Stand 24. Dezember 2026. Alle zwanzig Befunde wurden am Normtext nachgeprüft; alle tragen. B3 ist am RIS bestätigt (Metadaten zu `NOR12022421`: ‚Anstelle des deutschen nun der österreichische Konsul (letzter Halbsatz).‘).

| Befund | Erledigung |
|---|---|
| B1 | `zahlung858Cent` gibt eine Spanne: bei voller Versicherung eine Zahl, bei Unterversicherung mit Ersparnis von ‚Summe weniger Ersparnis‘ bis ‚anteilig‘ (70 000 bis 72 000), Wortlautfrage im Kopf. `zahlung859` rechnet die Summe selbst danach. Satz `total_in_spanne_858_881`: Mit Schaden gleich Wert liegt `ersatz881` in der Spanne. |
| B2 | `anteil859Cent` rechnet mit `anteil843` (Summe zu Wert, ohne Kappung des Geretteten); Grenztests 150, 120 und 200. |
| B3 | Konstruktor `oesterreichischerKonsul`, Anmerkung im Kopf, Wortlautfrage gestrichen. |
| B4 | `rettungspflicht870` ruft vor der Erklärung `pflichten819` auf; neuer Parameter `unfall`. Unbekannte Erklärung: nur was in beiden Fällen gleich ist. |
| B5 | `gueltig866` rechnet den nötigen Umfang ohne Kappung des Ausgesetzten; Grenztests 150, 100 und 120 (Satz `gueltigkeit_866_ueber_wert`). |
| B6 | `Ersatz875.kostenCent` ist `Option Nat`, vor 1940 `none`. |
| B7 | `uebergang868` gibt ‚nein‘ weiter. |
| B8 | `schaden873` verlangt Verkaufsrecht und öffentlichen Verkauf. |
| B9 | `gefahrLaeuft873` verlangt den Verkaufsfall der §§ 873, 877, sonst ‚offen‘. |
| B10 | `verschollen862` hat den Parameter `nachrichtInDerFrist`. |
| B11 | Eigener Typ `Frachtlast868`; die Zahlung des Frachtversicherers steht unter ‚Nicht modelliert‘. |
| B12 | `gewinnZahlung860Cent` führt den Versicherungswert des Gewinns und kappt die Summe dort. |
| B13 | Satz heißt `angekommene_850_ohne_verkauf`, der Befund nennt die Annahme. |
| B14 | Grenztests zu §§ 858, 859 und 866 ergänzt. |
| B15, B16, B17 | Befundzeilen um Reparaturunwürdigkeit, Selbstentzündung und Verschulden ergänzt. |
| B18 | `Gewaesser` schreibt die Meeresklausel nur §§ 861, 864 zu. |
| B19 | Ein Satz zur Drei-Prozent-Grenze des § 845 in Kopf, Befund und Doc-Text. |
| B20 | Parameter heißt `teilVersicherungswertCent`, Doc-Text sagt, was gemeint ist. |

Außerdem: Zu Zusatzfrage 2 steht im Kopf und im Doc-Text, dass der Schaden des ganzen Unfalls zusammen einzugeben ist (Lesart), und dass § 847 nach seinem Wortlaut nur §§ 845, 846 ändert. Statt `ueberDreiProzent` wird `ueberschreitetFranchise` aufgerufen. Der doppelte Typ `Posten834` ist zusammengelegt (dieselben vier Nummern des § 834; die Zweckfrage zu Nr. 3 ist jetzt ein eigener Parameter von `posten834Frei`). `bisEnde` rechnet vor 1980 nicht mehr mit dem Kalender ab 1980. Der Zugang am Tag des Abandons bei der Rückversicherung ist als Lesart genannt.

**Geänderte Signaturen:** `zahlung858Cent` (Ergebnis `Spanne`), `zahlung859` (Deckung, Kosten und Ersparnis statt Abzug), `gewinnZahlung860Cent` (`gewinnWertCent`), `Ersatz875.kostenCent`, `nachAbzug860_879` (Parametername), `rettungspflicht870` (`unfall`), `Frachtaufteilung868.frachtversicherer`, `schaden873`, `gefahrLaeuft873`, `verschollen862`, `posten834Frei`; `Posten834` aus den Klauseln und `ueberDreiProzent` entfallen; `deutscherKonsul` heißt `oesterreichischerKonsul`.

**Mutation** der geänderten Definitionen (nacheinander): 104 Mutanten, 89 gültig, 79 getötet, 10 überlebt, 15 ungültig.

| Modul | Mutanten | gültig | getötet | überlebt |
|---|---|---|---|---|
| Totalverlust | 24 | 20 | 18 | 2 |
| AbandonWirkung | 18 | 18 | 15 | 3 |
| AbandonFristen | 18 | 17 | 13 | 4 |
| TeilschadenSchiff | 19 | 17 | 16 | 1 |
| TeilschadenGut | 14 | 8 | 8 | 0 |
| Klauseln | 9 | 7 | 7 | 0 |
| Nachweis | 2 | 2 | 2 | 0 |

Die Überlebenden sind gleichwertig oder an den geprüften Tagen gleichwertig: vertauschte Argumente von Minimum und ‚und‘; Argumente von `pflichten819`, die die Rettungspflicht nicht berühren; die Jahresgrenze 2000 zwischen den beiden Kalendern in `bisEnde`.

**Offen:** keine Befunde. Kein Gate und kein Vollbau; die Webseite wurde nicht gebaut.
