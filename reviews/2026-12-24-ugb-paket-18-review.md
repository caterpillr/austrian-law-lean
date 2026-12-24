# Review UGB Paket 18: Seeversicherung (§§ 779 bis 814), Stand 4b67c6197

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

Gelesen wurden die sechs Module, die Paketstellen und der Paketbericht. Nichts gebaut, keine Mutanten, im Worktree nichts geändert. Beispiele sind von Hand aus dem Code nachgerechnet, nicht ausgeführt.

## Befunde

1. **Klasse 1, § 793 Abs 4** (`p793/abs4`; `UGB/SeeversicherungEntschaedigung.lean`, `ausPolice`): Bei Fracht ohne besondere Abrede kappt die Taxe die Entschädigung weiter, weil `wirksameSumme p.summeCent w` mit dem taxierten Wert `w` vor die Rechnung gesetzt wird. Beispiel: wahrer Wert 100 000, Taxe 80 000, Summe 100 000, Totalschaden 100 000, nicht bedungen: Ergebnis 80 000, beim Teilschaden 50 000 nur 40 000.
   Richtig: Die Taxe ist „in bezug auf einen von dem Versicherer zu ersetzenden Schaden nur maßgebend, wenn es besonders bedungen ist“; auch die Grenze nach § 786 muss dann mit `sw` gerechnet werden (100 000 bzw. 50 000), oder das Modell sagt `none`. Nebenbei gibt `ausPolice` bei offener Herabsetzung auch dann `none`, wenn die Taxe nach Abs 4 gar nicht zählt. Test fehlt (nur Taxe über dem Wert ist getestet).
2. **Klasse 1, § 788 Abs 1 mit § 786 Abs 3** (`p788/abs1`; `UGB/SeeversicherungDoppel.lean`, `herabgesetzteSumme`): Die Teilung läuft nach den rohen Summen, auch wenn eine davon den Versicherungswert übersteigt. Wert 100 000, Summen 150 000 und 50 000: Ergebnis 75 000 und 25 000; nach den Beträgen, die jedem nach § 787 obliegen (`betraegeNachVertrag`: 100 000 und 50 000), sind es 66 666,66 und 33 333,33.
   Richtig: jede Summe zuerst auf den Wert begrenzen (der Überschuss hat „keine rechtliche Geltung“). Grenztest ergänzen.
3. **Klasse 2, § 804 Abs 1** (`p804/abs1`; `eintrittCent`): Der Vorbehalt „unbeschadet der Vorschriften des § 775, Abs. 2, und des § 777, Abs. 2“ steht im Doc-Text, das Ergebnis ist aber auch dann eine feste Zahl, wenn Schiffsgläubiger an der Forderung gegen den Dritten berechtigt sind.
   Richtig: Eingabe ‚Vorrecht von Schiffsgläubigern‘ (Wertung); bei `.ja` oder `.offen` ist das Ergebnis `none`. Paket 17 modelliert die Surrogation schon (`trittAnDieStelle`, `anwendbar777Abs2`).
4. **Klasse 2, § 785 Abs 4 mit § 810** (`p785/abs4`; `UGB/SeeversicherungAbschluss.lean`, `unverbindlichAuchFuerRest`): Für `.ungueltig` (Abs 2: beide Teile wussten) fällt die Funktion auf `.nein`, obwohl Abs 4 den § 810 für den ganzen § 785 anordnet („im Falle der Versicherung mehrerer Gegenstände … die Vorschrift des § 810“). Für den Rest eines teils ungültigen Vertrags gibt das Modell keine Antwort.
   Richtig: `.ungueltig` wie die beiden Fälle der Unverbindlichkeit behandeln (oder `.offen`), mit Test.
5. **Klasse 2, § 787 Abs 3** (`p787/abs3`; `absicht787`): Ohne Absicht liefert die Funktion `nichtig = .nein` (und `ganzePraemie = .nein`), der Doc-Text sagt selbst „Ohne die Absicht sagt der Absatz nichts“.
   Richtig: `.offen`, oder den Ergebnistyp ausdrücklich als ‚nichtig nach Abs 3‘ benennen und den Doc-Satz anpassen.
6. **Klasse 2, § 788 Abs 3 und § 804 Abs 3** (`p788/abs3`, `p804/abs3`, `@nicht-modelliert`): Beide Gründe tragen nicht. Abs 3 gibt einen Anspruch („Dem Versicherer steht eine angemessene Ristornogebühr zu“), offen ist nur die Höhe. § 804 Abs 3 gibt Tatbestand und Folge („verantwortlich für jede Handlung, durch die er jene Rechte beeinträchtigt“), offen ist nur das Maß.
   Richtig: Anspruch bzw. Verantwortlichkeit als Wertung rechnen, Betrag offen lassen.
7. **Klasse 3, §§ 786, 787** (Sätze `nie_mehr_als_schaden_summe_wert`, `doppel_grenzen`): Name und Befund sagen ‚nie mehr‘, bewiesen sind einzelne Zahlen.
   Richtig: allgemeine Sätze (`obereCent ≤ schaden`, `≤ summe`, `≤ wert`; `gesamtCent ≤ schaden`).
8. **Klasse 3, § 792** (`unterversicherung_792`, `entschaedigung`): `teilschaden` ist unabhängig vom Schaden wählbar; getestet wird ein ‚Totalschaden‘ von 50 000 bei Wert 100 000 (Ergebnis 50 000 statt 40 000 beim Teilschaden).
   Richtig: Total- oder Teilschaden aus Schaden und Wert ableiten, oder den Widerspruch als `none` führen.
9. **Klasse 3, § 799 Abs 3 und § 795 Abs 2** (`p799/abs3`, `p795/abs2`; `UGB/SeeversicherungWert.lean`): `gueterwertCent` hat keine Taxe, Abs 3 wird also nicht gerechnet. `taxeUeberWertCent` setzt die vereinbarte andere Schätzgrundlage fest auf `none`, obwohl Abs 2 die ganze Vorschrift des Abs 1 auch auf die taxierte Police erstreckt.
   Richtig: für Güter den Vergleich Taxe gegen Wert bei Abladung rechnen (oder das `@key` begründet streichen); beim Schiff die Grundlage durchreichen.
10. **Klasse 3, § 811 Abs 2** (`folgen`): Ist offen, ob die Leistung bleibt (`rueckzuzahlenCent = none`), steht `zinsenAb` trotzdem fest auf dem Empfangstag, und `folgen_811` schreibt das fest.
    Richtig: auch `zinsenAb` offen, oder im Doc ‚Zinsbeginn, falls zurückzuzahlen ist‘.
11. **Klasse 3, § 801 Abs 2 Satz 2** (`mitversichertCent`): Ohne Taxe nimmt die Funktion einen ‚bestimmten Teil‘ an und rechnet ihn statt 10 %; die Bedingung „aber nicht bestimmt“ steht nur in Satz 1.
    Richtig: als Lesart ausweisen.
12. **Klasse 4, § 785 Abs 3 Satz 2** (`vollePraemieTrotzUnverbindlichkeit`): Für `.offen` kommt `some .offen` auch dort, wo der zweite Fall gar nicht möglich ist (Ereignis `schadenUnmoeglich`).
13. **Klasse 4, § 811a Abs 1** (`hoeherePraemie`): Satz 1 bleibt bei Kenntnis des Versicherers offen, Satz 2 fragt die Kenntnis nicht und sagt `.ja`; der Unterschied ist nicht begründet. Richtig: Lesart zu Satz 2 nennen.
14. **Klasse 4, § 779** (Modulkopf Abschluss): „Nicht Aufgezähltes bleibt offen“ stimmt nach § 779 allein; § 778 (Paket 17, `GueterRangSeeversicherung.versicherbar`) bejaht jedes in Geld schätzbare Interesse am Bestehen der Seegefahr. Richtig: nach dem Zusammenführen auf § 778 verweisen.
15. **Klasse 4, Befunde in den Modulköpfen**: knapp und für Laien schwer (‚Taxe‘, ‚eigene Rechnung‘, ‚Bewirken‘, ‚getragene Gefahr‘; ‚Ristornogebühr‘ und ‚Seeversicherung‘ werden nirgends erklärt). Je ein erklärender Halbsatz genügt.

## Wortvergleich (eigene Tabelle)

| Funktion | Stelle | Ergebnis |
| --- | --- | --- |
| `versicherbar` | §§ 779 Abs 1, 780 | stimmt (Befund 14) |
| `enthaelt` | § 779 Abs 2 | stimmt; reine Gleichheitsprüfung ohne eigenen Gehalt |
| `rechnung`, `fremdeVorschriften` | § 781 | stimmt |
| `einordnung783` | § 783 | stimmt |
| `police` | § 784 | stimmt |
| `wirkungBestimmt`, `moeglich`, `wirkung` | § 785 Abs 1 bis 3 | stimmt |
| `vollePraemieTrotzUnverbindlichkeit` | § 785 Abs 3 S 2 | stimmt, Befund 12 |
| `unverbindlichAuchFuerRest` | §§ 785 Abs 4, 810 | Abweichung, Befund 4 |
| `grund793`, `taxeNachHerabsetzung` | § 793 Abs 2 | stimmt (nur auf Verlangen, ‚übersteigt‘ streng; Betrag Eingabe) |
| `versicherungswert` | §§ 786 Abs 1, 793 Abs 1, 3 | stimmt |
| `schadenswert` | § 793 Abs 4 | stimmt für sich; in `ausPolice` Befund 1 |
| `wirksameSumme`, `ueberversicherungCent` | § 786 Abs 2, 3 | stimmt |
| `entschaedigung` | §§ 786, 792 | stimmt, Rundung als Spanne ausgewiesen; Befund 8 |
| `eintrittCent` | § 804 Abs 1 | Abweichung, Befund 3 |
| `anerkennungsurkunde` | § 804 Abs 2 | stimmt |
| `abzutretenCent`, `mussZuerstSchuldnerBelangen` | § 805 | stimmt |
| `summe`, `doppelversicherung`, `betraegeNachVertrag`, `gesamtCent`, `jeVersichererCent` | § 787 Abs 1 | stimmt |
| `anteile`, `ausgleichsanspruch` | § 787 Abs 2 | stimmt |
| `absicht787` | § 787 Abs 3 | Befund 5 |
| `herabsetzungsrecht`, `geminderePraemie`, `wirktAb` | § 788 Abs 1, 2, 4 | stimmt |
| `herabgesetzteSumme` | § 788 Abs 1 | Abweichung, Befund 2 |
| `mitteilungGeschuldet` | § 789 | stimmt; ‚unverzüglich‘ nur im Doc |
| `gesondertVersichert` | § 794 | stimmt |
| `schiffswert`, `taxeUeberWertCent` | § 795 | Befund 9 |
| `kostenMitversichert` | § 796 | stimmt |
| `ersatzOhneErsparnisCent` | § 800 | stimmt |
| `frachtSummeBisBruttoCent`, `frachtwertCent` | § 797 | stimmt |
| `versicherteFrachtCent`, `hinRueckCent` | § 798 | stimmt; die Voraussetzung ‚ohne Bestimmung der Aufteilung‘ ist keine Eingabe |
| `gueterwertCent` | § 799 | Abs 1, 2 stimmt; Abs 3 Befund 9 |
| `prozent`, `mitversichertCent` | § 801 | 10 % / 2 %, Bezugsgröße Taxe, sonst Güterwert: stimmt; Befund 11 |
| `taxeBeiSelbstaendigemGewinnCent` | § 802 | stimmt |
| `bodmereiVersicherbarCent` | § 803 Abs 1 | Summe stimmt; ‚für den Bodmereigläubiger‘ nur im Doc |
| `angenommeneGegenstaende`, `darfSichAufAnnahmeBerufen` | § 803 Abs 2 | stimmt |
| `kenntnisZaehlt`, `anzeigepflicht` | §§ 806, 807 | stimmt |
| `ruecktrittsgrund`, `ausgeschlossen`, `ruecktrittsrecht` | §§ 808, 809 | stimmt |
| `teilruecktritt` | § 810 | stimmt |
| `binnenEinerWoche`, `ruecktrittWirksam` | § 811 Abs 1, 2 S 1 | stimmt |
| `leistungBleibt` | § 811 Abs 3 | stimmt (Eintritt **und** Umfang) |
| `folgen` | § 811 Abs 2 S 2 | Befund 10 |
| `hoeherePraemie`, `praemienanspruchErloschen` | § 811a | stimmt, Befund 13 |
| `faelligkeit`, `schuldetPraemie` | § 812 | stimmt |
| `reiseVeraendert`, `andereReiseVorBeginn`, `veraendertNachBeginn` | § 813 | stimmt |
| `tatbestand814`, `menschlichkeit`, `befreitNach814` | § 814 | stimmt (fremder Hafen bei Z 3 als Lesart ausgewiesen) |

## Zusatzfragen

**1 (§§ 779 bis 784).** Nicht Genanntes: `offen` (Befund 14). `.heuerforderung` = nein (§ 780), `.heuerkosten` = ja (§ 796): kein Widerspruch. § 781: drei Arten, ohne Angabe eigene Rechnung; § 783 Abs 2 (Zweifel bei benanntem Dritten) geht über `einordnung783 .offen` = fremde Rechnung. Ein Vertrag nicht im Namen des Versicherten über dessen Interesse ist nach § 781 Abs 1 fremde Rechnung; `.eigene` → Vorschriften über fremde Rechnung `.nein` ist kein unzulässiger Umkehrschluss.

**2 (§ 785).** Selbst gebaute Tabelle (Versicherer / Versicherungsnehmer wusste):

| | nichts / nichts | ja / nein | nein / ja | ja / ja |
| --- | --- | --- | --- | --- |
| Schaden nicht mehr möglich | gültig (Abs 1) | unverbindlich für VN | gültig (Abs 1) | ungültig |
| Schaden eingetreten | gültig (Abs 1) | gültig (Abs 1) | unverbindlich für Versicherer | ungültig |

Sie deckt sich mit `wirkungBestimmt`. Die Lesart trägt: Abs 1 sagt ohne Bedingung, der Sachverhalt habe „keinen Einfluß“; Abs 2 („jedoch“) und Abs 3 sind die Ausnahmen. `offen` wäre hier falsch. Prämie: volle nur im zweiten Fall, sonst `none`: stimmt. Vertreter: über `kenntnisZaehlt` richtig; Rest nach § 810: Befund 4.

**3 (§§ 786, 792, 793).** Wert 100 000: (a) Summe 60 000, Teilschaden 30 000 → 18 000; (b) Summe 60 000, Totalschaden → 60 000; (c) Summe 120 000, Teilschaden 30 000 → 30 000; (d) Summe 120 000, Totalschaden → 100 000; (e) Summe 100 000, Teil 30 000 → 30 000, total → 100 000; (f) Taxe 120 000 auf 100 000 herabgesetzt, Summe 90 000, Teil 50 000 → 45 000. § 792 nennt nur den teilweisen Schaden; das Modell gibt beim Totalschaden die wirksame Summe und stützt sich offen auf § 840 Abs 1. Taxe: Herabsetzung nur auf Verlangen und mit Grund, danach zählt der herabgesetzte Betrag, ohne Betrag `none`; vorläufig taxiert = offen. Fracht-Taxe: Befund 1. Rundung ausgewiesen. Allgemeine Aussagen: Befund 7.

**4 (§§ 787 bis 789).** Gesamtschuld und Ausgleich stimmen. Beispiel: Wert 100 000, Summen 80 000 / 60 000 / 10 000, Teilschaden 60 000: je Vertrag 48 000 / 36 000 / 6 000, Anspruch 60 000, Anteile 32 000 / 24 000 / 4 000. Keiner trägt mehr, als er schuldet (allgemein, weil Anspruch ≤ Summe der Beträge). Ausländisches Recht und Absicht: stimmt bis auf Befund 5. § 788: Der Text stellt auf den „Betrag des Anteils“ ab, „den der Versicherer im Verhältnisse zu dem anderen Versicherer zu tragen hat“; von einem durch eine frühere Versicherung nicht gedeckten Betrag steht darin nichts. Die Lesart (Anteil beim Totalschaden) ist daher vertretbar und ausgewiesen, aber mit den rohen Summen falsch gerechnet (Befund 2). Verlangt werden kann von jedem Versicherer, früher oder später; die Sonderregel für die laufende Gefahr trifft nur den ersten (`wirktAb`: stimmt). Unverzüglich: Eingabe. Abs 1 und Abs 2 des § 787 sind sauber getrennt.

**5 (§§ 794 bis 803).** Schiff: Gefahrbeginn, andere Grundlage geht vor. Güter: Ort und Zeit der Abladung, Kosten bis an Bord samt Versicherung, Fracht und Reisekosten nur bei Vereinbarung. § 798: Hälfte je Reise, ungerader Cent als Spanne. § 800: Abzug des Ersparten. § 801: zehn bzw. zwei Prozent **der Taxe**, ohne Taxe **des Güterwerts** nach § 799: stimmt. § 802, § 803: Vermutungen und Beschränkung auf den Versicherer stimmen. Offen: Befunde 9, 11.

**6 (§§ 804, 805, Spannung).** Vorbehalt im Doc-Text ja, Ergebnis nicht `offen` (Befund 3). OGH 6 Ob 590/88 vom 30. November 1989 im Volltext gelesen: Die Klage eines Seetransportversicherers gegen einen Frachtführer (Donau-See) stützte sich auf § 19 AÖS. Das Gericht sagt: »Auf einen gesetzlichen Forderungsübergang kann sich die Klägerin nicht stützen.« Und: »Das Handelsgesetzbuch enthält in seinem Vierten Buch im Zehnten Abschnitt (§§ 778 ff) keine dem § 67 VersVG entsprechende Regelung eines gesetzlichen Forderungsüberganges.« Das Zitat im Modul ist genau. Der Satz ist tragend (er schließt den ersten Klagegrund aus, erst dann folgt die Prüfung der Abtretung). Er betrifft österreichisches Recht und eine Seeversicherung, nicht fremdes Recht und nicht bloß den Landtransport; § 804 nennt die Entscheidung nicht. Die Spannung besteht und ist richtig beschrieben, Art gültig. Die Einordnung in RS0081844 (§ 17 Abs 4 AÖS 1975, Vorwegabtretung) passt.

**7 (§§ 806 bis 811b).**

| Weg | Voraussetzung | Ausschluss | Folge |
| --- | --- | --- | --- |
| unterblieben (§ 808 Abs 1 S 1) | erheblich und Kenntnis zählt: VN; Vertreter, wenn er handelt; bei fremder Rechnung Versicherter (außer zu spät, Abs 2, oder ohne Auftrag und Wissen mit Anzeige, Abs 3) und Zwischenbeauftragter (außer zu spät) | Versicherer kannte den Umstand; ohne Verschulden | Rücktritt |
| arglistig entzogen (S 2) | erheblich und Entziehen | wie oben | Rücktritt |
| unrichtig (§ 809) | erheblich und unrichtig | Unrichtigkeit bekannt; ohne Verschulden | Rücktritt |
| Teil der Gegenstände (§ 810) | Recht am Teil | Rest nur, wenn allein nicht gleich geschlossen | Teil- oder Vollrücktritt |

Das Modell folgt dem. Nicht angezeigt ohne Verschulden: kein Rücktritt, höhere Prämie nach § 811a, wenn angemessen. Wochenfrist: Beginn mit Kenntnis des Versicherers, Ende am gleichen Wochentag, Verschiebung bei Samstag, Sonn- und Feiertag, Karfreitag offen; Erklärung nur gegenüber dem Versicherungsnehmer. § 811 Abs 3: beide Einflüsse verneint. § 811a: beide Fälle vorhanden (Befund 13); Abs 2 stimmt.

**8 (§§ 812 bis 814).** Fälligkeit stimmt. Vor Gefahrbeginn: Schiff und Fracht frei; andere Gegenstände frei bei Bewirken, sonst `nichtAusgeschlossen` (im Kopf erklärt, vertretbar). Nach Beginn: keine Haftung für spätere Unfälle, Ausnahmen richtig verknüpft. § 813 Abs 3 gilt für beide Absätze: stimmt. § 814: nur spätere Unfälle; Z 1 kein möglicher Einfluss; Z 2 Notfall nach Gefahrbeginn, nicht aus nicht getragener Gefahr; Z 3 nur Abweichung (und fremder Hafen).

**9 (Geltung, Vergleich).** § 186 VersVG am gespeicherten RIS-Text: „Die Vorschriften dieses Bundesgesetzes sind auf die Seeversicherung und auf die Rückversicherung nicht anzuwenden.“ Also ganz ausgenommen. Die Unterschiede zu §§ 20 (ein Monat), 21 (teilweise Leistung), 56 (kein Teilschaden-Vorbehalt) und 59 VersVG (‚aus anderen Gründen‘) stimmen am Text. §§ 782, 790, 791: laut RIS „Aufgehoben durch dRGBl. I S 307/1908“: stimmt. § 793: Vorfassung unterscheidet sich nur in ‚kaufmännischer‘/‚unternehmerischer‘: stimmt. Laienverständlichkeit: Befund 15.

**10 (Rechenprobe).** Abschluss: Schaden eingetreten, nur der Vertreter wusste → unverbindlich für den Versicherer, volle Prämie. Entschädigung: Fall (a) oben. Doppel: Summen 80 000 / 60 000 auf 100 000 → 57 142,85 / 42 857,14. Wert: Taxe 100 000, Gewinn mitversichert → 10 000. Anzeige: Kenntnis Samstag 6. Juni 2026, Frist bis Montag 15. Juni. Prämie/Gefahr: bewirkte Änderung, Notfall aus getragener Gefahr → haftet.

**11 (nicht modelliert).** p788/abs3 und p804/abs3 tragen nicht (Befund 6). p811b/t1 (Vorbehalt der Anfechtung) trägt. Die übrigen Punkte (Schätzung, Erheblichkeit, Ungebühr als Eingaben) tragen; die Vorbehalte des § 804 siehe Befund 3.

**12.** Umkehrschluss: Befund 5. `herabsetzungsrecht` = nein bei Kenntnis und `kostenMitversichert` = nein ohne Abrede sind durch die Bedingung bzw. ‚nur dann‘ gedeckt. Keine störenden toten Parameter. Ohne nennenswerten Gehalt: `enthaelt`, `prozent`, `bodmereiVersicherbarCent`.

**13 (@key).** Nicht wirklich gerechnet: `p799/abs3` (Befund 9). Schwach: `p803/abs1` (Gläubiger fehlt), `p786/abs1` (reicht den Wert durch). Sonst wird an der Stelle gerechnet.

**14 (Rechtsprechung).** Einordnungen von Rechtssätzen: RS0081844 passt (einzige). Die Verwendung von OGH 6 Ob 590/88 unter ‚Spannungen‘ passt. OGH 1 Ob 517/52 vom 2. Juli 1952 (Volltext) betrifft die Beratungspflicht eines Spediteurs und erwähnt §§ 778 ff HGB nur als anwendbares Recht neben den ADS: ändert nichts. Suche nachgeholt: VwGH und VfGH zu ‚Seeversicherung‘ 0 Treffer; ‚Transportversicherung‘ VwGH 12, VfGH 2. Nach Fundstellen durchsucht (nicht ganz gelesen): sieben VwGH-Texte und VfGH V 75/2019 u.a. vom 3. März 2021; keiner berührt §§ 779 ff. Die übrigen fünf VwGH-Texte und der zweite VfGH-Text sind nicht abgerufen. Kein Ergebnis ändert sich.

Der Kopfsatz ‚selten angewendet, so in OGH …‘ ist von den früheren Seehandelspaketen übernommen; die drei Entscheidungen wurden hier nicht nachgelesen.

**15 (Widersprüche).** Keine widersprechende Lesart in den Modulen auf main gefunden (Suche nach ‚Seeversicherung‘ und § 186 VersVG, kein Durchlesen der Seehandelsmodule). Schnittstellen zu Paket 17: `versicherbar` gibt es dort für § 778 ein zweites Mal (anderer Namensraum, Befund 14); § 775 Abs 2 und § 777 Abs 2 sind dort gerechnet (Befund 3). VersVG-Module: wegen § 186 ohne Berührung. Fristende: `Regel.zivilrecht` wie sonst.

## Werkzeuge

* `stellen.py --streng`: 76/76 Absätze, 92/92 Sätze, 0 Fehler, 0 Warnungen.
* `hinweise.py`: 0 Fehler, 1 Hinweis (`rechnung_781`, Umkehrschluss): unbegründet, das `.nein` betrifft die eigene Rechnung.
* `zitate_gate.py`: 1514 Fehlzitate, Bestand 1581 (kein Anstieg; 246 Dateien offline übersprungen).
* `kernlogik.py`: 0 harte Verstöße; die 2 Warnungen betreffen andere Module.
* `doppelte-saetze.py`, `spannung-namen.py`: ohne Ausgabe.
* Fehlende Grenztests: Befunde 1, 2, 4; außerdem Frist mit Erklärung am Kenntnistag.
* Mutation: nicht nachgeprüft (Zahlen nur aus dem Paketbericht).
* RIS-Schreibfehler: § 811a Abs 1 „versetzt“ (im RIS selbst als ‚richtig: verletzt‘ angemerkt).

## Nicht geprüft

Kein Build, kein Gate; die Sätze wurden nicht ausgeführt. Offenes Recht nicht verglichen. 7 Ob 44/83 und 7 Ob 6/05s nicht gelesen.

## Zahl je Klasse

Klasse 1: 2 (Befunde 1, 2). Klasse 2: 4 (3 bis 6). Klasse 3: 5 (7 bis 11). Klasse 4: 4 (12 bis 15).

**Urteil: nach kleinem Fix.** Befunde 1 bis 5 vor dem Merge beheben; alle sind örtlich begrenzt.

## Erledigung

Alle 15 Befunde wurden am Normtext geprüft (§§ 775, 777, 778, 787, 788, 793, 804 neu aus dem RIS, die übrigen an den Paketstellen); alle tragen. Die Befundzeilen oben beschreiben den Stand 4b67c6197.

1. § 793 Abs 4: `ausPolice` rechnet Fracht ohne Abrede ganz mit dem wahren Wert, auch die Grenze nach § 786 und das Verhältnis nach § 792; eine offene Herabsetzung stört dort nicht (`fracht_ohne_abrede_793`, Taxe unter und über dem Wert, Teil- und Totalschaden). Dass für die Gültigkeit der Summe die Taxe zählen könnte, steht als Lesart im Kopf.
2. § 788 Abs 1: `herabgesetzteSumme` begrenzt jede Summe zuerst mit `wirksameSumme` (`herabsetzung_ueberversichert_788`, mit Grenzfällen).
3. § 804 Abs 1: `eintrittCent` hat die Wertung `vorrechtSchiffsglaeubiger`; bei ‚ja‘ oder ‚offen‘ kein Betrag, der Eintritt selbst findet nach dem Doc-Text trotzdem statt.
4. § 785 Abs 4: `unverbindlichAuchFuerRest` fragt auch beim ungültigen Vertrag nach § 810 (`rest_785`).
5. § 787 Abs 3: Ohne Absicht sind `nichtig` und `ganzePraemie` ‚offen‘.
6. §§ 788 Abs 3, 804 Abs 3: neu `ristornogebuehrSteht` (knüpft an `herabsetzungsrecht` und das Verlangen an, Höhe offen) und `verantwortlich804` (knüpft an die Erfüllung an, Maß offen).
7. Allgemeine Sätze: `nie_mehr_als_schaden_summe_wert` (auch aufgerundet, für alle Zahlen), `gesamt_hoechstens_schaden_787`, `ausgleich_hoechstens_eigener_betrag_787`.
8. § 792: Der Schalter `teilschaden` ist entfallen; die Verhältnisrechnung ergibt ab Schaden gleich Wert von selbst die wirksame Summe.
9. §§ 795 Abs 2, 799 Abs 3: gemeinsame Funktion `taxeUeberWertCent` auf dem Ergebnis von `schiffswert` bzw. `gueterwertCent`, jeweils mit der vereinbarten anderen Grundlage (`schiff_794_795`, `gueter_799`).
10. § 811 Abs 2: `zinsenAb` nur, wenn etwas zurückzuzahlen ist, sonst ‚none‘.
11. § 801 Abs 2: Der bestimmte Teil ohne Taxe ist als Lesart ausgewiesen.
12. § 785 Abs 3 Satz 2: `vollePraemieTrotzUnverbindlichkeit` fragt das Ereignis; bei nicht mehr möglichem Schaden ‚none‘.
13. § 811a Abs 1 Satz 2: Lesart im Doc-Text und im Kopf.
14. § 778: im Kopf zitiert und in `stand/` eingetragen; `versicherbar` nimmt für nicht Aufgezähltes das geldwerte Interesse als Eingabe und bleibt nur ohne festgestelltes Interesse ‚offen‘.
15. Befunde in allen sechs Köpfen neu in Alltagssprache mit erklärten Fachwörtern; Paketnummern entfernt.

Außerdem: `enthaelt` und `bodmereiVersicherbarCent` gestrichen, `prozent` in `mitversichertCent` gezogen; `p779/abs2`, `p786/abs1` und `p803/abs1` mit Grund als nicht modelliert; Frist-Test mit Erklärung am Tag der Kenntnis.

**Mutation:** 319 gültige Mutanten, 295 getötet, 24 überlebt, alle gleichwertig (Tabelle im Paketbericht).

**Offen:** Höhe der Ristornogebühr, Maß der Verantwortlichkeit nach § 804 Abs 3, Rang der Schiffsgläubiger (§§ 775 Abs 2, 777 Abs 2, Sache der Module zu den Schiffsgläubigern, nicht importiert). Kein Gate, kein Vollbau.
