# Review UGB Paket 19: Seeversicherung, §§ 815 bis 849 (24. Dezember 2026)

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

Urteil: **nach kleinem Fix**. Nichts gebaut, keine Mutation, kein Gate, keine eigenen Mutanten. Module liegen in `AustrianLawLean/UGB/`.

## Befunde

**Klasse 1 (falsches Recht)**

1. **§§ 827, 829** (`10001702/p829/t1`), `SeeversicherungDauer.lean:66`: Der Befund sagt ‚Zwischenlager und Umwege ändern daran nichts‘. Nach § 829 gelten §§ 827, 828 „nur unbeschadet der Vorschriften der §§ 814, 816“, und eine Abweichung vom Weg kann nach § 814 befreien (so auch `vorbehalt_829`). Richtig: ‚Zwischenlager ändern daran nichts; wer die Reise ändert, vom Weg abweicht oder die Güter auf ein anderes Schiff bringt, kann den Schutz verlieren (§§ 814, 816)‘.
2. **§ 816 Satz 1** (`p816/t1/satz1`, `p829/t1`), `SeeversicherungDauer.lean:286`: `traegtGefahr` wendet § 816 auf jeden `Gegenstand` an; mit `andersBefoerdert := .ja`, `ausnahme816 := .nein` endet auch die Gefahr der Schiffsversicherung. § 816 gilt nur „Bei der Versicherung von Gütern“. Richtig: den § 816-Teil auf die Güterversicherung beschränken und einen Test mit `.schiff` ergänzen.
3. **§ 835 Abs 1 mit § 837 Abs 1** (`p835/abs1/satz1`), `SeeversicherungHavereiLast.lean:123`: `anspruch835Cent` liefert bei Abweichung der Dispache vom Recht am Ort der Aufmachung `.keineBindung`. Ist sie von einer berufenen Person aufgemacht und benachteiligt die Abweichung den Versicherten, kann der Versicherer sie nach § 837 Abs 1 gerade nicht anfechten; `anfechtung837` sagt dort `kann = .nein`. Richtig: § 837 Abs 1 als Eingabe berücksichtigen oder bei `.nein` nur `.offen` mit Verweis liefern.

**Klasse 2 (fehlende Stelle, unehrlicher Ergebnistyp)**

4. **§ 835 Abs 1 Satz 2 gegen § 843** (`p835/abs1/satz2`, `p843/t1`), `SeeversicherungHavereiLast.lean:130`: `ueberSumme835` und `anspruch835Cent` kennen nur den Konflikt mit der Versicherungssumme (§ 840 Abs 1). Bei Wert 10 000, Summe 5 000, Dispachebetrag 3 000 geben sie fest 3 000, `abrechnung` gibt für denselben Betrag als Beitrag 1 500. § 835 sagt „ohne daß namentlich der Versicherungswert maßgebend ist“, § 843 kürzt „die im § 834 erwähnten Beiträge“ nach dem Verhältnis. Der Vorrang ist offen und gehört als Lesart und Spanne ausgewiesen, auch im Kopf von `SeeversicherungAbrechnung`.
5. **§ 821 Z 3** (`p821/z3`), `SeeversicherungGefahren.lean:185`: Die Versicherung des imaginären Gewinns gilt als nicht erfasst, Verderb ist dort also gedeckt. Z 3 sagt nicht „bei der Versicherung von Gütern“ (so Z 5), sondern „bei einer auf Güter oder Fracht sich beziehenden Versicherung“; die Versicherung des Gewinns an Gütern bezieht sich auf Güter. Richtig: `.imaginaererGewinn` ausschließen oder `.offen`, mit Lesart und Test.
6. **§ 831 Abs 2** (`p831/abs2`), `SeeversicherungZeit.lean:160`: `praemieBis831` gibt auch für `Verlaengerung.offen` und `.abweichendVereinbart` `none`, laut Doc ‚keine Verlängerung‘. Offen ist nicht ‚keine‘. Richtig: eigener Ergebniswert oder Doc berichtigen (‚keine oder nicht feststehende Verlängerung‘).

**Klasse 3 (schwacher Satz oder Test)**

7. **§ 827** (`p827/abs1/satz1`, `satz2`, `abs2`), `SeeversicherungDauer.lean:286`, `:373`: Der Ort ist ein toter Parameter, `ort_827` ist `rfl` und sagt nur das; die drei Schlüssel rechnen nichts Eigenes. Beim Aufenthalt im Zielhafen der Hinreise hängt das Ergebnis allein davon ab, dass der Aufrufer als `zielhafen` den Endhafen der Rückreise einträgt, was nirgends steht. Richtig: diese Eingabekonvention dokumentieren und mit einem Beispiel Hin- und Rückreise prüfen.
8. **§ 833 Abs 1** (`p833/abs1`), `SeeversicherungZeit.lean:215`: `reihenfolgeEingehalten833 [1,2,3] [3,1,4]` ist `.offen`, obwohl die Umkehr 3 vor 1 schon feststeht. Richtig: zuerst die Reihenfolge der genannten Häfen prüfen, dann erst `.offen`.

**Klasse 4 (Prosa)**

9. **§ 820 Abs 1**, Köpfe aller Module (z. B. `SeeversicherungGefahren.lean:44`): Die Entscheidung OGH 1Ob517/52 (2. Juli 1952) fehlt, obwohl sie unter den Treffern steht. Sie zitiert § 820 Abs 1 HGB: »Die anwaltlich vertretene Revisionswerberin übersieht, daß in der Seeversicherung alle Risken eingeschlossen sind, soweit sie nicht ausdrücklich abbedeutung sind (§ 820 Abs. 1 HGB.).« Richtig: in `SeeversicherungGefahren` nachtragen; sie stützt das Modell (Wortlaut ‚abbedeutung‘ wie im RIS).
10. **§ 831 Abs 1 Satz 1**, `SeeversicherungZeit.lean:143`: Der Doc-Text sagt, die Verlängerung rechne mit `SeeversicherungDauer.ende` und dem Verzug des § 823 Abs 2; die Funktion ruft nichts davon auf, `loeschungEnde` ist Eingabe. Richtig: Doc berichtigen.
11. **§ 845 Abs 2 Satz 2** (`p845/abs2/satz2`), `SeeversicherungAbrechnung.lean:9`, `:105`: § 757 wird ohne Dokumentnummer genannt, obwohl er jetzt auf dem Zweig ist (`NOR12022294`, `SchiffsglaeubigerForderungen.neueReise`); der Schlüssel steht an einer Funktion, die die Aufteilung in Reisen nur entgegennimmt. Richtig: Nummer nachtragen, auf `neueReise` verweisen (oder sie zum Schneiden der Reisen benützen).
12. **§§ 842, 845**, Kopf `SeeversicherungAbrechnung.lean`: Dass die Frist des § 842 vor 2000 nicht gerechnet wird, steht nur am Doc der Funktion (im Kopf von `SeeversicherungZeit` steht es für § 830); ‚Franchise‘ wird nicht erklärt. Richtig: je ein Satz im Kopf.

## Werkzeuge

* `stellen --streng`: 71/71 Absätze, 89/89 Sätze, 0 Fehler, 0 Warnungen.
* `hinweise` (auch `--nur-fehler`): 0 Fehler, 0 Hinweise; 1 Rechtssatz-Zitat geprüft.
* `zitate.py` auf die sieben Module: OK. `zitate_gate.py` (ganzes Repo): 1514 bei Bestand 1581.
* `kernlogik.py`: 0 harte Verstöße, 2 Warnungen (EO, KMG; nicht aus diesem Paket).
* `doppelte-saetze.py`, `spannung-namen.py`: keine Ausgabe.
* Mutation: nicht nachgefahren. Laut Paketbericht 424 gültige, 406 getötet, 18 gleichwertig; nicht geprüft.

## Wortvergleich (eigene Durchsicht)

| Funktion | Stelle | Ergebnis |
| --- | --- | --- |
| `zusageAusBezeichnung` | § 815 | stimmt |
| `ausnahme816`, `nachSchiffCent` | § 816 | stimmt (‚nach Maßgabe des Vertrags‘ als voller Teil, als Wortlautfrage genannt) |
| `folge817` | § 817 | stimmt |
| `anzeigeAusgeloest`, `abzug818Cent` | § 818 | stimmt |
| `pflichten819` | § 819 | stimmt (‚tunlichst‘ nicht bewertet, nur Pflicht) |
| `folgen822` | § 822 | stimmt |
| `maengel821`, `ausgeschlossen821` | § 821 Z 1, 2, 4, 5 | stimmt |
| `beschaffenheit821`, `nachBeschaffenheit821` | § 821 Z 3 | Befund 5 |
| `deckung` | §§ 820, 821 | stimmt bis auf 5 |
| `mitVerzug`, `mitNeuerLadung`, `beginnGrund`, `beginn`, `endeSchiff`, `endeGueter`, `endeGrund`, `ende` | §§ 823 bis 826 | stimmt |
| `massgebenderHafen`, `weiterbefoerderungsKostenCent` | § 828 | stimmt |
| `laeuft`, `traegtGefahr` | §§ 827, 829 | Befunde 2, 7 |
| `leichter824`, `haftungFrachtCent` | § 824 Abs 3, § 825 Abs 3 | stimmt |
| `letzterTag`, `versichert830`, `ortszeit` | § 830 | stimmt |
| `verlaengerung831`, `praemieBis831`, `verschollenheit831` | § 831 | Befunde 6, 10 |
| `besuchGedeckt832`, `reihenfolge833`, `folgt`, `reihenfolgeEingehalten833` | §§ 832, 833 | Befund 8 |
| `traegt834`, `beitragNach836Cent`, `ausfall838Cent`, `unmittelbar839` | §§ 834, 836, 838, 839 | stimmt |
| `anspruch835Cent`, `ueberSumme835`, `anderesRechtHilft835` | § 835 | Befunde 3, 4; Abs 2 stimmt |
| `anfechtung837` | § 837 | stimmt |
| `franchiseProzent`, `ueberschreitetFranchise`, `haverieNachFranchiseCent`, `haverieReisenCent` | §§ 845, 847 | stimmt (nur ganze Prozente); Befund 11 |
| `anteil843`, `schadenTeil`, `kostenTeil`, `abrechnung` | §§ 840, 843, 846 | stimmt bis auf 4 |
| `obergrenzeSpaeterUnfall840`, `ersatzNachSpaeterem844` | § 840 Abs 3, § 844 | stimmt |
| `fristende842`, `erklaerungRechtzeitig842`, `zahlbetrag841`, `befreit841`, `anspruchAufSachen841`, `kostenVorZugang841Cent` | §§ 841, 842 | stimmt |
| `regime`, `einflussBeginnt848`, `fruehestes`, `gedeckt`, `ausgeschlossen849`, `ersatz849Cent` | §§ 848, 849 | stimmt |

## Zusatzfragen

**1. §§ 815 bis 819.** § 815 betrifft den Schiffer (Kapitän), nicht das Schiff; kein Widerspruch zu § 816. § 816:

| Fall | Voraussetzungen | ‚es sei denn‘ | Haftung |
| --- | --- | --- | --- |
| Regel (Satz 1) | Güter, anderes Beförderungsmittel | | nein, ‚soweit‘ |
| Ausnahme 1 | nach Gefahrbeginn, ohne Auftrag und ohne Zustimmung | gilt nicht | nach Vertrag |
| Ausnahme 2 | infolge eines Unfalls (Gefahrbeginn: offen) | Unfall aus nicht getragener Gefahr: nein | sonst nach Vertrag |

Die Zuordnung der Rückausnahme zu Fall 2 trägt. § 817: Die verspätete Mitteilung als offen ist vertretbar (‚sobald‘ gehört zur Pflicht, die Folge nennt nur die Nichterfüllung). § 818: Kenntnisbedingung beim Versicherten und Abzug richtig. § 819: ‚wenn tunlich‘ ist Wertung, ‚tunlichst‘ steckt in der Pflicht selbst.

**2. §§ 820, 821.** Liste Z 1 bis 7 vollständig, ‚insbesondere‘ richtig (Abs 1 ‚alle‘). § 821 je Ziffer: Z 1 Schiff oder Fracht, Mangel mit Ursächlichkeit, Reederhaftung außer beim Zusammenstoß (nur der zweite Halbsatz). Z 2 Schiff, ‚nur‘ Abnutzung bzw. Alter, Fäulnis, Wurmfraß. Z 3 samt Rückausnahme Verzögerung (gilt für alle Fälle der Z 3); Befund 5. Z 4 für jede Versicherungsart, ‚es sei denn‘ gehört nur zum Führungsfehler. Z 5 Güter oder Gewinn, ‚in dieser Eigenschaft‘ für alle drei Personen. Mittelbarer und unmittelbarer Zusammenstoßschaden gleich. Der verschuldete Arrest fällt über Z 4 weg, die Ausnahme des Führungsfehlers wirkt auch hier. `.einbezogen` eines ausgenommenen Schadens als offen ist sehr vorsichtig (§ 820 Abs 1 lässt ‚durch Vertrag ein anderes‘ zu), aber als Lesart ausgewiesen.
OGH 7Ob16/91 im Volltext gelesen: Einordnung und Zitat passen (Versicherungsbedingungen AÖS 1975, § 821 Z 3 nur zur Auslegung, Zurückverweisung).

**3. § 822.** Zunächst-Anspruch, Hilfe und Kostentragung richtig. Zum ‚Eintreten beim Zusammenstoß oder bei mittelbarem Schaden‘ sagt § 822 nichts; das steht in § 820 Abs 2 Z 7.

**4. §§ 823 bis 829.**

| Gegenstand | Beginn | Ende |
| --- | --- | --- |
| Schiff (Reise) | Beginn der Einnahme von Ladung/Ballast, sonst Abfahrt | Löschung beendet |
| Güter, imaginärer Gewinn, Provision | Güter scheiden vom Land | Güter wieder an Land |
| Fracht | wie Schiff bzw. Güter, je nach Unfall | ebenso |
| Überfahrtsgelder | wie Schiff | wie Schiff |
| Bodmerei-, Havereigelder | Vorschuss; selbst verausgabte Havereigelder: Verwendung | wie beim zugrunde liegenden Gegenstand |

Verzug, neue Ladung, § 825 Abs 3, § 828 (Zielhafen, Kosten) stimmen. § 829: Befunde 1, 2. ‚Beginn mitgezählt, Ende offen‘ ist als Lesart ausgewiesen und vertretbar, wenn auch beide Male ‚mit dem Zeitpunkt‘ steht.

**5. §§ 830 bis 833.** Mittag bis Mittag, Ortszeit richtig. Eigene Beispiele: Abschluss 31. August 2026, ein Monat: 30. September 2026 (Monat ohne 31. Tag); Abschluss 30. November 2027, drei Monate: 29. Februar 2028. ‚Mehrere Monate umfassend‘ als Monatszahl passt. § 831: Verlängerung, Prämie, Verschollenheit stimmen bis auf Befunde 6 und 10. § 832 Wahl, § 833 Reihenfolge: Befund 8.

**6. §§ 834 bis 839.** Z 1 bis 4 richtig (Z 2 Ballastfall, Z 3 auch erfolglos). § 836 richtig. § 835: Befunde 3 und 4. Der Vorrang gegenüber § 840 Abs 1 ist am Wortlaut wirklich nicht entschieden. § 838 ‚haftet noch nicht‘ bei gangbarem, nicht beschrittenem Rechtsweg trägt (‚auch im Rechtswege … nicht erhalten‘). § 839 richtig.

**7. §§ 840 bis 847** (von Hand, Cent):

| Fall | Eingaben | Ergebnis |
| --- | --- | --- |
| Unterversicherung | Wert 100 000, Summe 60 000; Haverei 10 000, Beiträge 5 000, Rettung 2 000, Feststellung 1 000 | 6 000 + 3 000 + 1 200 + 600 = 10 800 |
| Franchise | Wert 100 000; 2 999 / 3 000 / 3 001 | 0 / 0 / 3 001 |
| mehrere Reisen | [3 000, 3 000]; [2 000, 4 000] | 0; 4 000 |
| Kosten über der Summe | Wert = Summe 10 000; Haverei 10 000, Rettung 3 000, Feststellung 500 | 13 500 |
| späterer Unfall | Summe 10 000, früher 2 000 Rettung, kein Ersatz | Obergrenze 10 000; mit früherem Ersatz offen |
| Zeitversicherung | Wert 100 000; Reisen [2 500, 2 500, 10 000] | 10 000 |
| Güter und Schiff | Güter Wert 50 000, Summe 40 000, Schaden 1 600; Schiff Wert 200 000, Schaden 6 000 | 1 280; 0 (genau 3 %) |

Drei Prozent vom Versicherungswert, ohne Feststellungskosten, ohne Abzug; §-834-Z-1-bis-3-Posten zählen nicht mit. Reihenfolge Franchise, Verhältnis, Deckel stimmt. § 843 auch für Kosten: richtig. `kostenTeil` ohne Deckel, aber anteilig: vom Wortlaut getragen (§ 840 Abs 2 hebt nur die Grenze der Summe auf, § 843 nennt die Kosten). § 844, § 841 (samt Abs 2 und 3), § 842 (Anzeige Mittwoch 1. Juli 2026, Ende Montag 6. Juli) stimmen. Hinweis ohne Befund: `abrechnung` hat nur einen Wert; bei taxierter Fracht ohne Abrede fallen Versicherungswert (§ 845) und Schadenswert (§ 793 Abs 4) auseinander.

**8. §§ 848, 849.** Beginn, Ende, Zweifelsregel stimmen; ‚das frühere der beiden Enden‘ ist der Sinn von ‚erst mit der Kondemnation … oder sobald sie geendet hätte‘. Verschollenheit regeln die beiden Paragraphen nicht. ‚Molest‘ und ‚Kondemnation‘ sind erklärt.

**9. Geltung.** §§ 816, 821, 840, 845, 849 am RIS für heute und den 1. Jänner 1940 abgefragt: je dieselbe Dokumentnummer und derselbe Wortlaut. Frist vor 2000: Grenze der Tageszählung des Projekts; für § 830 ausgewiesen, für § 842 siehe Befund 12.

**10. Rechenproben.** Unfall: Entschädigung 1 000, rechtzeitig 700: Abzug 300. Gefahren: Verderb 100, Verzögerungsanteil 40: 40. Dauer: Ladebeginn 10, Löschung 50, ohne Verzug 40: bei 45 keine Gefahr. Zeit: siehe 5. HavereiLast: gebührt 1 000, erhalten 700: 300. Abrechnung: siehe 7. Krieg: Beginn 10, Ende 100, Einfluss 30, Zeitpunkt 40: ‚Kriegsmolest‘ nein, ‚Seegefahr‘ für Nichtkriegsschaden ja.

**11. Nicht modelliert.** Keine `@nicht-modelliert`-Stelle. Die Kopfgründe (Wertungen als Eingaben, Dauer und Grenzen in anderen Modulen, §§ 862 ff in Paket 20) tragen.

**12. Ergebnistypen.** Befunde 6, 8. Kein Umkehrschluss ohne ‚nur‘ gefunden. Tote Parameter: `_ort` (Befund 7), `_grosseNachAnderemRecht`, `_fruehereAufwendungenUndBeitraegeCent`, `durchDrittverschulden`, `mittelbar` (die letzten vier halten fest, dass es darauf nicht ankommt). `ersatzNachSpaeterem844`, `obergrenzeSpaeterUnfall840`, `ortszeit` geben im Kern die Eingabe zurück; das entspricht dem geringen Gehalt der Stellen.

**13. Schlüssel.** Ohne eigene Rechnung: § 827 (Befund 7), § 845 Abs 2 Satz 2 (Befund 11). § 820 Abs 2 Z 1 bis 6 sind Beispiele ohne eigene Folge; unbedenklich.

**14. Schnittstellen.** `haverieReisenCent` passt inhaltlich zu § 757 (Befund 11). `entschaedigung` aus Paket 18 wird in der richtigen Reihenfolge (Summe, Wert, Schaden) aufgerufen, auch in `anteil843` und `zahlbetrag841`; bei Taxe muss der Aufrufer die Taxe als Wert eingeben.

**15. Widersprüche.** Innerhalb des Pakets Befunde 3 und 4. Zu `befreitNach814` und `nachHavereiGrundsaetzenZuTragen` keine. Keine doppelte Funktion gefunden.

**16. Tests, Spannungen, Befund.** Fehlend: § 816 bei Schiffsversicherung, § 821 Z 3 beim imaginären Gewinn, § 833 Umkehr mit fremdem Hafen. Keine Spannungen geführt, also keine ‚Art‘ zu prüfen. Jeder Kopf hat verständliche Befunde (Befund 1 ist inhaltlich falsch).

## Rechtsprechung

| Nummer | Gericht | Einordnung | Ergebnis |
| --- | --- | --- | --- |
| 7Ob16/91 (Volltext) | OGH | § 821 Z 3 | passt |
| RS0043524 | OGH | Gegenbeweis | passt (‚nach den Versicherungsbedingungen‘ ist etwas eng) |
| RS0049405 | OGH | Temperaturklausel AÖS | passt |
| 1Ob517/52 (Volltext) | OGH | unter den Treffern, ‚nichts Einschlägiges‘ | passt nicht: Befund 9 |
| 7Ob64/78 (Fundstellen) | OGH | Güterversicherung nach AÖS mit Kriegsklausel | passt |
| 7Ob42/88 (Fundstellen) | OGH | Binnentransport, AÖB 1965 | passt |
| 6Ob590/88 (Fundstellen) | OGH | nur Treffer | passt für §§ 815 ff; bestätigt, dass das VersVG nicht gilt |
| RS0080913 (1Ob2/50) | OGH | Kriegsklausel, VersVG | passt |
| RS0080915 (1Ob87/46) | OGH | Kriegsklausel, VersVG | passt |
| RS0081437 (1Ob314/46) | OGH | Kriegsklausel, Kraftfahrbedingungen | passt |

VwGH und VfGH: ‚Seeversicherung‘ keine Treffer; ‚Transportversicherung‘ nur Treffer in Rechtssachen anderer Gebiete (laut Normangaben, nicht im Volltext gelesen). Justiz ‚HGB §820‘, ‚HGB §778‘: keine Rechtssätze. Kein Treffer ändert ein Ergebnis.

RIS-Schreibfehler: RS0043524 ‚eingetragen‘ statt ‚eingetreten‘; RS0049405 verdoppelter Halbsatz; 1Ob517/52 ‚abbedeutung‘.

## Satz für Satz

In Ordnung: §§ 815, 817, 818, 819, 822, 823, 824, 825, 826, 828, 830, 832, 834, 836, 838, 839, 840, 841, 842, 844, 846, 847, 848, 849. Mit Befund: § 816 (2), § 820 (9), § 821 (5), § 827 (7), § 829 (1, 2), § 831 (6, 10), § 833 (8), § 835 (3, 4), § 837 (3), § 843 (4), § 845 (11, 12).

## Eigene Mutanten

Keine (Auftrag).

## Gegenprobe Offenes Recht

Nicht gemacht.

## Nicht geprüft

Kein Build, keine Beweise nachvollzogen, keine Mutation, kein Gate, keine Webseite; Hashes in `stand/` nicht nachgerechnet; die zwölf VwGH-Texte nicht im Volltext.

## Zahl je Klasse

Klasse 1: 3. Klasse 2: 3. Klasse 3: 2. Klasse 4: 4. Zusammen 12.

## Erledigung

Alle 12 Befunde am Wortlaut nachgeprüft; alle tragen und sind umgesetzt.

1. Befund in `SeeversicherungDauer` nennt Reiseänderung, Abweichung vom Weg und Umladung (§§ 814, 816).
2. Neue Funktion `gilt816`: § 816 nur bei Gütern; bei imaginärem Gewinn und Provision offen (§ 821 Z 5 und § 824 nennen sie eigens). Tests mit Schiff, Fracht, Geldern und Gütern.
3. `anspruch835Cent` benützt `anfechtung837`; `dispache_bleibt_837` zeigt: ist die Anfechtung nach Abs 1 ausgeschlossen, bleibt die Dispache maßgebend. Die Voraussetzungen des § 837 Abs 1 sind neue Eingaben. Eine nicht berufene Person ergibt wie bei `anfechtung837` offen.
4. `eigenschaden835` gibt den kleineren und den größeren Betrag (Beispiel 10 000 / 5 000 / 3 000: 1 500 bis 3 000); `haftung835Cent` und `abrechnung` (neues Feld `eigenerSchadenNachDispacheCent`) benützen dieselbe Funktion. Bei voller Versicherung bis zur Summe fest.
5. Lesart: ‚auf Güter oder Fracht sich beziehend‘ ist weiter als Z 5 und erfasst imaginären Gewinn und Provision (neue Versicherungsart `provision`); Gegenlesart im Kopf.
6. `praemieBis831` hat den Ergebnistyp `Praemie831` (keine Verlängerung, bis, offen).
7. Ort-Parameter und `ort_827` gestrichen; Eingabe heißt `endhafen`; Beispiel Hin- und Rückreise (`hin_und_rueck_827`). Die Schlüssel zu § 827 stehen an den Funktionen, die rechnen.
8. `reihenfolgeEingehalten833` prüft zuerst die Folge der genannten Häfen; Grenztests mit fremdem Hafen.
9. 1Ob517/52 im Volltext gelesen und in `SeeversicherungGefahren` nachgetragen: Schadenersatzstreit gegen einen Spediteur um die Versicherung eines Überseetransports; der Satz zu § 820 Abs 1 ist ein Begründungsschritt gegen ein Argument der Revision. Das Wort ‚ausdrücklich‘ steht nicht im Gesetz.
10. Doc berichtigt: das Löschungsende ist Eingabe.
11. Dokumentnummer zu § 757 nachgetragen; `reisenSchneiden` teilt die Havereien mit `neueReise` nach Reisen.
12. Kopf von `SeeversicherungAbrechnung`: Frist vor 2000, Franchise und Haverei erklärt.

Zum Hinweis zur Taxe: Der Kopf sagt, welcher Wert einzugeben ist; `abrechnungPolice` nimmt ihn aus `SeeversicherungEntschaedigung.schadenswert`.

**Offen:** Die Anfechtung nach § 837 Abs 3 wird nicht in `anspruch835Cent` eingerechnet (steht daneben in `anfechtung837`). Ob § 816 bei imaginärem Gewinn und Provision gilt und ob §§ 840, 843 den Dispachebetrag kürzen, bleibt offen. 1Ob517/52 schreibt ‚abbedeutung‘; das Original ist nicht geprüft.

**Mutation** (`-j 1`, geänderte und neue Definitionen): erster Lauf 59 gültige Mutanten, 54 getötet, 5 überlebt. Zwei der Überlebenden (`abrechnung`, `abrechnungPolice`) waren Testlücken, die Sätze sind ergänzt, der Wiederholungslauf dieser beiden Definitionen hat keinen Überlebenden. Die drei übrigen vertauschen Argumente von `Wertung.und` bzw. `Wertung.oder` und sind gleichwertig.

Kein Gate, kein Vollbau.
