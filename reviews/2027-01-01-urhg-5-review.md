# Review Urheberrechtsgesetz Paket 5 (§§ 24 bis 40h), Branch `urhg-5`, Stand 2b85a4df8

Inoffiziell, keine Rechtsauskunft.

**Zahl je Klasse:** K1: 3 · K2: 13 · K3: 6 · K4: 7

**Vor dem PR beheben:** alle K1 (1–3), aus K2 die Nummern 4–10 und 13, aus K4 die Nummer 1 (§ 40b im Befund).

## K1 (falsches Rechtsergebnis)

**1. Vergütungsanteile bei älteren Filmen.** `UrhG/Filmwerke.lean:102` `haelfteProzent`, `:111` `kabelanteil`, beide ohne Datum.
Art VI Abs 2 BGBl. Nr. 151/1996: „Für andere gewerbsmäßig hergestellte Filmwerke, die nach dem 31. Dezember 1969 veröffentlicht worden sind, gelten die §§ 38 und 39 UrhG … mit der Maßgabe, daß dem Urheber der folgende Anteil an den gesetzlichen Vergütungsansprüchen zusteht: … beträgt ab dem Jahr 2005 33%.“ Abs 3 gibt am Kabelentgelt denselben Anteil, ohne Vorbehalt einer anderen Vereinbarung.
Die Funktionen liefern für jeden Film 50 % bzw. ein Drittel (oder den vereinbarten Satz). Für vor 1970 veröffentlichte Filme gilt altes Recht (RS0114827: cessio legis auch für die Vergütungsansprüche bis zur Novelle 1996).
Vorschlag: Aufnahmebeginn und Veröffentlichungsjahr als Eingabe; 33 % für Aufnahmebeginn bis 31.12.1995 und Veröffentlichung ab 1970, für ältere `none`. Das Verhältnis zu § 38 Abs 1 Satz 5 in der Fassung 2015 ist nicht ausdrücklich geregelt (als Zweifel vermerken).
Dazu: Von 1996 bis 30.9.2015 enthielt § 38 Abs 1 den Vorbehalt „und der Filmhersteller mit dem Urheber nichts anderes vereinbart hat“. Ob solche Abreden weitergelten, ist ebenfalls als Zweifel zu vermerken.

**2. § 29 bei Datenbankwerken.** `UrhG/Werknutzungsrechte.lean:257-279` (`Sonderfall`, `aufloesbar`).
§ 40f Abs 3: „Die §§ 40b und 40c gelten für Datenbankwerke entsprechend.“ § 40c Satz 2: „Die Vorschriften des § 29 gelten für Werknutzungsrechte an Computerprogrammen nicht.“
`Sonderfall` kennt Datenbankwerke nicht, die Funktion sagt `.besteht`. Vorschlag: Merkmal `datenbankwerk`; in der Antwort zur Buch-/Verlagsfrage mitnennen.

**3. Frage „einfach weitergeben?“** `Fragen/UrheberrechtVertraege.lean:37`.
Als Wege ohne Einwilligung nennt die Antwort nur die vorherige Abrede und den Unternehmensübergang. § 28 Abs 2 fehlt: Ohne Ausübungspflicht und ohne andere Abrede sind auch Rechte an bestellten Sprachwerken oder Hilfsarbeiten und an bestellten oder im Dienst eines Unternehmens geschaffenen Fotos und Werken des Kunstgewerbes ohne Einwilligung übertragbar. Gerade bei der gefragten Konstellation („Auftraggeber“) ist das „Nein“ dann falsch. Vorschlag: Ausnahme in einem Satz ergänzen und belegen (`einwilligungNoetig (.sorteDesAbs2 …) = nein`).

## K2 (unehrlicher Typ, Schluss aus Schweigen, Widerspruch)

**4. `nennungVerlangbar` sagt bei alten Filmen `offen`.** `Filmwerke.lean:147`. Art VI Abs 2 erstreckt §§ 38 und 39 auf nach 1969 veröffentlichte Filme; die Nennung berührt die Maßgabe nicht. Der Modulkopf (`:50`) zitiert außerdem „Art VII“; richtig ist **Art VI** (Art VII betrifft die Satellitensendung). Die dortige Angabe („gelten für Filme mit Aufnahmebeginn nach dem 31. Dezember 1995“) ist unvollständig.

**5. `herstellerRechtImZweifel` sagt vor dem 1.10.2015 `offen`.** `Filmwerke.lean:89-91`. Das Modul zitiert selbst RS0129244 (4 Ob 184/13g, im Volltext gelesen): Schon die alte Fassung begründet eine widerlegbare Vermutung zugunsten des Filmherstellers. Vorschlag: auch dafür `folgtWenn …`.

**6. „Gewerbsmäßig hergestellt“ fehlt.** §§ 38 bis 40 sind Sondervorschriften für gewerbsmäßig hergestellte Filmwerke. Nur `nennungVerlangbar` prüft das. `herstellerRechtImZweifel` gibt auch beim privaten Video `.besteht`; ebenso betroffen: `haelfteProzent`, `kabelanteil`, `vermutetHersteller`, `filmRechtOhneEinwilligung`. Vorschlag: Eingabe oder ausdrückliche Annahme.

**7. Datenbankkopien doppelt und abweichend.** `Datenbankwerke.lean:100` `privatkopie`, `:110` `forschungskopie`.
`privatkopie` prüft weder § 42 Abs 5 noch Abs 8 und sagt `.besteht` auch bei offensichtlich rechtswidriger Vorlage oder ganzem Buch; `Nutzung.pruefePrivatkopie` verneint dort (`abs5Wirksam`, `abs8Einwilligung`). `forschungskopie` fehlt „zum eigenen Gebrauch“ (§ 42 Abs 2) sowie Abs 5/8, die `Vervielfaeltigung.forschungskopieGreift` rechnet; der Kommentar sagt das zwar, das Ergebnis bleibt aber `.besteht`. Vorschlag: auf die vorhandenen Bausteine zurückführen oder streichen und verweisen.

**8. `wiedergabeVorbehalten nein ja = nein`.** `Datenbankwerke.lean:77`. § 40g sagt nichts über andere Werke; deren öffentliche Wiedergabe ist nach anderen Bestimmungen vorbehalten. Richtig: `offen` bzw. `nichtAusDieser`.

**9. `dienstgeberRechtDatenbankwerk` vor 1998 `offen`.** `Datenbankwerke.lean:72`. Art IV Abs 1 BGBl. I Nr. 25/1998: „Die §§ 40f bis 40h … gelten auch für Datenbankwerke, die vor dem 1. Jänner 1998 geschaffen worden sind.“ Damit gilt § 40f Abs 3 samt § 40b jedenfalls für Werke ab 1.3.1993 (davor ist `offen` vertretbar).

**10. § 37g nur zum Teil berücksichtigt.** `FaireVerguetung.lean`: `angemessen`, `pauschaleSteht`, `gratisErlaubt`, `auskunftVomDritten`, `verzichtWirksam`, `zwingendAnwendbar`, `anwartschaftVerfuegbar` haben keine Eingabe „Computerprogramm“, und der Modulkopf setzt ausdrücklich auch Programme voraus. `angemessen` kann so beim Programm `nein` sagen, `auskunftVomDritten` `.besteht`, obwohl §§ 37b bis 37f nicht gelten. Vorschlag: Eingabe oder Annahme „kein Computerprogramm“.

**11. `anderesVereinbart` bedeutet je Weg das Gegenteil.** `Werknutzungsrechte.lean:137-142`. Bei `.sondernachfolge` heißt `ja` „Einwilligung abbedungen“, bei `.mitUnternehmen` und `.sorteDesAbs2` „Einwilligung vorbehalten“. Wer vorab freie Übertragung vereinbart hat und `.mitUnternehmen` wählt, bekommt „Einwilligung nötig“. Eine Abrede nach § 27 Abs 2 wirkt auch nicht, wenn bei `.sorteDesAbs2` die Sorte nicht erfüllt ist. Vorschlag: zwei getrennte Eingaben.

**12. Verzicht nach § 29 Abs 3.** `Werknutzungsrechte.lean:297` `verzichtBindet` gibt `true` allein aus dem Zeitablauf, auch wenn kein oder nur ein kürzerer Verzicht erklärt wurde (der Name sagt mehr als bewiesen). `aufloesbar` hat umgekehrt keine Eingabe für einen wirksamen Verzicht und sagt trotz eines solchen `.besteht`.

**13. § 40c Satz 2 ohne Stichtag.** `Sonderfall.computerprogramm` sperrt § 29 auch bei vor dem 1.3.1993 geschaffenen Programmen; Art II Abs 5 BGBl. Nr. 93/1993: „Die §§ 40b und 40c … gelten nicht für Computerprogramme, die vor dem 1. März 1993 geschaffen worden sind.“ `UrhG/Computerprogramme` beachtet das.

**14. `umfasst` widersprüchlich bei `offen`.** `Lizenzen.lean:137`. `einzelnBezeichnet = offen`, Arbeitsverhältnis `ja`, Zweck `ja`, Vertrag 2027 ergibt `ja`; im `nein`-Fall ergibt dieselbe Lage `offen`. Die Lesarten stimmen also nicht überein.

**15. Zweifelsregeln uneinheitlich.** `Auslegungsregeln.lean:75-87`: `mitgewaehrt (.tontraeger nein) ja = offen`, obwohl Vereinbartes jedenfalls mitgewährt ist. `eigentumGibtNutzung offen = nein`, dagegen `mitgewaehrt … offen = offen`.

**16. `klauselUnwirksam offen ja = nein`.** `Computerprogramme.lean:170-173`: `nein` aus unbekanntem Verzicht. Die eigene Zeile `klauselUnwirksam ja ja = ja` zeigt, dass sich die Eingaben nicht ausschließen.

Kleiner, mit zu beheben: `exekutionGesperrt (.herstellungsmittel ja ja) = nein` (`Lizenzen.lean:270`). § 25 Abs 5 erlaubt die Exekution nur „mit diesem“ (dem Vervielfältigungsrecht), das nach Abs 1 selbst entzogen ist, außer beim Filmhersteller (§ 40 Abs 1). Belegt ist höchstens `offen`.

## K3 (fehlende Prüfung)

1. `dekompilieren`, `freieNutzung`: EuGH C-13/20 (Fehlerberichtigung durch Dekompilieren ohne die Bedingungen der Interoperabilitäts-Ausnahme) fehlt, ebenso C-166/15 (Sicherungskopie beim Weiterverkauf).
2. `auskunftGeschuldet` (`FaireVerguetung.lean:204`): `tag` ist nicht erklärt. Bei Altverträgen kommt es nach § 116 Abs 16 Satz 2 auf die Nutzungshandlung an; ein Auskunftstag nach dem 7.6.2022 für Nutzungen davor ergäbe `.besteht`.
3. `haftet .veraeusserer .entgelt` sagt `.besteht`; für die Zusatzvergütung nach § 37c entfällt nach dessen Abs 1 Satz 3 die Haftung des Veräußerers.
4. § 40f Abs 3 trägt den `@key`, gerechnet wird nur § 40b; die Übertragung ohne Einwilligung nach § 40c fehlt für Datenbankwerke.
5. `urheberDarfNutzen` sagt `nein`, auch wo §§ 31a, 34 bis 37a dem Urheber die Nutzung lassen (keine Eingabe).
6. RS0118986 (Anteil an Kabel- und Satellitenvergütungen, mit eigenem Aufnahmestichtag) und RS0114827 sind nicht verarbeitet; sie gehören zu Befund 1.

## K4 (Text)

1. `site/beitraege/befunde/UrhG.md` (Gebrauchtsoftware): belegt mit „§ 40b“, das ist die Dienstnehmerregel. Gemeint wohl § 40d, oder nur § 16 Abs 3 und C-128/11.
2. `site/beitraege/fristen/UrhG.md`, Zeile § 27: „Ihr Werknutzungsrecht“ gehört nicht dem Urheber; besser „die Übertragung des Werknutzungsrechts an Ihrem Werk“.
3. Frage Logo: Das für ein Logo Wichtigste fehlt, obwohl der Code es rechnet: Ist der Auftrag nur bei Alleinnutzung sinnvoll, ist ein Werknutzungsrecht mitvereinbart (RS0077654 Satz 2).
4. Frage und Befund Weiterverkauf: Die Zustimmung „im EWR“ fehlt in der Antwort (der Satz verlangt sie; der Befund nennt sie). Ein Hinweis, dass die Sicherungskopie nicht anstelle des Originals mitverkauft werden darf (C-166/15), wäre nützlich.
5. § 37a Satz 2 wird in `zweitverwertung` als Voraussetzung gerechnet; bei § 31a Abs 1 Satz 4 begründet das Modul, dieselbe Pflicht sei keine Voraussetzung. Angleichen oder Zweifel nennen.
6. `Nutzung.lean:107-113`: die `@nicht-modelliert` zu § 40d Abs 2 bis 4 und § 40h Abs 3 sind überholt; § 40d Abs 1 und § 40h Abs 1 tragen in zwei Modulen `@key`.
7. Frage „Buch“: gilt nur beim Werknutzungsrecht, nicht bei bloßer Bewilligung. Frage „mehr verlangen“: Der Ausschluss greift, wenn die Vergütung nach der Regel „bestimmt worden ist“, nicht schon wenn eine Regel „anwendbar“ ist.

## Wortvergleich

| Modul | stimmt mit dem Text | Abweichung |
| --- | --- | --- |
| Lizenzen | `bewilligungBleibt`, `rechtAusAuftrag`, `formmangel`, `widerruf` (samt Abs 3, drei Monate), `nutzerGedeckt`, `anbieterGedeckt`, `vertragshilfe`, Exekution Abs 1 bis 4 | 14, Herstellungsmittel |
| Werknutzungsrechte | `klagebefugt`, `einwilligungNachAufforderung`, `haftet` (bis auf K3 3), `abredeUnwirksam`, `unbestreitbar` (14 Tage), Merkmale § 29 Abs 1, 2, § 30 Abs 1 | 2, 11, 12, 13 |
| PauschalUndInsolvenz | `kuendbar` (fünf Jahre, Folgetag), `kuendigungsfristMonate`, `vertragFuerWerkBeendet`, `beginn`, `anderweitigVerwertbar` samt Ausnahmen, `ruecktrittUrheber`; Stichtage 1.1.2022 (Kundmachung 31.12.2021) und § 32 ab 1.8.2010 bestätigt | `verlagsWahlrecht` ohne Eingabe für das ausschließliche Recht; `erstreckt` zählt auch eine Abrede nach Ablauf der 15 Jahre (unsicher, ob zulässig) |
| Auslegungsregeln | `gesamtausgabeBleibt`, `ausschliesslichesErloschen` (Jahresgrenzen richtig), `bildprobeBleibt`, `darfAnderweit`, `verlegerVerpflichtet`, `erloschenErklaerbar`, `zweitverwertung` (Merkmale vollständig) | 15; in `erloschenErklaerbar` sind beide Zweige von `versaeumt` gleich |
| FaireVerguetung | `angemessen` (Vorrang KV), `nachverguetung` samt Abs 2 und Altverträgen, `schuldner`, Auskunft mit Gegenausnahme nur bei Z 1, `auskunftsumfang`, Rechtswahl, `ausgenommenNach37g` | 10 |
| Filmwerke | `unmittelbarGeltendmachbar`, `vermutetHersteller`, `einwilligungGenannteNoetig`, `urheberEinwilligungFuerBearbeitung`, `giltAlsHersteller`, § 40 Abs 2, 3 (Wortlaut) | 1, 4, 5, 6 |
| Computerprogramme | `geschuetztesProgramm`, `dienstgeberRecht`, `freieNutzung`, `dekompilieren`, `verwendungVerboten`, `gebrauchtverkauf` | 16 |
| Datenbankwerke | `istDatenbank`, `istDatenbankwerk`, `notwendigeNutzung` | 7, 8, 9 |

Übergangsrecht: 1993 (Art II Abs 5), 1998 (Art IV) und 2021 (§ 116 Abs 13, 16) sind richtig wiedergegeben, abgesehen von den Befunden 9 und 13; 1996 (Art VI) nicht (1, 4). Der Zweifel zu Art IV Abs 3 der Novelle 1998 ist zu Recht vermerkt. 2003: Kopien vor dem 1.7.2003 richtig als `offen`.

## Fragen, Befunde, Fristen

* Angestellte/Software: in Ordnung (RS0133442, 4 Ob 182/20y bestätigt; dort wurde beim Gesellschafter-Geschäftsführer eine schlüssige Einräumung angenommen, das wäre ein nützlicher Halbsatz).
* Logo: K4 3. Weitergeben: K1 3. Buch: K4 7, Befund 2. Mehr verlangen: K4 7. Artikel: in Ordnung. Sicherungskopie: in Ordnung. Weiterverkauf: K4 4.
* Befund Pauschale nach 15 Jahren: in Ordnung. Befund Gebrauchtsoftware: K4 1.
* Fristenzeilen § 27 (2 Monate) und § 29 Abs 4 (14 Tage): Dauer, Beginn, Folge richtig; K4 2.
* Naheliegende fehlende Fragen: Darf mein Verlag aus dem Buch eine Übersetzung oder ein Hörbuch machen (§ 33)? Ich bin pauschal abgefunden worden, darf ich nach 15 Jahren selbst verwerten (§ 31a)? Ich habe an einem Film mitgewirkt, wem gehören die Rechte und was steht mir zu (§§ 38, 39)?

## Zitate, `stand/`, Werkzeuge

`stand/` enthält alle 36 Paragraphen des Pakets. `stellen.py --streng` auf den acht Modulen: 0 Fehler, 0 Warnungen (91 Absätze, 174 Sätze). `hinweise.py`: 0/0. `zitate.py --offline`: OK, aber 3 Dokumente ohne Text im Zwischenspeicher, die betroffenen Dateien sind damit nicht geprüft. VwGH (§§ 37b, 38, 40b) und VfGH (§§ 38, 40d), Rechtssätze zur Norm: keine Treffer.

## Nicht geprüft

Bau, Mutation, Gate; `vorpruefung.py`, `kernlogik.py`, `stellen.py` über das ganze Repo, Suche nach doppelten Sätzen. Erläuterungen zur Novelle 2021 und 2015. EuGH C-128/11, C-406/10, C-13/20, C-166/15 nicht selbst nachgelesen (Aussagen dazu aus Vorwissen bzw. der Darstellung im Modul, vor Übernahme prüfen). Volltexte außer 4 Ob 184/13g und 4 Ob 182/20y. Keine eigenen Nachsuchen in der Justiz zu §§ 24 bis 40b; Rechtssätze nur stichprobenweise gegen das Material. Wortlaut der Zitate in den Modulköpfen nicht Zeichen für Zeichen verglichen.
