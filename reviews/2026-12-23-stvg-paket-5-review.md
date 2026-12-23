# Review StVG Paket 5 (§§ 121b bis 158), `main...stvg-5`, HEAD 89917bb0d

**Urteil: nicht reif.** Alle drei neuen Fragen enthalten eine falsche oder irreführende Aussage, und mehrere Funktionen geben in Randfällen falsche Ergebnisse. Die Korrekturen selbst sind örtlich begrenzt.

## Befunde

### Klasse 1 (falsches Recht)

1. **§ 152a Abs 1 Satz 2, Frage zur Anhörung** (`Fragen/Strafvollzug.lean:279`). Die Frage setzt ‚zum ersten Mal selbst beantragt, bedingt entlassen zu werden‘ und antwortet ‚Ja, wenn es den Antrag nicht bewilligt‘. Satz 2 knüpft aber an einen anderen Antrag an: „Beantragt der Strafgefangene zum Zwecke einer bedingten Entlassung zum ersten Mal selbst seine Anhörung“. Wer nur die Entlassung beantragt, fällt unter Satz 1; die Anhörung darf dann auch bei Ablehnung unterbleiben, wenn sie nicht erforderlich erscheint. Richtig: ‚Ich habe zum ersten Mal selbst verlangt, angehört zu werden‘, dazu der Hinweis, die Anhörung ausdrücklich zu beantragen. Die Funktion `anhoerungPflicht` ist richtig.
2. **§ 149 Abs 5, Frage zum Opfer** (`Fragen/Strafvollzug.lean:292`). ‚Die Regel betrifft Personen in Strafhaft‘ ist falsch. § 156b Abs 4 erklärt für den Hausarrest § 149 Abs 5 für sinngemäß anwendbar, § 167 Abs 1 für den Maßnahmenvollzug die §§ 146 bis 150. Außerdem ist ‚Verlangen kann ich das, wenn ich es beantragt habe‘ ein Zirkel. Richtig: ‚Ja, wenn ich es beantragt habe; das gilt auch bei Hausarrest und Maßnahmenvollzug.‘
3. **§ 125 Abs 1 und 2, Frage zur Einzelhaft** (`Fragen/Strafvollzug.lean:269`). ‚Sicherheitsmaßnahmen sind eigene Regeln‘ legt nahe, die Vierwochengrenze gelte für sie nicht. § 125 Abs 1 erfasst die Einzelhaft, „aus welchem Grund immer“. Richtig: Der Satz gehört gestrichen oder ersetzt durch ‚gleich, aus welchem Grund die Einzelhaft verhängt wurde‘.
4. **§ 131 Abs 1 mit § 153 Abs 1** (`StVG/Aufnahme.lean:76`, `:81`, p131/abs1). `identitaetFeststellen` und `alsStrafgefangenerAufnehmen` geben bei 18 Monaten oder weniger ‚nicht geregelt‘ aus. Die §§ 131 bis 133b gelten dort aber dem Sinne nach; das sagt auch der Kopf des Moduls selbst. `stvgAufnahmeVoraussetzungen` schreibt den Fehler fest (`⟨18, 0⟩`). Richtig: die Schwelle streichen oder § 153 mitrechnen.
5. **§ 157k Abs 2** (`StVG/Krisenintervention.lean:171`). `anhaltungZulaessig` gibt ‚besteht‘ ohne jede Anordnung aus. Der Text erlaubt die Anhaltung nur „aufgrund einer Anordnung nach Abs. 1“. Richtig: Parameter für die Anordnung, ohne sie ‚ausgeschlossen‘.
6. **§ 151 Abs 3 Satz 1** (`StVG/Rueckfallstaeter.lean:71`, `:126`). Geprüft wird nur der Vortag der Prüfung. Strafende 31. Jänner 2027: letzter Tag ist Samstag, 31. Oktober 2026; eine Prüfung am Montag, 2. November, ergibt ‚nein‘, weil nur Sonntag, der 1. November, geprüft wird. Kopf und Paketbericht versprechen ‚offen‘. `stvgRueckfallFreierVortag` behauptet für diesen Fall `.nein`. Richtig: vom rechnerisch letzten Tag aus vorwärts verschieben, dann vergleichen.
7. **§ 157c Abs 3 Satz 1** (`StVG/UnterbringungAbsehen.lean:261`). Ist die Behandlung nicht geeignet (`geeignet = .nein`), gibt `behandlungAuftragen` ‚nicht geregelt‘ aus. Eine Behandlung darf aber nur „unter den Voraussetzungen des Abs. 1“ aufgetragen werden. Richtig: ‚ausgeschlossen‘.
8. **§ 157e Abs 2 Z 4** (`StVG/UnterbringungAbsehen.lean:313`). `berichtPflicht` gibt ab dem Tag sechs Monate nach der Anordnung für immer ‚besteht‘ aus, auch Jahre später ohne Anlass. Z 4 verlangt einen Bericht „sechs Monate nach Anordnung der Bewährungshilfe sowie bei deren Beendigung“. Richtig: Ergebnis als Fälligkeit (Datum) oder ‚der Sechsmonatsbericht steht noch aus‘ als Eingabe.

### Klasse 2 (fehlende Stelle, unehrlicher Ergebnistyp)

9. **§ 132 Abs 1 Satz 3** (`StVG/Aufnahme.lean:107`, p132/abs1/satz3): Die Pflicht zum Bad wird nicht gerechnet und steht nicht unter ‚Nicht modelliert‘ (bei § 149 Abs 2 Satz 3 ist sie dort genannt). Richtig: rechnen oder ausweisen.
10. **§ 134 Abs 5 Satz 2** (`StVG/Klassifizierung.lean:110`, p134/abs5/satz2): Die Pflicht, in die zuständige Anstalt zu überstellen, fehlt; bei ‚nein‘ lautet das Ergebnis ‚nicht geregelt‘. Richtig: eigene Funktion.
11. **§ 128 Abs 1 Satz 2 und § 129 Satz 2** (`StVG/Unterbringungsformen.lean:257`, `:276`): Verwiesen ist auf den ganzen § 127 Abs 2, gerechnet wird nur Satz 1; der gelockerte Vollzug (Satz 2) fehlt. Richtig: auch Satz 2 weiterreichen.
12. **§ 133b Abs 2 und 3** (`StVG/AbsehenAusreise.lean:107`, p133b/abs2): Von den angeordneten Sätzen fehlen § 133a Abs 6 (mit Ablauf oder Aufhebung des Verbotes „gilt die Freiheitsstrafe als vollzogen“) und Abs 3 Satz 1; beides ist weder gerechnet noch ausgewiesen (kein anderes Modul rechnet Abs 6). Richtig: mindestens Abs 6 Satz 2 rechnen.
13. **§§ 157g, 157j ohne Stichtag** (`StVG/Krisenintervention.lean:80`, `:93`, `:151`): `anordnungsdauerZulaessig`, `anstaltDerKrisenintervention` und `vorDerEntscheidungHoeren` antworten auch für Tage vor dem 1. März 2023. Die Übergangstabelle sagt ‚nicht geregelt‘ bzw. keine Antwort.
14. **§ 157c Abs 4** (`StVG/UnterbringungAbsehen.lean:261`): Entscheidungsfähigkeit und ‚gewöhnlich mit schwerer oder nachhaltiger Beeinträchtigung verbunden‘ sind Wertungen, aber `Bool`; ‚offen‘ ist nicht ausdrückbar. Richtig: `Wertung`.
15. **§ 157g Abs 1 mit § 157f** (`StVG/UnterbringungAbsehen.lean:326`, p157f/t1): Ist die Krisenintervention aussichtsreich, ergibt der Widerruf ‚nicht geregelt‘. „Anstelle eines Widerrufs“ ordnet die Krisenintervention an; nach der eigenen Konvention des Pakets ist der Widerruf dann ‚ausgeschlossen‘.
16. **§ 127 Abs 5** (`StVG/Unterbringungsformen.lean:233`): Nicht vorbestraft und schädlicher Einfluss ‚offen‘ ergibt ‚nicht geregelt‘. Abs 5 gilt für alle Strafgefangenen; richtig wäre ‚offen‘.

### Klasse 3 (schwacher Satz oder Test)

17. **Tage vor dem 1. Jänner 2000** (`StVG/Unterbringungsformen.lean:140` u. a.): `Datum.toTag` zählt vor 2000 falsch. Einzelhaft seit 1. Dezember 1999, Prüfung am 5. Jänner 2000 (35 Tage): Differenz 0, `fortsetzungZulaessig` gegen den Willen ergibt ‚nicht ausgeschlossen‘. Ohne Wache sind auch `klassifizierungRechtzeitig`, `pruefungRechtzeitig` und die Anmeldefrist. Richtig: vor 2000 keine Antwort, wie in `StVG.SchwangerschaftUndKind`.
18. **Weitergereichte Eingaben**: Rund zwanzig Funktionen sind nur `Folge.angeordnet (Wertung.ofBool x)` (z. B. `beiAufnahmeDurchsuchen`, `erhebungenPflegen`, `lebenslaufUndAnhoerung`, `abschliessendesGespraech`, `beiEntlassungDurchsuchen`, `dauerBestimmen`). Die Sätze dazu prüfen nur die Abbildung `true`/`false`, keine Rechtsregel.

### Klasse 4 (Prosa)

19. **Kopf `StVG/Entlassung.lean:9`**: ‚die §§ 146 und 149 Abs 1 gelten bei Strafzeit über drei Monaten (§ 154)‘. § 154 nennt nur § 146; § 149 gilt nach § 153 Abs 1 bis 18 Monate ohne Untergrenze.
20. **Spannung in `StVG/Klassifizierung.lean:49`**: `rspr-vereinzelt` ist keine Art aus AGENTS.md, eine Zeile `**Art:**` fehlt, der VwGH ist hier nicht vereinzelt (95/20/0750, 2003/20/0222, 2003/20/0275, 2001/20/0666), und der Text selbst sagt, es widerspreche sich nichts. Richtig: in die Wortlautfragen oder unter Rechtsprechung.
21. **Kopf `StVG/Gerichtsentscheidung.lean:9` und Übergangstabelle**: ‚§ 121b Abs 4 nannte bis 31. Oktober 2026 das damalige Ministerium für Verfassung, Reformen, Deregulierung und Justiz‘. Die Fassung vom 1. Jänner 2017 (`NOR40156039`) nennt das Bundesministerium für Justiz; der lange Name gilt erst ab der Novelle 2018.
22. **§ 133b Abs 1** (`StVG/AbsehenAusreise.lean:95`): Der Doc-Text sagt nicht, dass ‚besteht‘ nur eine Befugnis ist („kann“). Neben § 133a („ist … vorläufig abzusehen“) liest man eine Pflicht.

## Werkzeuge

* `stellen --streng` (elf Module): 112/112 Absätze, 211/211 Sätze, 0 Fehler, 0 Warnungen.
* `hinweise` und `--nur-fehler`: 0 Fehler, 0 Hinweise; 3 Rechtssatz-Zitate geprüft, 1 nicht prüfbar.
* `zitate_gate`: 10 Fehlzitate in `OeZG/Offenhaltezeiten.lean`, die der Zweig nicht ändert; auf main nicht gegengeprüft.
* `kernlogik`: 0 harte Verstöße, 2 Warnungen in fremden Dateien.
* `doppelte-saetze.py`, `spannung-namen.py`: keine Ausgabe.
* `mutiere`: nicht gelaufen (VM-Last), kein Mutationsbericht übergeben.

## Wortvergleich

| Funktion(en) | Stelle | Ergebnis |
|---|---|---|
| ergehtMitBeschluss, fehlendeBestandteile, zurueckverweisungErlaubt, behoerdeGebunden | § 121b Abs 1, 2 | stimmt |
| inDerSacheEntscheiden, abaenderungNachJederRichtung, zustellempfaenger | § 121b Abs 3, 4 | stimmt (Kopftext: Befund 21) |
| saeumnisbeschwerdeBefugnis, entscheidungsfristEnde, saeumnisbeschwerdeZeitlichMoeglich, saeumnisbeschwerdeAbzuweisen | § 121c Abs 1, 2 | stimmt |
| nachholungFristgerecht, verfahrenEinstellen, beschwerdeVorlegen | § 121c Abs 3, 4 | stimmt (Fristbeginn als Lesart) |
| aufsichtsrechtAnrufen, bescheidPflicht | § 122 | stimmt |
| vonGemeinschaftBeiTagAbsehen, wohngruppeBeiTag, beiNacht | § 124 Abs 1, 3, 4 | stimmt |
| taeglichAufsuchen, ueberVierWochen, ueberSechsMonate, fortsetzungZulaessig, anordnungDurchVollzugsgericht, dauerBestimmen | § 125 | stimmt (vor 2000: Befund 17) |
| getrenntErstvollzug, absehenVonTrennungBeiLangerStrafe, absehenBeiAnlass, absehenImGelockertenVollzug, absehenBeiFreizeitbetreuung, vermehrtErzieherischBetreuen | § 127 Abs 1 bis 3 | stimmt |
| aufnahmeVorbestrafterInErstvollzug | § 127 Abs 4, 5 | Befund 16 |
| fahrlaessigRegelnAusgeschlossen, fahrlaessigGetrennt, unfallverhuetungsUnterricht | § 128 | stimmt |
| fahrlaessigTrennungAbsehen, besondereVerwahrungAbsehen | § 128 Abs 1 Satz 2, § 129 Satz 2 | Befund 11 |
| besondereVerwahrung, abweichungZulaessig | § 129 Satz 1, 3, 4 | stimmt |
| identitaetFeststellen, alsStrafgefangenerAufnehmen | § 131 Abs 1 | Befund 4 |
| aufnahmevorschriftenAnwendbar, kindBeiAufnahmeBehalten, kindUnterhaltBeiAufnahme | § 131 Abs 2, 3 | stimmt |
| beiAufnahmeDurchsuchen, anstaltskleidungAusgeben | § 132 Abs 1 | Befund 9 |
| gegenstandBelassen, hilfsmittelBelassen, anstaltsarztHoeren, arzneimittelBelassen | § 132 Abs 2, 3 | stimmt (Ungefährlichkeit nur bei Körperpflege: ausgewiesene Lesart) |
| erkennungsdienstDarf, sicherheitsbehoerdenErmoeglichen, aerztlichUntersuchen, vollzugsgerichtVerstaendigen, bisKlassifizierungGetrennt, landespolizeidirektionVerstaendigen | § 132 Abs 4 bis 7 | stimmt |
| nachtraeglichWegenUntauglichkeit, nachtraeglichWegenErkrankung, nachtraeglicherAufschubBeimVollzugsgericht | § 133 | stimmt |
| vorlaeufigAbsehen | § 133b Abs 1 | Rechnung stimmt, Befund 22 |
| informationDesGefangenen, fremdenbehoerdeInformieren, ueberAbschiebungInformieren, wiederInHaft | § 133b Abs 2, 3 | stimmt; Befund 12 |
| klassifizierungRechtzeitig, erhebungenPflegen, beobachtungAnordnen, besondereUntersuchung, gutachtenMitVorschlaegen, anstaltsleiterVerstaendigen, aenderungAnordnen, erhebungenBeiAenderung, bescheidUeberOrtsaenderung | § 134 | stimmt |
| gefangenenInformieren | § 134 Abs 5 Satz 2 | Befund 10 |
| vollzugsplanFestlegen, fehlendeBereiche, lebenslaufUndAnhoerung, weitereAnhoeren, genehmigungDesMinisteriums, gespraechMitGefangenem, gespraechBeiOrtsaenderung, planAnVollzugsgericht | § 135 | stimmt |
| konferenzBetrauen, mitwirkungErmoeglichen, konferenzRechtzeitig, berichtAnVollzugsgericht | § 144a | stimmt |
| rechtsbelehrungVorEntlassung, vorsorgeNahelegen, aerztlicheVorsorgeNahelegen, datenUebermitteln, teilnahmeGestatten, bundesuebernahmeHoechstensCent | § 146 | stimmt |
| abschliessendesGespraech, entlassungsbelehrung, merkblattInhalte, beiEntlassungDurchsuchen, vorEntlassungUntersuchen, sicherheitsbehoerdeVerstaendigen, opferVerstaendigen, anstaltsleiterVeranlasst | § 149 | stimmt |
| ausbildungFortsetzen | § 150a | stimmt |
| besondereBedachtnahme, entlassungsregelnAusgeschlossen, unterbringungNichtNotwendigAussprechen, ueberstellungZeitgerecht, einleitungDerUeberstellung, geldGutschreiben, ordnungsstrafeInDerAnstaltVollziehen | § 151 Abs 1, 2, 4 und Abs 3 Satz 2 | stimmt |
| pruefungRechtzeitig | § 151 Abs 3 Satz 1 | Befund 6 |
| p152aGilt, anhoerungPflicht, muendlichVerkuenden, anhoerungPerVideo, auskunftspersonenHoeren, sachverstaendigeHoeren | § 152a Abs 1, 2 | stimmt |
| anmeldefristEnde, abschriftZustellen, abschriftAnVerteidiger, ausfuehrungRechtzeitig, vermerkStattProtokoll, rechtskraftNachFristablauf, neufestsetzung | § 152a Abs 3, § 152b | stimmt |
| vollzugNachDreiJahren, gleichBedingterEntlassung, vorlaeufigAbsehen, entscheidetUeberAbsehen, bedingungenFestsetzen, probezeitZulaessig, verlaengerungZulaessig, endgueltigAbgesehen | §§ 157, 157a | stimmt |
| bewaehrungshilfeAnordnen, bedingungGilt, aenderungAnstossbar, bedingungAendern, bedingungAufheben | § 157b | stimmt |
| bedingungZulaessig, imKatalog, gerichtVerstaendigen, nachtraeglicheAnordnung, kostenNachP179a, bewaehrungshelferBestellen, bewaehrungshelferVerstaendigt | §§ 157c Abs 1, 2, 5, 6, 157d, 157e Abs 1, 3 | stimmt |
| behandlungAuftragen | § 157c Abs 3, 4 | Befunde 7, 14 |
| berichtPflicht / widerrufPflicht | § 157e Abs 2 / § 157f | Befund 8 / Befund 15 |
| kriseninterventionAnordnen, verlaengerungZulaessig, vorzeitigAufheben, widerrufNachErfolgloserIntervention, gerichtVonErmittlungVerstaendigen, gerichtAuskunftHalten, gerichtPruefen, zustaendig, festnahmeZulaessig, ueberstellenNachFestnahme, unverzueglichUeberAnhaltungEntscheiden | §§ 157g bis 157k | stimmt |
| anordnungsdauerZulaessig, anstaltDerKrisenintervention, vorDerEntscheidungHoeren | §§ 157g, 157j | Befund 13 |
| anhaltungZulaessig | § 157k Abs 2 | Befund 5 |
| vollzugInBesondererAnstalt, strafvollzugImZentrum, massnahmeImZentrum, krankengeschichtenFuehren, aufnahmeInKrankenanstalt, besondereAbteilungErlaubt | § 158 | stimmt |

## Zusatzfragen

1. **Übergangsrecht.** Die Zeilen der Tabelle stimmen mit § 181 Abs 24, 26, 28, 30, 32, 33, 34 überein; die Grenztage werden dort gerechnet, wo die Tabelle es sagt. Ausnahmen: Befunde 13 und 21. Ohne Stichtag: §§ 122 bis 125, 128, 129, 131, 133, 150a, 151, 157 haben am 1. Jänner 2011 dieselbe Dokumentnummer wie heute. § 132 wurde 2012 nur in Abs 7 geändert. § 134 nannte 2011 die Vollzugsdirektion (heute Ministerium), § 135 Abs 2 verlangte deren Genehmigung; der Kopf sagt das. § 149 Abs 1 bis 4 und § 152a (außer der Video-Anhörung) sind gleich. § 158 Abs 1 nannte 2011 keine Außenstellen und die alte Anstaltsbezeichnung; kein Ergebnis ändert sich. Kein zusätzlicher Befund. Die Übergangsbestimmung des MVAG 2022 wurde nicht am Text gelesen, nur über VfGH G113/2024 (Rechtssatz).
2. **§§ 121b, 121c, 122.** Sachentscheidung, Zurückverweisung, Verschlechterung, Säumnis und Bescheidpflicht stimmen. § 33 Abs 2 AVG ist nicht sicher anwendbar: § 17 Abs 2 Z 3 verweist auf die Bestimmungen, die die säumige Behörde anzuwenden gehabt hätte. ‚Offen‘ ist vertretbar und entspricht der Behandlung in `StVG.Beschwerde`.
3. **§§ 123 bis 129.** Einzelhaft und `gerichtBeiEinzelhaft` passen zusammen (mehr als 28 Tage). Sechs Monate: Verlangen **und** Zustimmung, richtig. Nachtruhe richtig. Befunde 3, 11, 16, 17.
4. **§§ 131, 132.** Befunde 4, 9. Opferverständigung und Gelder kommen in §§ 131, 132 nicht vor.
5. **§§ 133, 133b.** Hälfte, drei Monate, zwei Drittel, die Ausnahmen für EWR, Schweiz u. a. und die Festnahme bei Rückkehr stimmen. Heute (nach dem 1. November 2026) gilt § 133b; 31. Oktober und 1. November sind getestet. Befunde 12, 22.
6. **§§ 134, 135.** 42 Tage, Genehmigung richtig; die Datenübermittlung steht in § 146 und stimmt dort. Eine Konferenz sehen §§ 134, 135 nicht vor; § 135 Abs 2 Satz 2 erlaubt, weitere Bedienstete zu hören, richtig. Befund 10.
7. **§§ 144a, 146, 149, 150a, 151.** § 149 Abs 5 stimmt am Text (Antrag, unverzüglich, erstes unbewachtes Verlassen, Entlassung, Weisungen). Befunde 2, 6, 19. § 146 Abs 2 ‚Landesarbeitsämter‘: AMSG §§ 58, 59 und 78 (Anfang) enthalten keine Überleitung; ob heute das AMS gemeint ist, bleibt ungeklärt. Das Modul sagt das.
8. **§§ 152a, 152b.** BGBl. I Nr. 25/2025 am Kundmachungstext: § 152a Abs 1 letzter Satz und § 152b neu, in § 153 ‚bis 152‘ durch ‚bis 152b‘ ersetzt, ab 1. Jänner 2026: stimmt. Dreitagefrist: § 84 Abs 1 Z 5 StPO nennt den 24. Dezember nicht, `zpo126` passt. Befund 1.
9. **§§ 157 bis 157f.** Probezeit, Verlängerung, Verbot operativer Eingriffe, Vertreter und Schriftform stimmen; ‚offen‘ für Entscheidungsfähige ist ausgewiesen. Befunde 7, 8, 14, 15.
10. **§§ 157g bis 158.** Drei und sechs Monate, Monatsfrist mit Grenztag richtig. Zu `StPO.VorlaeufigesAbsehenVollzug` keine Doppelrechnung. § 158 enthält weder Sterilisation noch Schwangerschaftsabbruch. Befunde 5, 13.
11. **Fragen.** Befunde 1 bis 3.
12. **Nicht modelliert.** Die ausgewiesenen Begründungen tragen. Nicht ausgewiesen: Befunde 9, 10, 12. Identitätsfunktionen: Befund 18. Spätere Gegenentscheidungen: unter den gelesenen keine; RG0000099 ist älter als RS0131225.
13. **Ergebnistypen.** Befunde 7, 13, 14, 15, 16, 17.
14. **@key.** `stellen` ordnet alle zu. Unvollständig gerechnet trotz Schlüssel: p132/abs1/satz3, p134/abs5/satz2, p128/abs1/satz2, p129/t1/satz2, p133b/abs2.
16. **Widersprüche, geänderte Ergebnisse.** Gegen main keine bestehende Definition geändert (nur `Folge.angeordnet` neu, ein Kopftext in `StVG.Beschwerde`, drei Fragen). Widerspruch zu `StVG.Vollzugsformen.kurzstrafe` (§ 153 Abs 1): Befund 4.
17. **Werkzeuge.** Siehe oben. Fehlende Grenztests: § 157k Abs 2 ohne Anordnung, § 151 Abs 3 mit freiem Samstag, Tage um 2000. Spannung: Befund 20.
18. **Überlebende Mutanten.** Die fünf Karfreitags-Mutanten sind gleichwertig: `Regel.frei` wertet den Schalter bei `avg33` und `zpo126` nicht aus. `erhebungenBeiAenderung` und `besondereVerwahrungAbsehen` reichen nur an die genannte Funktion weiter; der Ersatz durch eine gleiche ist gleichwertig (die zweite reicht aber zu wenig weiter, Befund 11). Die 29 Vertauschungen wurden mangels Bericht nicht einzeln geprüft.

## Rechtsprechung (Frage 15)

| Nummer | Gericht, Geschäftszahl | gelesen | Einordnung |
|---|---|---|---|
| RS0131225 | OGH 15Os136/16p | Volltext | passt (10 Monate, § 153 alt nannte § 152a nicht) |
| RS0131226 | OGH 15Os136/16p | Volltext | passt |
| RS0111874 | OGH 11Os13/99, 11Os127/10a | Rechtssatz (kein Volltext im RIS gefunden) | passt, auf Anwesende beschränkt |
| RW0000208, RW0000812 | OLG Wien | Rechtssatz | passt |
| RG0000099, RG0000061 | OLG Graz | Rechtssatz | passt |
| RS0113147 | OGH 14Os9/00 | Rechtssatz | passt |
| RS0088473, RS0087459, RS0087254, RS0087419 | OGH 13Os7/78, 12Os151/94, 10Os99/70, 11Os96/86 | Rechtssatz | passt |
| RS0087466, RS0053912, RS0074626 | OGH 12Os32/93, 10Os55/78, 9Os44/72 | Rechtssatz | passt |
| RS0135211 | OGH 1Ob76/24v | Rechtssatz | passt |
| RG0000209 | OLG Graz 8Bs5/24g | Rechtssatz | passt |
| RS0110008 | OGH 6Ob220/97i | Rechtssatz | passt |
| 2009/06/0083 | VwGH | Volltext | passt (beide Aussagen) |
| 2007/06/0069, 2009/06/0207, 84/12/0017 | VwGH | Rechtssatz | passt |
| 2008/06/0013, 2005/06/0218 | VwGH | Rechtssatz | passt |
| 2001/20/0666 | VwGH | Volltext (Anfang, Ende) und Rechtssatz | passt |
| 2003/20/0275, 2003/20/0222, 95/20/0750, 89/01/0043, 2006/06/0008 | VwGH | Rechtssatz | passt (Einstufung der Spannung: Befund 20) |
| B681/91 | VfGH | Volltext | passt |
| G83/2021 | VfGH | Rechtssatz | passt |
| G113/2024 | VfGH | Rechtssatz | passt |

Kein gelesener Text ändert ein Rechenergebnis. §§ 121b, 121c, 125, 133, 134, 157 bis 157k: außer den genannten sind keine Entscheidungen bekannt; eine eigene Volltextsuche wurde nicht gemacht.

## Satz für Satz

In Ordnung: §§ 121c, 122, 123, 124, 133, 135, 144a, 146, 150a, 152b, 157, 157a, 157b, 157d, 157h, 157i, 157j, 158. Mit Befund: § 121b (21), § 125 (3, 17), § 127 (16), §§ 128, 129 (11), § 131 (4), § 132 (9), § 133b (12, 22), § 134 (10, 20), § 149 (2, 19), § 151 (6), § 152a (1), § 157c (7, 14), § 157e (8), § 157f (15), § 157g (13), § 157k (5).

## Eigene Mutanten

Keine (Auftrag).

## Gegenprobe Offenes Recht

Nicht gemacht.

## Nicht geprüft

Kein Build, keine Mutation, kein Gate; die Beispielwerte sind von Hand nachgerechnet, nicht ausgeführt. VfGH G133/2024 und G15/2024. Art 6 BGBl. I Nr. 223/2022 am Text. Kundmachungstext der Novelle 2026. Ältere Wortlaute zwischen 2011 und heute nur an den genannten Stichproben (Dokumentnummern). RIS-Schreibfehler: keine aufgefallen.

## Zahl und Zeilen

Klasse 1: 8. Klasse 2: 8. Klasse 3: 2. Klasse 4: 4. Zusammen 22.

## Erledigung

Stand: 24. Dezember 2026. Alle 22 Befunde am Normtext (RIS) geprüft; alle getragen. §§ 120, 125, 132, 133a, 133b, 134, 149, 151 bis 157k, 156b, 167 wurden dazu gelesen, § 121b auch in den Fassungen 2018 und 2019.

| Befund | Erledigung |
|---|---|
| 1 | Frage und Antwort neu: Der Antrag auf **Anhörung** zählt; wie man sie verlangt; Satz um den Fall ‚nur Entlassung beantragt‘ ergänzt (`anhoerungPflicht false .ja .nein = .nichtGeregelt`). |
| 2 | Frage neu: auch Hausarrest (§ 156b Abs 4) und Maßnahmenvollzug (§ 167 Abs 1); Zirkel und ‚betrifft Strafhaft‘ weg. StPO-Rechte nicht genannt. |
| 3 | Antwort: ‚gleich, aus welchem Grund man allein untergebracht ist‘; der Satz über ‚eigene Regeln‘ ist weg; Beschwerde nach § 120 als praktischer Weg. |
| 4 | `identitaetFeststellen`, `alsStrafgefangenerAufnehmen` ohne Strafzeit (Befund: bis 18 Monate dem Sinne nach, § 153 Abs 1; §§ 154, 156 ohne abweichende Aufnahmeregel). Die Art der Anwendung sagt `anwendungDerAufnahmevorschriften` über `Vollzugsformen.kurzstrafe`. |
| 5 | `anhaltungZulaessig` mit Anordnung nach Abs 1 **und** der Anstalt (die drei genannten Häuser) als Eingaben; ohne sie ‚ausgeschlossen‘. |
| 6 | `pruefungRechtzeitig` verschiebt vom rechnerisch letzten Tag vorwärts (zwei Lesarten, dazwischen ‚offen‘); Beispiele mit Samstag, Sonntag, Feiertag und Karfreitag. |
| 7 | `behandlungAuftragen`: `geeignet = .nein` ergibt ‚ausgeschlossen‘. |
| 8 | `berichtPflicht` mit Eingabe ‚der Sechsmonatsbericht steht noch aus‘; Grenztag und erledigter Bericht geprüft. |
| 9 | `badNachDurchsuchungNehmen` (§ 132 Abs 1 Satz 3). |
| 10 | `inZustaendigeAnstaltUeberstellen` (§ 134 Abs 5 Satz 2). |
| 11 | `fahrlaessigAbsehenImGelockertenVollzug`, `besondereVerwahrungAbsehenImGelockertenVollzug` (§ 127 Abs 2 Satz 2 dem Sinne nach). |
| 12 | `strafeGiltAlsVollzogen` (§ 133a Abs 6 Satz 2 über § 133b Abs 2); die Verständigungen der Fremdenbehörde stehen unter ‚Nicht modelliert‘. |
| 13 | `anordnungsdauerZulaessig`, `anstaltDerKrisenintervention`, `vorDerEntscheidungHoeren` haben einen Stichtag (1. März 2023). |
| 14 | Entscheidungsfähigkeit und schwere Beeinträchtigung sind `Wertung`; offene Werte lassen ein eindeutiges Nein stehen. |
| 15 | `widerrufPflicht`: Widerrufsgründe und geeignete Krisenintervention ergeben ‚ausgeschlossen‘ (Lesart, im Doc-Text genannt); offene Gründe bleiben offen. |
| 16 | `aufnahmeVorbestrafterInErstvollzug`: nicht vorbestraft und Einfluss offen ergibt ‚offen‘. |
| 17 | Gemeinsame Wache `Geltung.tageRechenbar`: vor dem 1. Jänner 2000 keine Antwort, in jeder Funktion des Pakets, die mit Tageszahlen rechnet, auch mittelbar (`vorlaeufigAbsehen` § 133b, `konferenzRechtzeitig` über den Strafantritt). |
| 18 | Nicht umgebaut; siehe Liste unten. |
| 19 | Kopf `Entlassung`: § 149 Abs 1 bis 18 Monate ohne Untergrenze, § 146 über drei Monate. |
| 20 | ‚Spannung‘ gestrichen, Inhalt unter Wortlautfragen. |
| 21 | Kopf und Übergangstabelle: Fassung 2017 Justiz, später Verfassung, Reformen, Deregulierung und Justiz; `NOR40156039` in `stand/`. |
| 22 | Doc-Text: ‚besteht‘ ist nur eine Befugnis (‚kann‘). |

### Zu Befund 18

Alle Funktionen des Pakets, die nur eine Eingabe durchreichen, prüfen ein Merkmal des Textes (Anlass, Zeitpunkt, Voraussetzung); keine wurde durch `@nicht-modelliert` ersetzt. Liste: `beiAufnahmeDurchsuchen`, `badNachDurchsuchungNehmen`, `anstaltsarztHoeren`, `aerztlichUntersuchen`, `landespolizeidirektionVerstaendigen`, `erhebungenPflegen`, `gutachtenMitVorschlaegen`, `anstaltsleiterVerstaendigen`, `vollzugsplanFestlegen`, `lebenslaufUndAnhoerung`, `gespraechMitGefangenem`, `mitwirkungErmoeglichen`, `berichtAnVollzugsgericht`, `rechtsbelehrungVorEntlassung`, `abschliessendesGespraech`, `beiEntlassungDurchsuchen`, `vorEntlassungUntersuchen`, `sicherheitsbehoerdeVerstaendigen`, `anstaltsleiterVeranlasst`, `besondereBedachtnahme`, `geldGutschreiben`, `ergehtMitBeschluss`, `saeumnisbeschwerdeBefugnis`, `aufsichtsrechtAnrufen`, `anordnungDurchVollzugsgericht`, `dauerBestimmen`, `gleichBedingterEntlassung`, `bewaehrungshelferBestellen`, `gerichtPruefen`, `ueberstellenNachFestnahme`, `unverzueglichUeberAnhaltungEntscheiden`, `fremdenbehoerdeInformieren`, `ueberAbschiebungInformieren`, `krankengeschichtenFuehren`.

### Geänderte Signaturen (gegenüber dem geprüften Stand)

`identitaetFeststellen`, `alsStrafgefangenerAufnehmen` (ohne Strafzeit); `anhaltungZulaessig` (zwei Eingaben mehr); `anordnungsdauerZulaessig`, `anstaltDerKrisenintervention`, `vorDerEntscheidungHoeren` (Stichtag, die letzten zwei `Option`); `behandlungAuftragen` (zwei `Wertung`); `berichtPflicht` (Eingabe mehr); `klassifizierungRechtzeitig`, `pruefungRechtzeitig`, `einleitungDerUeberstellung`, `ueberVierWochen`, `fortsetzungZulaessig`, `vorlaeufigAbsehen` (§ 133b), `anmeldefristEnde`, `abschriftZustellen`, `ausfuehrungRechtzeitig`, `rechtskraftNachFristablauf` (`Option`).

### Prüfungen und Mutation

Geänderte Module samt Aufrufern mit `--wfail` gebaut; Quellen, Zitate, Hinweise, Stellen (streng), Kernlogik, Hash und die Selbsttests zu RIS und Gesetzen grün. Kein Gate, kein Vollbau, keine Link-Prüfung. Mutation der geänderten und neuen Definitionen: 234 gültige Mutanten, 222 getötet, 12 überlebt, alle gleichwertig: fünf vertauschte ‚und‘/‚oder‘, eine Funktion durch eine gleiche ersetzt, `jeWertung` mit dem jeweils gleichen anderen Fall, fünfmal der Karfreitags-Schalter bei `avg33`/`zpo126`.

### Offen (nicht Teil der Befunde)

Danach ergänzt:

* `vorEntlassungUntersuchen` nimmt jetzt die Strafzeit entgegen und beachtet § 156 Abs 2 Satz 2 (`stvgUntersuchungVorEntlassung`).
* Die Köpfe von `Entlassung` und `Klassifizierung` nennen die Strafzeitgrenzen zu den §§ 134, 135 und 146.
* § 156 ist vollständig zugeordnet: Entlassung bei Strafzeit bis zwei Wochen und bis zu einem Monat (`stvgEntlassungKurzeStrafe`).

## Gate

Volles Gate am 24. Dezember 2026 auf `a5023513d`: alle Spalten 0; die Negativkontrollen wurden übersprungen, weil kein Prüfcode geändert ist. Der erste Lauf auf `bb64cca85` war nur bei den Stellen rot: § 156 war erst teilweise zugeordnet; das ist behoben.
