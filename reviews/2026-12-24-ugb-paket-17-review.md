# Review UGB Paket 17 (§§ 744 bis 778), HEAD e993bb719

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

Urteil: **nach kleinem Fix**. Zahl je Klasse: Klasse 1: 4, Klasse 2: 7, Klasse 3: 3, Klasse 4: 4.

## Befunde

1. **Klasse 1, § 769 Abs 4** (`p769/abs4`), `UGB/SchiffsglaeubigerRang.lean:458-460`: `rangReise` prüft `nachBeendigungLetzterReise` vor `abloest`; ein nach Ende der letzten Reise aufgenommener Ablösungskredit bekommt die letzte Reise statt der Reise der alten Forderung. Beispiel (letzte Reise 2): Ablösung einer Forderung der Reise 1 gegen eine Nr. 8 der Reise 2 gibt [10000, 0], richtig wäre [0, 10000]. Fix: `abloest` zuerst prüfen, dazu ein Test.
2. **Klasse 1, § 774 Abs 2** (`p774/abs2`), `UGB/SchiffsglaeubigerErsatz.lean:156`: Bei `vermutungWiderlegt = .offen` gibt es keinen Betrag (außer der Verteilungsbetrag gleicht der Forderung). Die Vermutung gilt aber, solange sie nicht widerlegt ist. Richtig: `.offen` wie `.nein`, also die Forderung. `neue_reise_beispiele` hält das Gegenteil fest, und der Befund darüber sagt selbst ‚bis zum Gegenbeweis die volle Forderung‘. Wird `.offen` als ‚Verteilung nicht bekannt‘ gemeint, muss das anders heißen.
3. **Klasse 1, Übereinkommen 1910 (Art 6 bis 8, 15) gegen §§ 744 bis 750**, `UGB/BergelohnBemessung.lean:173,194`, `UGB/BergelohnVerteilung.lean:97`: Keine Funktion nimmt das Regime; im Übereinkommensfall kommt still die UGB-Antwort. `verteile749` gibt für ein rettendes Schiff fremder Flagge die UGB-Quoten, obwohl Art 6 Abs 3 das Recht des Heimatstaats beruft. `vertragsaenderung747` sagt bei bloßer Verheimlichung `nichtNach747`, Art 7 lässt die Änderung zu. Die Modulköpfe nennen die Abweichungen, das Ergebnis nicht. Richtig: Regime wie `BergungHilfeleistung.regime`/`anspruch` durchreichen (bei `offen` offen) und die Abweichungen rechnen oder `offen` geben.
4. **Klasse 1, Art. XXX Abs 2 HaRÄG**, Fehlerseite `ugb-751-abs-2-verweis-696.md:23` und `UGB/BergelohnPfandrecht.lean:42`: Der Text (BGBl. I Nr. 120/2005, am Gesetzblatt gelesen) lautet: „Soweit in anderen Bundesgesetzen und Verordnungen auf Bestimmungen verwiesen ist, die durch dieses Bundesgesetz geändert oder aufgehoben werden, erhält die Verweisung ihren Inhalt aus den entsprechenden Bestimmungen dieses Bundesgesetzes einschließlich der Übergangsvorschriften.“ Die Seite schreibt ‚erlaubt‘, lässt ‚aufgehoben‘ und die Übergangsvorschriften weg und setzt ‚entsprechenden neuen Bestimmungen‘ wie ein Zitat (diese Worte gibt es nicht). Außerdem liest `ZeitfrachtPfandrechtVerfrachter` (Paket 14) den Absatz als auch für Verweise innerhalb des UGB geltend, das neue Modul als ‚nur Verweise anderer Gesetze‘. Fix: Wortlaut zitieren, eine Lesart führen (auch nach der Lesart von Paket 14 findet sich für § 696 keine entsprechende neue Bestimmung, das Ergebnis bleibt).
5. **Klasse 2, §§ 755 Abs 2, 759 Abs 1** (`p755/abs2`), `UGB/SchiffsglaeubigerForderungen.lean:191`: `verfolgbarGegenDritten .ausVerbodmung = .offen`. § 759 Abs 1 erklärt für das Bodmereipfandrecht dieselben Vorschriften wie für das gesetzliche für anwendbar, also `.ja` (für die Altfälle, in denen es eines gibt).
6. **Klasse 2, § 764 Abs 1 mit §§ 755 Abs 2, 765** (`p764/abs1`), `UGB/SchiffsglaeubigerErsatz.lean:89`: Die rechtsgeschäftliche Veräußerung läuft unter `.andere = .offen`. Der Text gibt die Folge her: Das Pfandrecht ist gegen jeden dritten Besitzer verfolgbar, und § 765 setzt für den Erwerber ein Aufgebot voraus. Richtig: eigener Fall ‚Veräußerung durch Rechtsgeschäft‘ mit `.nein`; `.offen` nur für den Rest (etwa ausländische Versteigerung).
7. **Klasse 2, § 751 Abs 2**, Fehlerseite und Modulkopf: ‚Ins Leere‘ ohne den Hinweis, dass Bergungs- und Hilfskosten nach § 754 Z 4 Schiffsgläubigerforderungen sind und für Schiff und Fracht § 761 gilt, dessen Abs 1 und 2 zum großen Teil dem alten § 696 Abs 1 und 2 entsprechen. Offen bleibt damit vor allem die Ladung (§ 696 Abs 2 Satz 2 und Abs 3: Klage vor Auslieferung, gutgläubiger Erwerber; vgl. für die Haverei § 725 Satz 3). Für Laien klingt die Seite, als gäbe es gar keine Regel.
8. **Klasse 2, §§ 761 Abs 1, 766 bis 770, heutiges Recht**: Die Verordnung dRGBl. I S 1609/1940 zum Schiffsrechtegesetz, Art 22 (im RIS in Geltung, Gesetzesnummer `10011241`), regelt die Zwangsversteigerung eingetragener Schiffe. § 21 Abs 2 (`NOR12144905`): Nicht aus dem Register ersichtliche Schiffsgläubigerrechte, die nicht rechtzeitig angemeldet werden, werden unter den dort genannten Voraussetzungen ‚den übrigen Rechten nachgesetzt‘ (sinngemäß). § 29 Abs 1 (`NOR12144913`): Zuerst die Kosten der gerichtlichen Bewachung und Verwahrung, dann die angemeldeten Schiffsgläubigerrechte und Schiffshypotheken in der Reihenfolge des HGB. Kein Modul nennt das; `verteile` und der Kopf zu § 761 Abs 1 (‚Exekutionsordnung nicht modelliert‘) sollten es wenigstens als Vorbehalt führen (angemeldet: ja/nein).
9. **Klasse 2, §§ 767 bis 770**, `UGB/SchiffsglaeubigerRang.lean:533`: `verteile` gibt für drei verschiedene Gründe dasselbe `none` (Lesart uneinig, Stichtag vor 1981, Eingabe unzulässig). Die Uneinigkeit zu Nummer 10 und zum Notfallzeitpunkt ist im Ergebnis nicht sichtbar. Richtig: eigener Ergebnistyp (`verteilt`/`lesartOffen`/`keineFassung`/`unzulaessig`).
10. **Klasse 2, §§ 771 Abs 4, 5** (`p771/abs4`), `UGB/SchiffsglaeubigerErsatz.lean:122`: `reederHaftung` verteilt auch Fracht unter beliebige Forderungen aller Reisen. An der Fracht haftet nur die Forderung der Reise (§ 756), dazu die Heuer nach § 758; Forderungen späterer Reisen stünden hier sogar voran. Richtig: Reise der Fracht als Eingabe und mit `frachtpfandrecht` filtern (mindestens als Voraussetzung im Doc-Text und in den Annahmen).
11. **Klasse 2, § 767 Abs 3** (`p767/abs3`), `UGB/SchiffsglaeubigerRang.lean:467`: Den späteren Rang gibt es nur, wenn in der Liste eine offene Forderung der späteren Reise aus demselben Vertrag steht. Der Text (‚dasselbe Vorzugsrecht, welches ihnen wegen der eine spätere Reise betreffenden Forderungen zusteht, sofern die verschiedenen Reisen unter denselben … Vertrag fallen‘, sinngemäß) kann auch den Fall tragen, dass die Heuer der späteren Reise schon bezahlt ist. Die zweite Lesart ist nirgends genannt.
12. **Klasse 3, Tragfähigkeit von Funktionen und Sätzen**: `verteile749` hängt nicht an `anwendbar749` (ein Schleppdampfer als `.dampfschiff` bekommt Quoten, § 749 Abs 5). `anwendbar777Abs2` spricht nur eine Liste von Paragraphennummern nach; `pfandrecht751` und der Fall `.bruchteilDesWertes` geben im Wesentlichen die Eingabe zurück. `paarweiseVor`, `vorNachWortlaut` und `wortlaut_paare` sind selbstgebaute Gegenmodelle; `wortlaut_paare` hat keinen Rechtsgehalt und könnte weg. `NotfallZeit` ist in `GueterRangSeeversicherung.lean:80` ein zweites Mal erklärt.
13. **Klasse 3, fehlende Tests**: Ablösung nach Ende der letzten Reise (Befund 1); Heuer früherer Reise gegen eine Nicht-Heuer-Forderung derselben früheren Reise; § 758 zusammen mit `reederHaftung`.
14. **Klasse 3, `@key`** (`p762/abs1`, `p762/abs2`, `p763/t1`), `UGB/SchiffsglaeubigerForderungen.lean:177`: Die Stellen hängen an `pfandrechtSchiff`, das sie nicht rechnet (‚ohne Einfluss‘ ist nur Kommentar). Richtig: Eingaben mit Satz ‚das Ergebnis hängt nicht davon ab‘ oder `@nicht-modelliert` mit diesem Grund.
15. **Klasse 4, § 744 Abs 3 Satz 2**, `UGB/BergelohnBemessung.lean:43`: Der Kopf sagt, mit Antrag sei das Ergebnis ‚`offen`‘; der Code (Z. 111) und der Paketbericht geben `.ja`. Kopf anpassen.
16. **Klasse 4, § 775 Abs 2**, `UGB/SchiffsglaeubigerErsatz.lean:177`: Der Parametername `vonDemReederZuZahlenDurchDenSchaediger` sagt, der Reeder zahle. Nach dem Text ist die Entschädigung dem Reeder vom Schädiger zu zahlen (`demReederVomSchaedigerZuZahlen`).
17. **Klasse 4, Modulköpfe**: Unter ‚Befunde‘ stehen mehrfach nur Überschrift und Satznamen ohne verständliche Aussage (Pfandrecht: ‚Sicherungsrechte‘; Forderungen: ‚Nummern und Merkmale‘, ‚Forderungsarten‘; Ersatz: ‚Erlöschen‘, ‚Fracht und Ersatz‘; Rang: ‚Ziffern, Ablösung, Grenzen‘, ‚Ordnung‘, ‚Weitere‘). Die internen Wörter ‚Paket 10‘ und ‚Paket 18‘ stehen im öffentlichen Kopf.
18. **Klasse 4, Vergleich mit dem Übereinkommen**, Kopf `BergelohnBemessung`: ‚Art 8 nennt dieselben Umstände‘ stimmt nur ungefähr: Art 8 hat kein ‚insbesondere‘, nennt beim Wert die Fracht- und Überfahrtsansprüche nicht und kennt die Regel zu Geld und Bruchteil nicht.

## Werkzeuge

* `stellen.py --streng`: 94/94 Absätze, 109/109 Sätze, 0 Fehler, 0 Warnungen.
* `hinweise.py --nur-fehler`: 0 Fehler, 0 Hinweise (keine Rechtssatz-Zitate vorhanden).
* `zitate_gate.py`: keine Zeile zu den neuen Dateien.
* `kernlogik.py`: 0 harte Verstöße; die 2 Warnungen liegen nicht in diesem Paket.
* `doppelte-saetze.py`, `spannung-namen.py`: ohne Ausgabe.
* Spannung § 751 Abs 2 trägt ‚Art: Novelle‘; die Werkzeuge beanstanden nichts.
* Mutation: kein Bericht vorgelegt, nicht nachgefahren. Die Zahlen des Paketberichts (434/391/43) sind nicht geprüft.

## Wortvergleich je Funktion

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `grundlageBetrag` | § 744 Abs 1 | stimmt |
| `grundlageVerteilung` | § 744 Abs 2 | stimmt; Übereinkommen Befund 3 |
| `festsetzungZulaessig` | § 744 Abs 3 | stimmt (Lesart); Kopf widerspricht (15) |
| `stufe`, `gehtVor` | § 745 Abs 1, 2 | stimmt |
| `imLohnEnthalten` | § 746 | stimmt |
| `vertragsaenderung747` | § 747 | UGB stimmt; Übereinkommen (3) |
| `herabsetzung748` | § 748 | stimmt |
| `anwendbar749` | § 749 Abs 1, 5 | stimmt |
| `verteile749` | § 749 Abs 1 | Quoten stimmen; Abweichung 3, 12 |
| `besatzungsAnteile` | § 749 Abs 2 S 1 | stimmt (Gewichte als Lesart der ‚Leistungen‘) |
| `planOrdnungsgemaess` | § 749 Abs 2 S 2 | stimmt |
| `einspruch` | § 749 Abs 3 S 1, 2 | stimmt |
| `abredeNichtig` | § 749 Abs 4 | stimmt |
| `lebensretter`, `restFuerDieRetter` | § 750 S 1 | stimmt |
| `mussLohnEntrichten` | § 750 S 2 | stimmt |
| `pfandrecht751`, `zurueckbehaltungsrecht751` | § 751 Abs 1 | stimmt |
| `verweisziel751` | § 751 Abs 2, § 906 Abs 14 | Stichtag stimmt; Begründung 4, 7 |
| `auslieferungVerboten`, `schifferHaftungCent` | § 752 Abs 1 | stimmt |
| `anordnungDesReeders` | § 752 Abs 2, § 512 | stimmt (offengelegte Lesart) |
| `empfaengerHaftungCent` | § 753 Abs 1, 2 | stimmt |
| `empfaengerHaftungGemeinschaftlichCent` | § 753 Abs 3 | stimmt |
| `Forderungsart.nummer`, `.tatbestand`, `schiffsglaeubigerForderung` | § 754 Z 1 bis 10 | stimmt; bei Z 6 dritter Fall ist ‚ohne Gewährung eines Kredits‘ keine Eingabe (folgenlos, sonst zweiter Fall) |
| `gesicherterLieferungsbetragCent` | § 754 Z 6 | stimmt |
| `pfandrechtSchiff` | § 755 Abs 1 | stimmt; 14 |
| `verfolgbarGegenDritten` | § 755 Abs 2 | Abweichung 5 |
| `frachtpfandrecht` | §§ 756, 758 | stimmt |
| `neueReise` | § 757 | stimmt |
| `bodmereiregel759` | § 759 | stimmt |
| `gesicherterBetragCent` | § 760 | stimmt |
| `klageNach761`, `urteilWirktGegenReeder` | § 761 Abs 2 | stimmt |
| `pfandrechtErlischt` | § 764 | Abweichung 6 |
| `kaufgeldAnDerStelleDesSchiffes` | § 764 Abs 1 | stimmt |
| `aufgebotsantrag` | § 765 | stimmt |
| `rangReise` | § 767 | Abweichung 1, 11 |
| `rangZeit` | § 769 Abs 3, 4 | stimmt |
| `ziffer768` | § 768 | stimmt |
| `rang`, `verteile`, `anteil` | §§ 766, 769, 770, 771 Abs 2 | Reihung stimmt; Ergebnistyp 9 |
| `fuerAndereGlaeubiger` | § 776 | stimmt |
| `frachtpfandWirksam`, `gegenNeuenGlaeubiger` | § 771 Abs 1, 3 | stimmt |
| `reederHaftung` | §§ 771 Abs 4, 5, 775 Abs 3 | Abweichung 10 |
| `haftungNachBefriedigungCent` | § 772 | stimmt; dass es pfandberechtigte Empfänger sein müssen, ist nur Doc-Text |
| `reederHaftungKaufgeld` | § 773 | stimmt |
| `haftungNeueReiseCent` | § 774 Abs 1, 2 | Abweichung 2 |
| `anteilAmSchiffswertCent` | § 774 Abs 1 | stimmt |
| `trittAnDieStelle` | § 775 Abs 1, 2 | Rechnung stimmt; Name 16 |
| `zeit777`, `rang777`, `verteileGueter` | § 777 Abs 1 | stimmt |
| `anwendbar777Abs2` | § 777 Abs 2 | stimmt; 12 |
| `versicherbar` | § 778 | stimmt |

## Zusatzfragen

1. **§§ 744 bis 746.** ‚Darf ohne … nicht‘ trägt ‚mit übereinstimmendem Antrag nach Abs 3 zulässig‘; die Geldform (Satz 1) bleibt davon unberührt. § 745: ‚insbesondere‘ (`anderer` = `none`) und ‚zweiter Stelle‘ richtig. § 746: alle Alternativen erfasst.
2. **§§ 747, 748.** Satz 1 verlangt alle drei Merkmale, Satz 2 hat eigene Fälle; ‚Das gleiche gilt‘ umfasst Antrag und Ermessen, richtig so. § 748 beide Gruppen richtig.
3. **§ 749, § 750.** Eigenes Beispiel: Lohn 90.000, Schäden 12.000, Rest 78.000. Dampfschiff: Reeder 12.000 + 52.000, Schiffer 13.000, Besatzung 13.000. Segelschiff: 12.000 + 39.000, 19.500, 19.500. Lohn 5.000 bei Schäden 8.000: alles an den Reeder. Andere Antriebe `quotenOffen`, richtig. Abs 4, 5 richtig. Behörde: Die Anlage zu § 2 BMG, Teil 2 Abschnitt I Z 2 (`NOR40268786`) weist die Schifffahrt dem BMIMI zu, Angabe stimmt. § 750: billiger Anteil an der Vergütung der Retter von Schiff oder Sachen; gegen wen er zu richten ist, sagt der Text nicht.
4. **§§ 751 bis 753.** Zurückbehaltung nur an Geborgenem, richtig. Schifferhaftung: kleinerer Betrag aus Forderung und Befriedigungsmöglichkeit. Empfänger: Kosten 30.000, aus den Gütern holbar 25.000, Anteil der Güter bei Verteilung 18.000: Haftung 18.000; ohne Kenntnis 0. **Fehlerseite:** BGBl. I Nr. 120/2005 gelesen: Die §§ 679 bis 699 sind wirklich aufgehoben (Novellierungsanordnung 226 und § 906 Abs 14). Art. XXX Abs 2 falsch wiedergegeben (4). Entsprechende Bestimmungen: § 761 für Schiff und Fracht, § 725 Satz 3 als Parallele zum gutgläubigen Erwerber, für eingetragene Schiffe die Verordnung von 1940 (7, 8). Aufbau nach Muster in Ordnung, verständlich. Keine Seiten zu §§ 759, 777: zu Recht, der Verweis betrifft dort die weggefallene Bodmerei selbst.
5. **§§ 754 bis 763.** Alle zehn Ziffern mit Bedingungen geprüft, in Ordnung (siehe Tabelle). § 486 Abs 1 Z 1 bis 3 steht in der gespeicherten geltenden Fassung. Fracht: eigene Reise, § 758 nur Heuer. § 757 drei Alternativen. § 761 Klage richtig, Abs 1 siehe 8. § 762: richtig wiedergegeben, aber nicht gerechnet (14).
6. **Rangordnung**, aus dem Text:

| Rang | Inhalt | Binnenordnung |
|---|---|---|
| vor allen | Nr. 1 (§ 766) | gleich |
| letzte Reise, auch nach ihrem Ende Entstandenes | § 768: Nr. 3; 10; 7; 4, 5, 6; 8, 9; 2 | § 769: gleich, nur in Ziffer 4 später vor früher |
| frühere Reisen, spätere zuerst | dieselbe Folge | ebenso |
| zuletzt | Nr. 10, soweit nicht § 768 Z 2 (§ 770) | gleich |
| Sonderregeln | Heuer desselben Vertrags: Rang der späteren Reise (§ 767 Abs 3); Bodmerei über mehrere Reisen: hinter den späteren (Abs 4); Ablösung: Rang der alten (§ 769 Abs 4) | |

Eigene Fälle: (a) Nr. 1 gegen Heuer der letzten Reise: Nr. 1 voran, stimmt. (b) Nr. 9 der Reise 3 gegen Heuer der Reise 1 ohne Vertrag: Nr. 9 voran, stimmt. (c) Heuer Reise 1 und 3 im selben Vertrag gegen Nr. 4 der Reise 2: beide Heuerforderungen voran, stimmt. (d) Bodmerei ab Reise 1 gegen Nr. 4 der Reise 2: Nr. 4 voran, stimmt. (e) Innerhalb einer Reise 3, 10, 7, 4/6 (später zuerst), 8, 2: stimmt. (f) Ablösung nach Ende der letzten Reise: **stimmt nicht** (1).
Die Ziffern gegen die Nummern des § 754 sind richtig zugeordnet. ‚Rang der spätesten Reise‘ ist auch gegen andere Forderungen der früheren Reise richtig (die spätere Reise geht jeder früheren vor); Einschränkung in 11. Das Gegenbeispiel zur Transitivität stimmt (3. Heuer vor Bergung 2, diese vor Heuer 1, die beiden Heuern paarweise gleich); der Kreis in `wortlaut_kreis` stimmt ebenfalls. Zu Nr. 10 sind beide Lesarten vertretbar; `jedeReise` ist die schwächere, weil § 770 dann keinen Anwendungsfall hat. Die Uneinigkeit erscheint nur als `none` (9). Nie mehr als Erlös oder Forderung und der Vorrang sind allgemein bewiesen; der anteilige Gleichrang steht in der Definition. Kein allgemeiner Satz ist nur an Beispielen belegt. Zahlenbeispiel: 1.000 Euro ergeben 100, 0, 400, 500, stimmt; mit zweiter Heuer bei 600 Euro 300, 0, 0, 200, 100, stimmt. Vereinfachung: siehe 12.
7. **§§ 764, 765, 771 bis 775.** ‚Im Inland‘ und Notverkauf nach § 530 richtig; Kaufgeld richtig. § 771 Abs 2: Der Wortlaut nennt ‚§§ 766 bis 770‘ und damit § 766; wäre dieser an der Fracht nicht anzuwenden, liefe seine Nennung leer. Die Lesart des Moduls ist getragen. Abs 5 über `reederHaftung` erfasst (10). § 772 ‚wissentlich‘ betrifft nur die Befriedigung pfandberechtigter Gläubiger, so dokumentiert. § 773 in Ordnung. § 774: Kenntnis, Gläubigerinteresse, Wert beim Antritt richtig; Vermutung widerlegbar (OGH 8Ob16/85 nennt zur wortgleich gebauten Regel des § 114 Abs 2 BinnSchG eine Beweisvermutung), Non-liquet falsch (2). Die ‚Rückausnahme‘ Abs 3 ist als Vorbehalt richtig ausgenommen.
8. **§§ 776 bis 778.** Vorrang vor anderen Gläubigern richtig, auch gegenüber Schiffshypotheken; Vorbehalt Anmeldung und Gerichtskosten (8). Güter: Fracht zuletzt, spätere vor früheren, gleichzeitige anteilig. § 778 ist wenig mehr als die Wiedergabe der Voraussetzungen; ehrlich im Ergebnis (`offen` statt `nein`).
9. **Heutiges Recht.** §§ 761, 764: Verordnung von 1940 fehlt (8). § 765: Ein Aufgebotsverfahren habe ich mit den Suchen ‚Schiffsgläubiger UND Aufgebot‘ in BrKons auch nicht gefunden; die Aussage des Kopfes ist vorsichtig genug. Übereinkommen: still die UGB-Antwort (3).
10. **Rechenprobe** (von Hand): Bemessung: Antrag ja, Vertrag zur Zeit, nicht unter dem Einfluss der Gefahr, unbillig, sonst nichts: `nichtNach747`, stimmt. Verteilung: siehe 3. Pfandrecht: siehe 4. Forderungen: Lieferung ohne Kredit 1.000, erforderlich 600: 600. Rang: siehe 6. Ersatz: eingezogen 10.000, Nr. 4 und Nr. 9 je 8.000: 8.000 und 2.000. Güter: Erlös 1.000, Fracht 600, Bergung 700 (früher), Haverei 500 (später): 0, 500, 500.
11. **Nicht modellierte Stellen.** `p745/abs3`: tragfähig (die Stufen gelten ebenso; die Stelle könnte auch an `stufe` hängen). `p749/abs3/satz3`: tragfähig, weder Frist noch Folge. `p761/abs1`: ‚bloßer Verweis‘ trägt, aber das Ziel enthält eigene Regeln (8). `p774/abs3`: tragfähig. §§ 679, 680, 696: tragfähig. Freitext ‚Verfahren der Zwangsvollstreckung und Verteilung dort‘: die Verteilung dort hat eine Anmeldefrist als Folge (8). ‚Höhe‘, ‚Ermessen‘, ‚Aufgebotsverfahren‘, ‚Seeversicherung‘: tragfähig.
12. **Ergebnistypen.** Befunde 2, 5, 6, 9, 12. `nichtNach747`, `keinGrundNach748`, `nichtNach751` sind richtig als ‚nicht nach dieser Norm‘ benannt. Kein unzulässiger Umkehrschluss ohne ‚nur‘ außer dem offengelegten zu § 744 Abs 3.
13. **`@key`.** Gerechnet, außer 14; § 771 Abs 2 an `verteile` ist vertretbar (dieselbe Rechnung).
14. **Rechtsprechung**: siehe eigener Abschnitt. Kein Treffer ändert ein Ergebnis.
15. **Widersprüche zum übrigen Seehandel.** Art. XXX gegen Paket 14 (4). Kein doppeltes Modell zu §§ 621 bis 743 gefunden; `HavereiSicherheitDispache` (§§ 725, 731) passt zu §§ 752, 777. Ladeschein, `PfandrechtFrachtfuehrer`, `WertpapierePfandrecht`: nicht im Einzelnen verglichen.
16. **Werkzeuge und Tests**: siehe oben und 13, 17.

## Rechtsprechung

Entscheidungstexte am 24. Dezember 2026 gelesen (Trefferstellen).

| Entscheidung | Einordnung im Paket | passt |
|---|---|---|
| OGH 7Ob116/17k | Seehandelsrecht wird angewendet (§ 612 UGB, multimodaler Transport) | passt |
| OGH 7Ob212/10t | ebenso (Seefrachtvertrag, Hamburger Regeln, § 660 UGB) | passt, schwacher Beleg für das UGB |
| OGH 6Ob295/98w | ebenso (§§ 664 ff HGB) | passt |
| OGH 8Ob16/85 | § 114 BinnSchG, neue Reise; nicht zum Seerecht | passt |
| OGH 2Ob230/12f | Schiffsgläubiger nur Binnenschifffahrt | passt |
| OGH 2Ob46/95 | Bergelohn = Fund, Geschäftsführung | passt |
| OGH 4Ob89/51 | Bergelohn nach § 403 ABGB | passt |
| OGH 1Ob21/18x | Vertragsklausel mit ‚Schiffspfandrecht‘ | passt |
| VfGH G63/79, G65/79, G3/80 | Überleitung Schiffspfandrechte in ausländischer Währung | passt |

VwGH: ‚Bergelohn‘, ‚Schiffsgläubiger‘, ‚Schiffspfandrecht‘ in Rechtssätzen und Texten je 0 Treffer. VfGH: nur die genannte Entscheidung zu ‚Schiffspfandrecht‘. OGH 3Ob739/53 war über die Geschäftszahl nicht abrufbar und ist nicht geprüft.

## Satz für Satz

In Ordnung: §§ 745, 746, 752, 753, 754, 756, 757, 758, 760, 765, 766, 768, 770, 772, 773, 776, 777, 778. Mit Befund: § 744 (3, 15), §§ 747, 748 (3), § 749 (3, 12), § 750 (3: Art 9 nur im Kopf), § 751 (4, 7), §§ 755, 759 (5), § 761 (8), §§ 762, 763 (14), § 764 (6), § 767 (1, 9, 11), § 769 (1, 9), § 771 (10), § 774 (2), § 775 (16).

## Eigene Mutanten

Keine (Vorgabe).

## Gegenprobe Offenes Recht

Nicht gemacht.

## Nicht geprüft

Kein Build, keine Mutation, kein Gate; die Aussagen zu Ergebnissen sind am Code von Hand nachvollzogen. Novelle BGBl. Nr. 174/1981, Überleitung des Behördennamens, Art 9 und 10 des Übereinkommens im Volltext, Beweise über die Allgemeinheit der Sätze nur an ihren Aussagen gelesen.

RIS-Schreibfehler (nur genannt): § 749 Abs 1 ‚je ein Viertel enthält‘ (wohl ‚erhält‘).

## Je Befund eine Zeile

1. K1 Ablösung nach Reiseende bekommt die letzte Reise.
2. K1 § 774: offene Widerlegung gibt keinen Betrag.
3. K1 Übereinkommensfall: still UGB.
4. K1 Art. XXX falsch wiedergegeben, widerspricht Paket 14.
5. K2 Bodmereipfandrecht gegen Dritte `offen`.
6. K2 Verkauf lässt Pfandrecht `offen` statt bestehen.
7. K2 Fehlerseite ohne § 761/§ 754 Z 4.
8. K2 Verordnung 1940: Anmeldung und Gerichtskosten fehlen.
9. K2 `none` mit drei Bedeutungen.
10. K2 Frachtverteilung ohne Reisefilter.
11. K2 Zweite Lesart zu § 767 Abs 3 fehlt.
12. K3 lose oder nachsprechende Funktionen und Sätze.
13. K3 fehlende Tests.
14. K3 `@key` §§ 762, 763 ohne Rechnung.
15. K4 Kopf § 744 Abs 3 widerspricht dem Code.
16. K4 Parametername § 775 Abs 2 verkehrt.
17. K4 Befunde ohne Aussage, interne Wörter.
18. K4 Art 8 ‚dieselben Umstände‘ zu glatt.

## Erledigung

Alle 18 Befunde am Normtext geprüft (RIS am 24. 12. 2026: Übereinkommen Art 3, 6 bis 9; BGBl. I Nr. 120/2005 Art. XXX; Verordnung 1940 Art 22 §§ 21, 29). Alle tragen.

1. `rangReise` prüft `abloest` zuerst; Test `beispiel_abloesung_nach_ende`.
2. `haftungNeueReiseCent`: `offen` wie `nein` (Forderung).
3. `Regime` an `festsetzungZulaessig`, `imLohnEnthalten`, `vertragsaenderung747` (mit Verheimlichung) und `anwendbar749`/`verteile749`; bei offenem Recht offen. `grundlageBetrag`, `stufe`, `herabsetzung748`, `lebensretter`, `mussLohnEntrichten` bleiben: Art 6, 8, 9 geben dort dasselbe.
4. Art. XXX Abs 2 im Wortlaut (Kopf und Fehlerseite, als ‚…‘, weil im RIS kein Dokument), eine Lesart wie beim Verfrachterpfandrecht (auch Verweise im UGB); für § 696 enthält das Änderungsgesetz keine entsprechende Bestimmung. Die Umschreibung im Modul zum Verfrachterpfandrecht (‚entsprechenden neuen Bestimmungen‘, ausdrücklich ‚sinngemäß‘) ist nicht angefasst.
5. `verfolgbarGegenDritten .ausVerbodmung = .ja`.
6. Neuer Fall `Veraeusserung.rechtsgeschaeftlich`: Pfandrecht bleibt, Aufgebot für den Erwerber.
7. Fehlerseite bleibt, neu geschrieben: Titel und `kurz` nennen, was gilt (§ 761 für Schiff und Fracht) und was fehlt (Klage-Regel und gutgläubiger Erwerber für die Güter).
8. Vorbehalt im Kopf der Rangordnung und bei `verteile`; keine Eingabe ‚angemeldet‘, weil der Nachrang an einen Widerspruch wegen mangelnder Deckung anknüpft und die Verteilung umgebaut werden müsste. Stand: `stand/SchiffsrechteV-10011241.json`.
9. `verteile` gibt `Verteilungsergebnis` (`verteilt`, `lesartOffen`, `angabeOffen`, `keineFassung`, `unzulaessig`).
10. `reederHaftungFracht` mit Reise der Fracht und deren Dienst- und Heuerverträgen; filtert mit `frachtpfandrecht`. `reederHaftung` bleibt für Kaufgeld und Vergütung.
11. Zweite Lesart als `Abs3Lesart`, neues Pflichtfeld `Forderung.vertragBisReise`.
12. § 749 Abs 5 wirkt auf `verteile749`; `anwendbar777Abs2`, `pfandrecht751` (jetzt `sicherungsrechte751`), `wortlaut_paare` und der doppelte Notfalltyp entfernt; § 777 Abs 2 als `@nicht-modelliert`. `paarweiseVor` und `vorNachWortlaut` bleiben als Gegenbeispiele zu den Lesarten.
13. Tests `beispiel_abloesung_nach_ende`, `beispiel_heuer_gegen_andere`, `reeder_fracht_beispiele` (§ 758 mit der Haftung).
14. Zwei Eingaben an `pfandrechtSchiff` mit Satz `pfandrecht_unabhaengig`.
15. bis 18. Kopf zu § 744 Abs 3, Parameter `demReederVomSchaedigerZuZahlen`, Befunde in Alltagssprache ohne Paketnummern, Vergleich mit Art 8 berichtigt.

Zu den Schnittstellen: Höchstbetrag und Regime aus §§ 740 bis 743 sind verbunden; `HavereiSicherheitDispache` (§§ 725, 731) nicht (bräuchte Zustellungs- und Fristangaben je Pfandrecht).

**Offen:** Die Verordnung von 1940 ist nicht gerechnet. Kein Gate, kein Vollbau, keine Linkprüfung der gebauten Webseite.

**Mutation** (`-j 1`, sieben Module): 454 gültige Mutanten, 403 getötet, 51 überlebt. Überlebende: vertauschte Argumente von `Wertung.und`/`oder`; Rang-Konstanten in Gruppen ohne Vergleichspartner (Nummer 1, Nummer 10 nach § 770, Fracht); `<` zu `≤` nach abgefangener Gleichheit; unerreichbare Zweige (`[]` in `verteile`, `headD` in `reederHaftungFracht`, gleiche Äste in `anDerFrachtBerechtigt`). Nicht gleichwertig, aber ohne Rechtsfolge: `paarweiseVor` und `vorNachWortlaut` sind nur noch durch die Existenzsätze `paarweise_nicht_transitiv` und `wortlaut_kreis` gebunden.
