# Review UGB Paket 16 (§§ 710 bis 743 mit § 739a), Stand 997037309

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

**Urteil: nach kleinem Fix.** Klasse 1: 3 · Klasse 2: 3 · Klasse 3: 1 · Klasse 4: 6.

## Befunde

1. **Klasse 1, Art 1 beider Übereinkommen**, `UGB/ZusammenstossHaftung.lean:91` und `UGB/BergungHilfeleistung.lean:170`. `regime` prüft den sachlichen Anwendungsbereich nicht. Zwei Binnenschiffe aus Vertragsstaaten ergeben `.uebereinkommen`; `haftung` rechnet dann Art 3 (auch Reederverschulden). Art 1 Zusammenstoß erfasst nur „Seeschiffe“ oder „Seeschiffen und Binnenschiffen“, Art 1 Bergung Seeschiffe samt Sachen, Fracht, Überfahrtsgeld sowie Dienste zwischen See- und Binnenschiffen. **Richtig:** eigener Parameter ‚ein Seeschiff ist beteiligt‘ (`nein` → nicht Übereinkommen, `offen` → `.offen`). Mitprüfen: `titelAnwendbar` gibt `.ja` schon bei `binnenschiffBeteiligt = .ja`, also auch bei zwei Binnenschiffen; § 739 Abs 1 sagt nur, dass ein Binnenschiff beteiligt sein darf.
2. **Klasse 1, Art 11**, `UGB/ZusammenstossHaftung.lean:91`. Bei `kriegsOderStaatsschiff = .ja` liefert `regime` `.unternehmensgesetzbuch`, auch wenn kein Beteiligter aus Österreich ist (`regime .ja .ja .nein`, im Satz festgeschrieben). Art 11 schließt nur das Übereinkommen aus; welches nationale Recht gilt, ist Kollisionsrecht (§ 48 IPRG; OGH 2 Ob 10/94 wendet für den Kapitän italienisches Recht an). Beim Nichtvertragsstaatsschiff sagt das Modell richtig `.offen`. **Richtig:** `.ja` nur dann UGB, wenn alle aus Österreich sind, sonst `.offen`.
3. **Klasse 1, § 725 Satz 3 (`p725/t1/satz3`) und § 731 Abs 3 Satz 2**, `UGB/HavereiSicherheitDispache.lean:113`. `pfandrechtGeltendZuMachen` gibt `.ja` (‚geltend zu machen‘), sobald eine Voraussetzung des Satzes 3 fehlt. Satz 3 ist nur ein Ausschluss. Außerdem verweist § 731 Abs 3 Satz 2 auf das Verfrachterpfandrecht, und nach § 623 Abs 2 besteht dieses nach der Ablieferung nur, „sofern es binnen dreißig Tagen nach der Beendigung der Ablieferung gerichtlich geltend gemacht wird und das Gut noch im Besitze des Empfängers ist“. Ausgeliefert, kein Dritter, nie geklagt ergibt heute `.ja`. **Richtig:** nur `.nein` oder `.offen`, oder § 623 Abs 2 mitrechnen (`ZeitfrachtPfandrechtVerfrachter.pfandrechtNachAblieferung`). Die `@nicht-modelliert`-Begründung zu `p731/abs3/satz2` (‚gerechnet in …‘) trägt nur, wenn das Ergebnis hier daran anschließt. Das Verhältnis von § 725 Satz 3 (Dritterwerber) zu ‚Besitz des Empfängers‘ als Wortlautfrage nennen.
4. **Klasse 2, § 736 Abs 2 Satz 1 (`p736/abs2/satz1`)**, `UGB/ZusammenstossHaftung.lean:191`. Bei gemeinsamem Verschulden und `Schwere.nichtBeurteilt` ist auch der Personenschaden ganz `.offen`. Die Gesamtschuld gegenüber dem Verletzten hängt nicht vom Verhältnis ab. **Richtig:** Außenhaftung in voller Höhe ausgeben, nur den Innenausgleich offen lassen. Dasselbe bei `festgesetzt 0 0`. Grenztest fehlt.
5. **Klasse 2, § 730 (`p730/t1`)**, `UGB/HavereiSicherheitDispache.lean:206`. `auslaufenGehindert730` kennt die Voraussetzung ‚das Schiff schuldet Beiträge‘ („Für die von dem Schiffe zu leistenden Beiträge“) nicht und sagt auch ohne jeden Schiffsbeitrag `.ja`. § 731 hat den entsprechenden Parameter (`gueterMitBeitraegen`). **Richtig:** Parameter ergänzen.
6. **Klasse 2, §§ 716, 724 Abs 1**, `UGB/HavereiVerteilung.lean` (`verteile`). Sinkt durch Verluste die Summe der Verteilungswerte unter den Schaden, weist das Modell Beiträge über dem Wert ohne Ausfall aus. Beispiel: Schaden 148 000, Werte 0 / 0 / 90 000 / 30 000 ergibt 111 000 und 37 000. § 724 nennt keine Obergrenze, § 726 Abs 1 aber auch keine persönliche Schuld. `beitrag_hoechstens_wert` setzt den Fall voraus weg. **Richtig:** Überschuss als Ausfall ausweisen oder `offen`, mindestens im Doc und als Wortlautfrage sagen.
7. **Klasse 3, § 743 (`p743/t1`)**, `UGB/BergungHilfeleistung.lean:108/149`. `mehrereSchiffeDesselbenReeders` wird von `anspruch` nie gelesen. `gleicher_reeder_743` ist deshalb für jeden Wert wahr und beweist nichts; der `@key` nennt eine Definition, in der die Stelle nicht vorkommt. Inhaltlich ist ‚steht nicht im Weg‘ richtig. **Richtig:** Feld und Satz streichen und § 743 mit Begründung führen, oder eine eigene Funktion, in der der gleiche Reeder als möglicher Einwand auftritt. Ähnlich dünn: `giltHavereiRecht` (§ 733) spricht nur die Liste nach.
8. **Klasse 4, Bergungsübereinkommen**, `UGB/BergungHilfeleistung.lean:12` und Paketbericht. ‚Art 2 bis 5 entsprechen den §§ 741 bis 743‘ verschweigt: Art 1 unterscheidet nicht zwischen Hilfe und Bergung; Art 3 spricht vom Verbot ‚des Schiffes‘, nicht des Schiffers; Art 5 vom selben Eigentümer, nicht Reeder; den Ausschluss der Besatzung (§ 742 Abs 2) hat der Text nicht; Art 14 (Fassung 1977) erfasst auch Kriegs- und Staatsschiffe; Art 9 (gerettete Personen, Anteil der Lebensretter) fehlt. `anspruch` liest `regime` nicht: Im Übereinkommensfall kommt still die UGB-Antwort. Der Bericht sagt, Abweichungen seien im Ergebnis sichtbar; bei der Bergung stimmt das nicht.
9. **Klasse 4, Zuständigkeit zu § 729**, `UGB/HavereiSicherheitDispache.lean:15`. ‚§ 149 FGG außer Kraft‘ ist richtig. Es fehlen: § 104a JN (sachlich sind mangels anderer Regel die Bezirksgerichte zuständig) und das geltende Binnenschiffahrtsgesetz (dRGBl. S 868/1898) § 87, das für die Binnen-Dispache die Bestellung durch das Amtsgericht regelt und den für ‚Binnen- oder Seeschiffahrt‘ ein für allemal bestellten Dispacheur nennt. Offen ist für die See nur die örtliche Zuständigkeit. **Kein Befund für die Webseite.**
10. **Klasse 4, § 739a**, `titelAnwendbar`. Der Stichtag 1. 1. 2007 steht nicht in § 739a, sondern in § 906 Abs 14 UGB (HaRÄG-Fassung). Im Kopf nennen.
11. **Klasse 4, § 719 Z 4 und § 723 Abs 3**, `UGB/HavereiVerteilung.lean:106/158`. Bei Z 1 und Z 2 zieht das Modell Fracht, Zölle und Kosten ab, bei `.havereibeschaedigt` erwartet es den Nettowert; das Doc sollte ‚nach Abzug‘ sagen. `beitragswert708` hat mit `wertCent` einen zweiten Wert, den der Text nicht kennt; das Doc sagt ‚der gerettete Wert‘, gerechnet wird das Minimum.
12. **Klasse 4, Rechtsprechungsabsatz**, `UGB/ZusammenstossHaftung.lean:43`. RS0033348 und RS0033358 führen § 735 HGB nur in den Normen; der Satz ‚als Parallele zur beschränkten Haftung‘ steht so nicht im Text (RS0033358 handelt von § 3 BinnSchG, ohne die Beschränkung zu nennen). Zu 2 Ob 10/94: Das eigene Verschulden des Reeders war nicht Gegenstand (Fehler des Kapitäns); die Aussage stützt sich auf ein BGH-Zitat.
13. **Klasse 4, § 710 Abs 1, 2 und Namen.** ‚Die Zählung des Jahrestags regelt der Text nicht‘: § 902 Abs 2 ABGB wäre zu erwägen (Ende am zahlenmäßig entsprechenden Tag, der Jahrestag läge dann noch im Jahr). `offen` ist vertretbar, die Frage sollte aber genannt werden. `seiteNach737` trägt den `@key` zu § 737, der eigentliche Ausschluss wird in `haftung` gerechnet. Die Satznamen `verteilung_summe` (Modultabelle) und `ladung_beispiele` gibt es schon in anderen Modulen.

RIS-Schreibfehler: keine aufgefallen (nicht gezielt gesucht).

## Werkzeuge

* `stellen --streng`: 65/65 Absätze, 81/81 Sätze, 0 Fehler, 0 Warnungen.
* `hinweise` (auch `--nur-fehler`): 0 Fehler, 0 Hinweise, 1 Rechtssatz-Zitat geprüft. Den toten Parameter aus Befund 7 findet es nicht (Strukturfeld).
* `zitate_gate`: keine neuen Fehlzitate gemeldet (1514, Bestand 1581; 240 Dateien offline übersprungen).
* `kernlogik`: 0 harte Verstöße, 2 Warnungen in fremden Modulen.
* `doppelte-saetze`: `ladung_beispiele`, `verteilung_summe` (Befund 13). `spannung-namen`: ohne Ausgabe. Spannungen gibt es keine, daher keine ‚Art‘ zu prüfen.
* Mutation: nicht gelaufen (VM-Last). Die Zahlen des Paketberichts sind ungeprüft.
* **Befunde** stehen in allen fünf Modulköpfen und sind verständlich. Fehlende Grenztests: Befunde 4, 5, 6; 29. Februar bei § 710.

## Wortvergleich (eigene Tabelle)

| Funktion | Stelle | Ergebnis |
| --- | --- | --- |
| `nochKeinVollesJahr`, `vollerBetragMassgebend` | § 710 Abs 1, 2 | stimmt (Befund 13) |
| `abzugsTeiler`, `nachAltNeu` | § 710 Abs 3 | stimmt (1/3, 1/6, nichts; Spanne) |
| `verguetung710` | § 710 Abs 4, 5 | stimmt; Untergrenze null ist Lesart, ausgewiesen |
| `preis711` | § 711 Abs 1, 2 | stimmt |
| `verguetungAufgeopfertCent` | § 711 Abs 3 | stimmt |
| `zaehltAlsAufgeopfert` | § 711 Abs 4 | stimmt |
| `verguetungBeschaedigtCent` | § 712 | stimmt (ohne Fracht) |
| `nachVorschaedenCent` | § 713 | stimmt |
| `ermittlungsort714` | § 714 | stimmt (nur Ort) |
| `frachtVerguetung715` | § 715 | stimmt |
| `verteile`, `verteilungswert` | §§ 716, 724 Abs 1 | Befund 6 |
| `zahlungUndAusfall` | § 724 Abs 2 | stimmt |
| `schiffBeitragswert` | § 717 | stimmt |
| `ladungsgutBeitragswert` | §§ 718, 719, 732 Abs 2 Satz 2 | stimmt; Z 4 Befund 11 |
| `geworfeneGueterBeitragen` | § 720 | stimmt |
| `frachtBeitragswert`, `ueberfahrtsgeldBeitragswert` | § 721 | stimmt (2/3 der Summe aus Z 1 und Z 2; Abs 2 ohne 2/3) |
| `wertNachSpaetererForderung` | § 722 | stimmt |
| `verguetetNach723`, `beitragswert723`, `beitragspflichtig723` | § 723 Abs 1, 2, 4 | stimmt (Wertsachenregel nur für Abs 1, ausgewiesen) |
| `beitragswert708` | § 723 Abs 3 | Befund 11 |
| `sicherung725` | § 725 Satz 1, 2 | stimmt |
| `pfandrechtGeltendZuMachen` | § 725 Satz 3 | Befund 3 |
| `persoenlicheHaftungCent` | § 726 | stimmt (Minimum aus Beitrag, Wert bei Auslieferung, Leistbarem) |
| `verteilungsort727`, `schifferVerantwortlich728`, `beteiligterKannBetreiben` | §§ 727, 728 | stimmt |
| `dispacheur729`, `mitzuteilendeUrkunden` | § 729 | stimmt |
| `auslaufenGehindert730` | § 730 | Befund 5 |
| `auslieferungVerboten731`, `schifferPersoenlichVerantwortlich731` | § 731 Abs 1 | stimmt; die Höhe (‚für die Beiträge‘, ohne Wertgrenze des § 726) wird nicht ausgegeben |
| `anordnungDesReeders731`, `pfandrechtAusgeuebt731` | § 731 Abs 2, 3 Satz 1 | stimmt (Lesart ‚Ladungsempfänger‘ ausgewiesen) |
| `nachHavereiGrundsaetzenZuTragen`, `verlust732Cent` | § 732 | stimmt |
| `giltHavereiRecht` | § 733 | stimmt, ohne Gehalt (Befund 7) |
| `haftung`, `anteile736`, `seiteNach737` | §§ 734 bis 737 | §§ 734, 735, 736 Abs 1, 737 stimmen; Befund 4 |
| `gilt738` | § 738 | stimmt |
| `titelAnwendbar` | §§ 739 Abs 1, 739a | Befunde 1, 10 |
| `regime` (beide) | Art 1, 11, 12 / 15 | Befunde 1, 2; Art 12 und 15 sonst richtig |
| `rettung740`, `binnenschiffGleichgestellt740` | § 740 | stimmt |
| `verbotSperrt`, `schlepperSperrt`, `anspruch` | §§ 741 Abs 1, 742 | stimmt; § 743 Befund 7 |
| `gedeckelterLohnCent` | § 741 Abs 2 | stimmt |

## Satz für Satz

In Ordnung: §§ 710, 711, 712, 713, 714, 715, 717, 718, 720, 721, 722, 726, 727, 728, 729, 732, 734, 735, 737, 738, 740, 741, 742. Mit Befund: § 716 (6), § 719 (11), § 723 (11), § 724 (6), § 725 (3), § 730 (5), § 731 (3), § 733 (7), § 736 (4), § 739 (1), § 739a (10), § 743 (7).

## Zusatzfragen

**1. § 710** (K Kosten, E Erlös; nie unter null; Schiff unter einem Jahr macht jeden Teil ‚voll‘)

| | Schiff jung | Schiff alt |
| --- | --- | --- |
| Schiff im Ganzen | K − E | 2/3 K − E |
| Teil neu (< 1 Jahr) | K − E | K − E |
| Teil gebraucht | K − E | 2/3 K − E |
| Ankerkette | K − E | neu K − E, sonst 5/6 K − E |
| Anker | K − E | K − E |

E = 0: kein Abzug; E über dem Rest: 0. Reihenfolge nach Abs 5 richtig. Abs 4 gilt auch beim vollen Betrag (‚ferner‘). Jahrestag: siehe Befund 13.

**2. §§ 711 bis 715.** Fracht geht ab in § 711 Abs 3 (ersparte), § 719 Z 1, Z 2 (und damit Z 4), nicht in § 712; Z 3 übernimmt § 711; § 715 ist die Fracht selbst. § 713 trifft nur §§ 711, 712. § 714 ersetzt nur den Ort; die Zeit (‚Beginn der Löschung‘, bei Schiffsverlust nach § 719 Z 1 ‚zur Zeit … der Bergung‘) ist Eingabe. Eine Vermengung wie im letzten Paket gibt es nicht.

**3. §§ 716 bis 724.** Beispiel des Berichts nachgerechnet: 420 000 / 200 000 / 90 000 / 30 000, Schaden 148 000 → 84 000 / 40 000 / 18 000 / 6 000; Rest 50 000 vorher → 20 000 / 80 000 / 36 000 / 12 000; nachher fehlen 34 000. Stimmt. Eigenes Beispiel, Schaden 100 000: 56 756 / 27 027 / 12 162 / 4 054, Summe 99 999, Rest 1. § 717 nimmt die Vergütung richtig dazu. §§ 718 bis 723 siehe Tabelle. Abrundung mit offenem Rest ist zulässig, weil ausgewiesen. Obergrenze für die übrigen: Befund 6.

**4. §§ 725, 726.** Schiffsgläubigerrechte für Schiff und Fracht, Pfandrecht für Güter: richtig. Guter Glaube nach Auslieferung: Befund 3. § 726: richtig.

**5. §§ 727 bis 731.** Befunde 3, 5, 9. § 731 Abs 2 mit § 512 Abs 2, 3 richtig angeschlossen.

**6. §§ 732, 733.** Voraussetzungen und Höhe (Vergütung nach § 711 abzüglich Befriedigung aus Schiff und Fracht) richtig; § 541 Abs 2 Satz 2 wird zu Recht verdrängt.

**7. §§ 734 bis 739a**

| Ursache | Schiff, Ladung, Reisegut | Tod, Verletzung |
| --- | --- | --- |
| Zufall, höhere Gewalt, ungewiss | kein Anspruch | kein Anspruch |
| eine Besatzung | ihr Reeder 100 % | ihr Reeder 100 % |
| beide Besatzungen | nach Schwere, sonst je 1/2, ohne Gesamtschuld | Gesamtschuld, innen nach Quote |
| nur Zwangslotse (UGB) | kein Anspruch | kein Anspruch |
| Lotse und Pflichtverletzung der Besatzung | wie Besatzung | wie Besatzung |
| Zwangslotse gegen schuldhafte Gegenseite | offen | offen |
| Reeder selbst | UGB offen, Übereinkommen haftet | ebenso |

‚Zwangslotse allein gegen Schuld der anderen Seite‘: `offen` ist vertretbar. § 735 gäbe wörtlich die Haftung des anderen Reeders; ob voll oder gemindert, sagt der Titel nicht, weil § 736 nur Verschulden der Besatzungen teilt. Eigenes Reederverschulden: Im Titel nicht geregelt. Daneben kommen die allgemeinen Regeln in Betracht; für Binnenschiffe OGH 2 Ob 81/76, RS0038230: »Für den österreichischen Rechtsbereich kommen bei einem Zusammenstoß von Binnenschiffen als ersatzpflichtige Personen diejenigen in Betracht, die durch ihr eigenes Verschulden den Schaden herbeigeführt haben (1295 ABGB), sowie, wenn es sich um das Verschulden eines Besatzungsmitgliedes handelt, der Schiffseigner.« Das Doc sollte ‚in diesem Titel nicht geregelt‘ sagen. § 738 richtig.

**8. §§ 740 bis 743.** Bergung gegen Hilfe, ‚Erfolg‘, Verbot mit Rückausnahme, Schlepper, eigene Besatzung: richtig. Deckel auf den ‚zu zahlenden Betrag‘; entstandene Kosten sind nach § 745 Abs 1 Bemessungsfaktor des Lohns, also im Deckel. Für Nebenforderungen außerhalb des Lohns sagt § 741 nichts; nicht weiter geprüft. § 743: Befund 7.

**9. Übereinkommen.** Gelesen: Zusammenstoß Art 1 bis 5, 7, 11 bis 13, Zusatzartikel; Bergung Art 1 bis 5, 9, 13 bis 15; Protokoll 1967 Art 1 bis 3; Kundmachungen BGBl. Nr. 363/1935, 302/1936, 466/1977. Österreich ist danach Vertragspartei. ‚Alle Schiffe aus Vertragsstaaten‘ (Art 12), ‚eines der beiden‘ (Art 15), reiner Inlandsfall und `offen` für Dritte sind richtig gerechnet; Fehler in Befunden 1 und 2. OGH 2 Ob 10/94 (Volltext) trägt: Anwendung bei Schiffen verschiedener Nationalität, Ausnahmen, Haftung des Reeders für den Kapitän, Kapitän selbst nach § 48 IPRG (italienisches Recht). Stand-Dateien: Kurznamen und `indizes` vorhanden, kein `historisch`; § 149 FGG als eigene Gesetzesdatei mit `ausser_kraft` entspricht der Führung anderer aufgehobener Bestimmungen. Ohne Modulverzeichnis braucht es weder `THEMA_GESETZ` noch eine Seite unter `site/gesetze`.

**10. Rechenproben.** Verguetung: Teil alt, K 900, E 300 → 300. Verteilung: siehe 3. Sicherheit/Haftung: Beitrag 100, Wert 80, leistbar 60 → 60. Zusammenstoß: 2 : 1 bei 100 → 66 / 33, Rest 1. Bergung: verlangt 500, Wert 300 → 300.

**11. Nicht modellierte Stellen.** `p739/abs2`: Grund trägt. `p731/abs3/satz2`: Grund trägt so nicht (Befund 3, § 623 Abs 2 gibt eine Frist).

**12. Ergebnistypen.** Befunde 3 (Umkehrschluss), 7 (toter Parameter, Satz ohne Gehalt). `Bool` bei `anBord`, `angeordnet`, `empfaenger`, `wertsache` ist vertretbar. `ermittlungsort714`, `sicherung725`, `pfandrechtAusgeuebt731` benennen nur um, entsprechen aber je einer Stelle.

**13. `@key`.** Gerechnet, außer `p743/t1` (Befund 7), `p737/t1` nur zur Hälfte (Befund 13), `p725/t1/satz3` und `p730/t1` unvollständig (Befunde 3, 5).

**14. Rechtsprechung**

| Nummer | Einordnung | Urteil |
| --- | --- | --- |
| RS0075256, OGH 2 Ob 10/94 | Verschulden auf Seiten des Schiffes | passt (Einschränkung in Befund 12) |
| OGH 2 Ob 42/95 | Seestraßenordnung unter Regattateilnehmern; Übereinkommen 1910 und §§ 734 ff. nicht erörtert | passt |
| RS0033348, OGH 2 Ob 81/76 | Parallele zu § 735 bei beschränkter Haftung | nur in den Normen (Befund 12) |
| RS0033358, OGH 2 Ob 81/76 | ebenso | passt nicht zur Formulierung (Befund 12) |
| RS0038230, OGH 2 Ob 81/76 | Binnenschiffe | passt |
| RS0053983, OGH 4 Ob 63/88 | führt § 737 Abs 2 HGB, betrifft Freihandverkauf | passt |

VwGH nachgeholt (Suche ‚Havarie‘ 6, ‚Seenot‘ 4, ‚Haverei‘, ‚Bergelohn‘, ‚Schiffszusammenstoß‘ 0; VfGH zusammen 0). Gelesen nur an den Fundstellen: VwGH 96/03/0008 (Meldepflicht nach dem Schiffahrtsgesetz), 2000/03/0099 (Kosten der behördlichen Bergung auf der Donau), Ro 2018/05/0019, 2010/03/0173, 91/04/0052, 2001/03/0141. Keiner ändert ein Ergebnis.

**15. Widersprüche.** Keine zu §§ 615, 623, 632, 635 und zu Paket 15 (§§ 704, 705, 708 passen zu §§ 723, 724) gefunden, außer der nicht angeschlossenen Frist des § 623 Abs 2 (Befund 3). Ladeschein, `PfandrechtFrachtfuehrer`, `WertpapierePfandrecht`: nicht einzeln durchgesehen.

## Eigene Mutanten

keine (Auftrag).

## Gegenprobe Offenes Recht

nicht gemacht.

## Nicht geprüft

Kein Build, keine Mutation, kein Gate; die Module und Beispielsätze sind nur gelesen. Französische Fassung der Übereinkommen; ob Art 5 Zusammenstoß in Kraft ist; BgblAuth-Suche zum Übereinkommen 1989; die früheren Fassungen der §§ 734 ff.; die Rechtsprechungsabsätze der Module zu §§ 710 bis 724 (Nulltreffer) nicht nachgefragt.

## Erledigung

Alle 13 Befunde wurden am Normtext geprüft und tragen. Je Befund:

1. `regime` (beide Übereinkommen) hat die Eingabe ‚ein Seeschiff ist beteiligt‘; ohne Seeschiff oder unbekannt ist das Ergebnis `offen`. `titelAnwendbar` ebenso: § 739 Abs 1 sagt nur, dass die Vorschriften auch bei Beteiligung eines Binnenschiffs gelten, und § 740 Satz 2 nennt nur ein dem Handelsgesetzbuch unterliegendes Schiff als Retter eines Binnenschiffs; zwei Binnenschiffe bleiben offen. Damit die Antwort nicht an `haftung` und `anspruch` vorbeigeht, geben beide bei Regime `offen` auch `offen`.
2. Kriegs- oder Staatsschiff: UGB nur bei lauter österreichischen Beteiligten, sonst `offen`.
3. `pfandrechtGeltendZuMachen` rechnet nach der Ablieferung `ZeitfrachtPfandrechtVerfrachter.pfandrechtNachAblieferung` (§ 731 Abs 3 Satz 2, § 623 Abs 2) und den Ausschluss des § 725 Satz 3; die Marke zu § 731 Abs 3 Satz 2 ist jetzt `@key`. Das Verhältnis beider Regeln steht als Wortlautfrage im Kopf.
4. Neuer Ausgang `gesamtschuldInnenOffen`: Außenhaftung voll, Innenausgleich offen.
5. `auslaufenGehindert730` hat die Voraussetzung ‚das Schiff schuldet Beiträge‘; ohne sie `offen`.
6. `verteile` gibt je Gegenstand (Zahlung, Ausfall, Teil über dem Wert) aus; Wortlautfrage im Kopf.
7. § 743: Feld und Satz gestrichen, `@nicht-modelliert` mit Grund. `giltHavereiRecht` steuerte keinen anderen Rechenweg und ist samt Typ gestrichen; § 733 ist `@nicht-modelliert`.
8. Abweichungen im Kopf; `anspruch` liest das Regime, rechnet im Übereinkommensfall Art 3 (ausdrückliches und begründetes Verbot des Schiffes) und gibt für die eigene Besatzung `offen`. Art 9 und Art 14 sind nur genannt. Die Aussage im Paketbericht ist berichtigt.
9. § 104a JN und § 87 Binnenschiffahrtsgesetz am RIS gelesen und im Kopf genannt.
10. § 906 Abs 14 UGB am RIS gelesen und im Kopf genannt.
11. Doc zu § 719 Z 4 sagt ‚nach Abzug‘; `beitragswert708` hat keinen zweiten Wert mehr und schließt an § 708 (`ausserAnsatz`) an.
12. Rechtsprechungsabsatz berichtigt.
13. Jahrestag bleibt `offen`; § 902 Abs 2 ABGB als Wortlautfrage (nicht erneut am RIS gelesen), Grenzbeispiel zum 29. Februar; `seiteNach737` und `haftung` tragen § 737; Sätze umbenannt (`verteilung_716_summe`, `ladung_718_beispiele`, `befreit_723`, `pfandrecht_725_731_ausschluss`).

**Anschlüsse an Paket 15.** Nur § 708 ist verwendet; zu §§ 670, 709 stehen Hinweise im Kopf von `HavereiVerteilung`.

**Offen.** Recht für zwei Binnenschiffe; örtliche Zuständigkeit für die See-Dispache; wer den Teil über dem Wert trägt; Anteil der Lebensretter (Art 9 Bergung).

**RIS.** Mehr als die vorgesehenen 15 Abrufe: 18.

**Mutation** (`-j 1`, alle fünf Module): 339 Mutanten, 299 gültig, 283 getötet, 16 überlebt (alle vertauschte Argumente von `Wertung.und`/`Wertung.oder`, gleichwertig), 40 ungültig.
