# Review UGB Paket 14: §§ 621 bis 654 (Commit bb5e5d935)

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

Urteil: **nach kleinem Fix**. Befund 1 (Fehlerseite) vor der Veröffentlichung klären.

## Befunde

1. **Klasse 1, § 623 Abs 3** (`p623/abs3`; `site/fehler/ugb-623-abs-3-verweis-366.md`; `ZeitfrachtPfandrechtVerfrachter.lean`, Spannungen und `gutglaubensGleichstellung`). Seite, Modulkopf und Doc sagen, ob der Verweis § 367 erfasst, ‚sagt kein Text‘. Es gibt aber Art. XXX Abs 2 des Handelsrechts-Änderungsgesetzes (BGBl. I Nr. 120/2005): „Soweit in anderen Bundesgesetzen und Verordnungen auf Bestimmungen verwiesen ist, die durch dieses Bundesgesetz geändert oder aufgehoben werden, erhält die Verweisung ihren Inhalt aus den entsprechenden Bestimmungen dieses Bundesgesetzes einschließlich der Übergangsvorschriften.“ Gegenüber diesem Änderungsgesetz ist das UGB nach meiner Lesart ein ‚anderes Bundesgesetz‘. Das Gegenargument: Das UGB ist das geänderte Gesetz selbst. §§ 906 und 907 UGB enthalten keine Verweisregel. Richtig wäre: Der Verweis erhält seinen Inhalt aus § 367. Modell ab 2007 `ja` (Lesart im Kopf benannt). Die Fehlerseite entfällt, oder sie wird zum bloßen Redaktionsrest, der Art. XXX Abs 2 nennt.
2. **Klasse 2, § 654 Abs 2** (`p654/abs2`, `befolgenVerboten654`). Es gibt keine Eingabe dafür, wer verlangt und ob das Schiff den Bestimmungshafen erreicht hat. Für einen Inhaber am Bestimmungsort mit nur einer Ausfertigung ergibt `befolgenVerboten654 .ja .nein = .ja`, entgegen § 648 Abs 2. Richtig wäre: Anlass als Eingabe (Ablader-Anweisung oder Inhaber vor dem Bestimmungshafen), sonst `offen`.
3. **Klasse 2, § 641 Abs 1 Z 2** (`frachtNach636`). Die Funktion kennt den Vertragsgegenstand nicht und gibt bei `.ruecktritt` auch beim Teil-, Raum- oder Stückgutvertrag die halbe Fracht, obwohl das Rücktrittsrecht dort „nicht ausgeübt werden“ kann. Richtig wäre: Parameter `Vertragsgegenstand`, dort kein Wert.
4. **Klasse 2, § 634 Abs 2** (`ruecktrittNachWartefrist`). Gewartet wird „auf die Beseitigung des Hindernisses“. Die Funktion sagt nach Fristablauf `ja`, auch wenn das Hindernis weggefallen ist. Richtig wäre: Eingabe ‚Hindernis besteht noch‘.
5. **Klasse 2, § 637 Abs 1 Satz 1** (`aufenthaltOhneEinfluss637`). Die Voraussetzung „durch Naturereignisse oder andere Zufälle“ fehlt als Eingabe. `.nein .nein` ergibt `ja` für jeden Aufenthalt, auch für einen verschuldeten.
6. **Klasse 2, § 634 Abs 1 mit § 629 Abs 1 Z 1 Satz 2** (`schicksalGanz`). Nach dem Antritt ergibt ein unerhebliches Hindernis hart `keinRuecktritt`. Das ist eine Lesart: § 634 nennt Satz 2 nicht und hat eine eigene Wartefrist. Am Ergebnis ist sie nicht erkennbar, nur im Modulkopf. Richtig wäre: `offen`, solange der Aufrufer die Lesart nicht annimmt.
7. **Klasse 2, § 632 Abs 1 Satz 2** (`p632/abs1/satz2`). Gerechnet werden nur die Mittel. Die Hauptfolge fehlt: „berechtigt und verpflichtet“, Weiterbeförderung, Auflagerung oder Verkauf je nach Umständen, bei Dringlichkeit ohne vorherige Anfrage.
8. **Klasse 2, § 636a** (`verfrachterHaftetFuerAbweichung`). Gerechnet wird nur die Haftung (‚insbesondere‘). Die Hauptfolge „hat auf die Rechte und Pflichten der Parteien keinen Einfluß“ fehlt als Ergebnis; der Befund im Kopf behauptet sie.
9. **Klasse 3, § 648 Abs 1, § 650, § 623 Abs 4** (`legitimation_648`, `uebergabe_650`, `adressat_623`). Die Stellen sind nur durch Sätze abgedeckt, die Beispiele fremder Module wiederholen. Deren Parameter heißen Ladeschein und Frachtführer. Ein Mutant im Paket kann sie nicht brechen. Richtig wären eigene dünne Definitionen mit den Wörtern des Seerechts (Konnossement; Schiffer oder Vertreter des Verfrachters).
10. **Klasse 4, §§ 633, 630** (`Folge`, Befund in `FrachtvertragZufall`). `endetOhneFracht` und ‚bei Güterverlust ohne Fracht‘ lassen „sofern nicht im § 618 das Gegenteil bestimmt ist“ weg; `frachtBeiVerlustNachAntritt633` sagt dort `ja`. `endetMitDistanzfracht` gilt nur, „soweit Güter geborgen oder gerettet werden“. Vorbehalt in Doc und Befund nennen.
11. **Klasse 4, § 623 Abs 3** (`gutglaubensGleichstellung`, Parameter `tag`). Offen bleibt, welcher Tag gemeint ist. Nach § 907 Abs 18 UGB gelten die geänderten Bestimmungen des Vierten Buches für nach dem 31. Dezember 2006 abgeschlossene Rechtsgeschäfte. Gemeint sein sollte der Tag des Vertragsabschlusses.
12. **Klasse 4, § 634 Abs 3** (`ruecktrittNachWartefrist`). Der Parameter `kunde` muss der Fristbeginn sein (bei Kunde auf See der erste Hafen danach). Umbenennen.
13. **Klasse 4, `@nicht-modelliert` p634/abs7** (und ähnlich p632/abs1/satz1). ‚Keine eigene Rechtsfolge‘ trifft nicht: Abs 7 sagt „verpflichtet“. Der tragfähige Grund ist, dass die Pflicht in `SchifferLadungVerbodmung` (§§ 535 bis 537) und in § 632 modelliert ist. Ebenso hat `zurueckgelegteEntfernung634` keine Eingabe ‚zurückgekehrt‘ (§ 634 Abs 6); im Doc als Voraussetzung des Aufrufers nennen.

Zahl je Klasse: **1: 1, 2: 7, 3: 1, 4: 4.**

## Wortvergleich

| Funktion | Stelle | stimmt / Abweichung |
|---|---|---|
| nebenforderungAusgeschlossen | § 621 Abs 1 | stimmt |
| kostentraegerSchifffahrt | § 621 Abs 2, 3 | stimmt |
| beginnNachAnzeige, zeitfrachtBeginn | § 622 Abs 1, 2 | stimmt; andere Abrede `none` (Lesart zu ‚in allen Fällen‘, ausgewiesen) |
| zeitfrachtTage | § 622 Abs 3, § 637 Abs 2, § 638 Satz 2 | stimmt; zwei Zähler, Überschneidung nur als Annahme im Kopf |
| zeitfrachtFuerZwischenzeit | § 622 Abs 4 | stimmt |
| forderungGesichert | § 623 Abs 1, § 614 | stimmt |
| pfandrechtVorAblieferung | § 623 Abs 2 | stimmt |
| dreissigTageEnde, pfandrechtNachAblieferung | § 623 Abs 2 | stimmt (Beendigung, gerichtlich, Besitz) |
| gutglaubensGleichstellung | § 623 Abs 3 | Befunde 1, 11 |
| auslieferungBeiStreit, erhebungHinterlegterSumme | § 624 | stimmt |
| rueckgriffCent | §§ 625 bis 627 Abs 1 | stimmt |
| vorschriftGiltFuerBefrachter | § 627 Abs 2 | stimmt |
| schicksal | §§ 628 bis 636, 641 | Befunde 6, 10; sonst stimmt |
| bleibtTrotzVerlust628 | § 628 Abs 2 Satz 1 | stimmt (nicht mit `schicksal` verknüpft) |
| lastDerErsatzabladungCent | § 628 Abs 2 Satz 2, § 636 Abs 1 Satz 2 | stimmt für die Kosten; ‚ohne Verzug‘ und ‚kürzester Frist‘ nicht gerechnet |
| ersatzgueterZulaessig636 | § 636 Abs 1 | stimmt; `speziell` `offen` vertretbar |
| frachtNach636 | § 636 Abs 1, 2 | Befund 3 |
| herausnahmeGeboten636 | § 636 Abs 2 Satz 2 | stimmt |
| frachtBeiVerlustNachAntritt633 | § 633 | stimmt |
| wartefristMonate, fristbeginn634, ausladehafen634 | § 634 Abs 2 bis 4 | stimmt |
| ruecktrittNachWartefrist | § 634 Abs 2 | Befunde 4, 12 |
| distanzfrachtCent | § 630 Abs 1 Satz 2, Abs 2 | stimmt, keine Formel erfunden |
| zurueckgelegteEntfernung634 | § 634 Abs 6 | stimmt; Befund 13 |
| mittelbeschaffung632 | § 632 Abs 1 Satz 2 | Mittel stimmen; Befund 7 |
| nichtZurAusantwortungVerpflichtet632, reederHaftetMit632 | § 632 Abs 2, 3 | stimmt |
| vorschriftenGelten640, reiseAngetreten640 | § 640 | stimmt |
| zureiseEntschaedigung640 | § 640 Abs 1 Satz 3 | stimmt, wenn eine Zureise vorliegt (keine Eingabe dafür) |
| aufenthaltskosten635 | § 635 | stimmt |
| loeschkostenTraeger639 | § 639 | stimmt |
| verfrachterHaftetFuerAbweichung | § 636a | Befund 8 |
| aufenthaltOhneEinfluss637 | § 637 Abs 1 Satz 1 | Befund 5 |
| zwischenloeschungBefugt637, folgenDerZwischenloeschung637 | § 637 Abs 1 Satz 2 bis 4, § 641 Z 3 | stimmt; die Folgenfunktion reicht die Eingaben durch |
| ruecknahmeBeiAusbesserung638 | § 638, § 641 Z 4 | stimmt |
| bordkonnossementGeschuldet bis stehtBordkonnossementGleich | § 642 | stimmt; ‚so vielen Ausfertigungen, als der Ablader verlangt‘ nicht gerechnet |
| angaben643, fehlendeAngaben643 | § 643 | stimmt, reine Liste ohne erfundene Folge |
| folge644 | § 644 | stimmt (Lesart zu Satz 2 ausgewiesen) |
| angabeAufzunehmen645, wiedergabeMitZusatz646 | §§ 645, 646 | stimmt |
| orderklauselGeschuldet, orderBedeutet, alsEmpfaengerMoeglich | § 647 | stimmt |
| verhaltenBeiMeldung, urkundeUndKostenhaftung649 | §§ 648 Abs 2, 649 | stimmt |
| auslieferungVerweigerbar653 | § 653 | stimmt |
| sperreNachAuslieferung651 | § 651 | stimmt |
| massgeblicherTag652, vorrangNach652 | § 652 | stimmt |
| befolgenVerboten654 | § 654 Abs 1, 2 | Befund 2 |
| verfrachterBleibtVerpflichtet654, herausgabeOhneAusfertigung654 | § 654 Abs 3, 4 | stimmt |

## Zusatzfragen

**1. Tabelle zu `schicksal`** (aus dem Text gebildet, jede Zelle verglichen):

| Zeitpunkt, Umfang | Schiff verloren | Güter speziell | Güter nicht speziell | hohe Hand | Krieg |
|---|---|---|---|---|---|
| vor Antritt, ganz | außer Kraft | außer Kraft | an Bord oder übernommen: außer Kraft, mit Ersatz unverändert; sonst nicht geregelt | ganzes Schiff: Rücktritt nur bei nicht unerheblichem Hindernis; sonst sogleich (§ 641 Z 1) | Rücktritt, wenn unfrei |
| nach Antritt, ganz | endet, Distanzfracht soweit gerettet | endet ohne Fracht, Vorbehalt § 618 | wie speziell | ganzes Schiff: Rücktritt nach Wartefrist; sonst sogleich | Rücktritt ohne Wartefrist |
| vor Antritt, Teil | nicht geregelt | ganzes Schiff: Ersatz oder halbe Fracht; sonst nur Ersatz | ebenso, wenn an Bord oder übernommen | ebenso, wenn die ganze Ladung berechtigt hätte | ebenso |
| nach Antritt, Teil | nicht geregelt | §§ 617, 618 | §§ 617, 618 | volle Fracht | volle Fracht |

Die Funktion entspricht dem bis auf die Befunde 6 und 10. ‚Insbesondere‘ in § 628 Z 1: Der Verlust ist Eingabe, richtig. Z 2 gegen Z 3 richtig getrennt. § 629 ‚nur dann‘ trägt `keinRuecktritt` vor Antritt. Bei Krieg `.nein` steht kein ‚nur‘; § 637 Abs 1 Satz 1 stützt das Ergebnis jedoch weitgehend. § 636 ‚nur befugt, entweder … oder‘ und Satz 3 richtig. Abs 2 nach Antritt: § 636 Abs 3 ordnet ebenfalls volle Fracht an. § 641 Z 1 und Z 2 samt Stückgut richtig in `schicksal`, nicht in `frachtNach636` (Befund 3).

**2. Erheblichkeit nach Antritt:** Der Wortlaut trägt sie nur mittelbar (§ 634 Abs 1 verweist auf die ‚Zufälle‘, Satz 2 ist eine Bedingung des Rücktritts). Am Ergebnis nicht erkennbar: Befund 6.

**3. Wartefrist von Hand:** Kunde 10. 1. 2026: Europa letzter Wartetag 10. 4., Rücktritt ab 11. 4.; außereuropäisch ab 11. 6. Monatsende: 30. 11. 2026 + 3 = 28. 2. 2027, ab 1. 3.; 31. 1. 2026 + 3 = 30. 4., ab 1. 5.; 31. 3. 2026 + 5 = 31. 8., ab 1. 9. Beginn nach Abs 3 richtig; siehe Befunde 4 und 12.

**4. Zeitfracht:** Anzeige 5. 3. ergibt 6. 3. Ballast ohne Anzeige am Vortag, Antritt 10. 3., ergibt 10. 3. (Anzeige am 9. 3. ebenfalls 10. 3.). Liegegeld bedungen: 10. 3. Abzug: 10. bis 19. 3. sind 10 Tage, minus 3 und 2 sind 5. Überschneidende Abzüge würden doppelt zählen; die Annahme verlangt verschiedene Tage. Grenztage: gleicher Tag 1, Löschung vor Beginn kein Wert. `none` bei anderer Abrede ist vertretbar.

**5. §§ 623, 624:** Beide Voraussetzungen und ‚Beendigung der Ablieferung‘ richtig. 2. 3. 2026 + 30 = 1. 4.; 17. 4. + 30 = 17. 5. (Sonntag), rückt auf 18. 5. Vor der Ablieferung genügt Zurückbehaltung oder Hinterlegung. § 624 richtig.

**6. `rueckgriffCent`:** Ausgeliefert: Minimum aus Bereicherung und Forderung, ohne Angabe kein Betrag. Pfandverkauf: Ausfall aus dem Frachtvertrag. Nichtabnahme: voll. Überschneidung: Forderung minus Erlös, deckt beide Vorschriften. In Ordnung.

**7. Distanzfracht:** Keine Formel erfunden, Deckel und Spanne richtig. § 634 Abs 6 siehe Befund 13.

**8. §§ 632, 635 bis 639, 641 Z 3, 4:** Kostenträger richtig, Sicherheitsleistung und Genehmigung richtig, ‚gerechtfertigterweise‘ als Wertung richtig. ‚Unbeschadet‘ (§ 622 Abs 4) und ‚jedenfalls‘ (§ 636 Abs 2) richtig. Befunde 5, 7, 8.

**9. §§ 642 bis 654:** Übernahme- und Bordkonnossement, § 644 (fehlend gegen unrichtig), § 645 Abs 2 und § 646 stimmen. Mehrere Ausfertigungen: mehrere Meldungen führen zur Hinterlegung (§ 649), unter ihnen entscheidet der Rang (§ 652, Absendung), nach Auslieferung sperrt § 651. Das passt zusammen. § 654 siehe Befund 2. Kein Widerspruch zu Ladeschein und dessen Übergabewirkung; zur Abdeckung Befund 9.

**9a. Fehlerseite:** §§ 366 (alt, `NOR12021796`) und 367 (`NOR40069973`) selbst abgerufen, die Zitate stimmen. § 906 Abs 14 bestätigt das Außerkrafttreten. §§ 906 und 907 enthalten keine Verweisregel; Art. XXX Abs 2 des Änderungsgesetzes schon (Befund 1). Die RIS-Seite zu § 623 zeigt keine Anmerkung. Der Text ist für Laien kurz genug. Die alte Fassung in `stand/` als `historisch` oder als eigener Eintrag mit `ausser_kraft` ist technisch möglich, aber nicht nötig.

**10. Rechenproben:** Zeitfracht 6. bis 19. 3. = 14 Tage, minus 3 = 11. Rückgriff: Erlös 300 bei Forderung 900 ergibt 600. Schicksal: Blockade von unerheblicher Dauer, Stückgut: Rücktritt; ganzes Schiff: keiner. Distanzfracht 1000, Anteil 1/3: 333 bis 334, bei gerettetem Wert 300: 300. § 639 nach Schiffsverlust: Ausladung Verfrachter, Rest Befrachter. § 645: nicht lesbare Merkzeichen nicht aufzunehmen, Gewicht schon. § 652: Absendung 1. 3. geht Übergabe 2. 3. vor.

**11. Nicht modellierte Stellen:** p629/abs2, p641/abs2 (Unberührtheit) und p631/t1 (kein Maßstab mit Formel) tragen. p632/abs1/satz1 und p634/abs7: Befund 13. In den drei Konnossement- und Rückgriffsmodulen gibt es keine. Aus den ausgelassenen Stellen folgt keine Frist.

**12.** Siehe Befunde 2 bis 8. Keine toten Parameter gefunden. `Bool` nur für Tatsachen. `folgenDerZwischenloeschung637`, `herausnahmeGeboten636`, `abladerSchuldetAbschrift` und `verfrachterBleibtVerpflichtet654` reichen die Eingabe durch (Wenn-dann-Muster, kein eigener Befund). `bordkonnossementGeschuldet = .nein` vor der Einladung ist vertretbar.

**13. `@key`:** An den übrigen Stellen wird gerechnet. Ausnahmen: Befunde 7, 8, 9.

## Rechtsprechung

| Zitat | Einordnung im Modul | passt |
|---|---|---|
| OGH 3 Ob 168/11v (18. 1. 2012) | Konnossement als Wertpapier, §§ 642 ff., Traditionspapier nach § 650, Besitzerlangung unbestritten; §§ 642 bis 646 nicht ausgelegt | ja |
| OGH 3 Ob 519/92, RS0062426 (Norm § 363 HGB) | FBL in Analogie zu Konnossement und Ladeschein Orderpapier; § 648 nur in der Begründung der zweiten Instanz | ja |
| OGH 6 Ob 611/84 | §§ 623, 614 nur im Vorbringen und in der Vorinstanz; Aufhebung wegen Feststellungsmängeln | ja |

Außerdem gelesen: RS0046717 (2 Ob 441/56, Gerichtsstand), RS0065684 (2 Ob 952/25, Orderklausel macht das Konnossement indossierbar), RS0032900 (6 Ob 628/89, Akkreditiv), RS0107712 (3 Ob 514/94), RS0125096 (7 Ob 18/09m, Gerichtsstandsklausel). Keine Entscheidung ändert ein Ergebnis.

VwGH und VfGH nachgeholt (Konnossement, Verfrachter, Seefracht): VfGH je 0; VwGH nur bei ‚Verfrachter‘ ein Treffer (VwGH 1964/64, 29. 3. 1965, Umsatzsteuer beim Reihengeschäft). Er ändert nichts. Die Modulköpfe und der Paketbericht können die Abfrage nachtragen.

## Werkzeuge

* `stellen --streng`: 88/88 Absätze, 122/122 Sätze, 0 Fehler, 0 Warnungen.
* `hinweise` (mit und ohne `--nur-fehler`): 0 Fehler, 0 Hinweise.
* `zitate_gate`: Gesamtbestand unter der Ratsche, kein Fehler. `kernlogik`: keine harten Verstöße, nichts aus dem Paket in den gezeigten Warnungen.
* `doppelte-saetze`: nur der Name `teil_beispiele` auch in `ZPO/Kostenersatz41` (anderer Namensraum, unbedenklich). `spannung-namen`: nichts.
* Alle Modulköpfe haben einen verständlichen Befund. Keine Spannungen, daher keine ‚Art‘. Grenztests zu Fristen und Daten sind vorhanden.

## Satz für Satz

§§ 621, 622, 624 bis 628, 631, 635, 638, 639, 642 bis 647, 649, 651 bis 653: in Ordnung. § 623: 1, 9, 11. § 629: 6. § 630, 633: 10. § 632: 7. § 634: 4, 6, 12, 13. § 636: 3. § 636a: 8. § 637: 5. § 640: in Ordnung. § 641: 3. § 648, 650: 9. § 654: 2.

## Eigene Mutanten

Keine (Vorgabe).

## Gegenprobe Offenes Recht

Nicht gemacht.

## Nicht geprüft

Kein Bau, keine Mutation, kein Gate; die Mutationszahlen des Paketberichts sind nicht nachgeprüft. Die Trefferzahlen der Justiz-Suchworte nur für ‚Konnossement‘ abgefragt. Die deutschen BGB-Stellen des § 623 Abs 4 und Materialien nicht gelesen.

## Erledigung

Alle 13 Befunde am Normtext geprüft; alle tragen.

1. Fehlerseite gelöscht. Art. XXX Abs 2 HaRÄG (BGBl. I Nr. 120/2005) und § 907 Abs 18 UGB gelesen; Art. XXX hat im RIS kein eigenes Dokument (nur im Bundesgesetzblatt), er wird sinngemäß wiedergegeben. Ergebnis in beiden Zeiträumen `ja`. Dass das UGB selbst zu den ‚anderen Bundesgesetzen‘ zählt, steht als Lesart im Kopf und als Spannung (Art ‚Novelle‘, mangels passenderer Art; ein Rechtssatz liegt nicht vor).
2. `befolgenVerboten654` hat den Anlass als Eingabe (`Anlass654`). `bestimmungshafen_648_654` zeigt, dass am Bestimmungshafen § 654 nicht sperrt und § 648 Abs 2 gilt.
3. `frachtNach636` kennt den Vertragsgegenstand: kein Betrag für den Rücktritt, wo er ausgeschlossen ist (`kein_ruecktritt_keine_halbe_fracht`).
4. `ruecktrittNachWartefrist` fragt, ob das Hindernis noch besteht; nach Fristablauf ohne bestehendes Hindernis `offen` (der Text sagt nichts Ausdrückliches).
5. `aufenthaltOhneEinfluss637` hat die Ursache als Eingabe.
6. Nach dem Antritt bei unerheblichem oder unsicherem Hindernis `offenLesartErheblichkeit`.
7. `wegGeboten632` rechnet die Hauptfolge (berechtigt und verpflichtet, bei Dringlichkeit ohne Anfrage).
8. `abweichungOhneEinfluss636a` rechnet die Hauptfolge; die Haftung folgt daraus.
9. Eigene Definitionen `legitimiertZumEmpfang648`, `uebergabeWirktWieGueteruebergabe650` (Übernahme durch Schiffer, anderen Vertreter, Sonstige) und `adressatDerAndrohung623`.
10. Der Ausgang heißt `endetOhneFrachtSoweitNicht618`; die Bedingung der Distanzfracht steht in Doc und Befund.
11. Der Parameter heißt `vertragsabschluss` (§ 907 Abs 18); 31. 12. 2006 und 1. 1. 2007 getestet; der zweite Wert nennt die Bestimmung.
12. Der Parameter heißt `fristbeginn`.
13. Gründe der beiden `@nicht-modelliert` berichtigt; Voraussetzung der Rückkehr bei `zurueckgelegteEntfernung634` genannt.

Zusätzlich: Abfrage bei VwGH und VfGH im Paketbericht nachgetragen; main ist eingemischt, die sieben Module bauen damit.

Mutation der fünf geänderten Module: 324 Mutanten, 273 gültig, 252 getötet, 21 überlebt, 51 ungültig. Die Überlebenden vertauschen nur Argumente symmetrischer Verknüpfungen.

Offen: Kein Gate und kein Vollbau. Die Art der neuen Spannung passt nicht genau (keine Rechtsprechung).
