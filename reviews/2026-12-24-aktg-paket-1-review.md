# Review AktG Paket 1 (§§ 2 bis 32)

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

**Urteil: nach kleinem Fix.** Drei Befunde der Klasse 1 liegen je in einer einzelnen Funktion.

## Befunde

1. **Klasse 1, § 12a Abs 2 Satz 2** (`p12a/abs2/satz2`), `AktG/Stimmrecht.lean` ab Zeile 147 (`jahr12a`): `offen` kommt auch dort, wo das Stimmrecht nach jeder Lesart besteht.
   * Reihe `(Vorzug, Zahlung)` = (100,0), (100,150), (100,50), (100,150): Das Modell gibt für Jahr 4 `offen`. Der Rückstand aus Jahr 3 (100) wurde aber nicht neben dem vollen Vorzug nachgezahlt (150 < 200). Auch wer das alte Stimmrecht in Jahr 3 enden lässt, muss es in Jahr 4 neu aufleben lassen. Richtig ist `ja`.
   * Auch Jahr 3 (Zahlung deckt den Vorjahresrückstand, nicht den laufenden Vorzug) ist dieselbe Lage wie Jahr 2 bei (100,0), (100,100). Dort gibt das Modell `ja` (Annahme 2), in Jahr 3 `offen`. Das ist widersprüchlich. Der Wortlaut „bis die Rückstände nachgezahlt sind“ spricht von den Rückständen insgesamt.
   * Fix: Bei Vorjahresrückstand > 0 und Zahlung < fällig immer `ja`. Annahme 3, Spannung, Befund und `stimmrecht_endet_mit_nachzahlung` anpassen. Das ist aus dem Wortlaut begründet, eine Entscheidung dazu habe ich nicht gefunden.
2. **Klasse 1, § 25 Abs 5 Satz 2** (`p25/abs5/satz2`), `AktG/PruefungAnmeldung.lean:138` (`ugbAusschlussGrund25`): Verwiesen ist auf die §§ 271 und 271a UGB sinngemäß, gerechnet sind nur § 271 Abs 2 und 3 und § 271a Abs 1.
   * § 271 Abs 1 (Befangenheit) und Abs 4 (Prüfungsgesellschaft) sowie § 271a Abs 3 fehlen. Ein befangener Prüfer ohne Katalog-Grund bekommt `nein`, also eine falsche Entwarnung.
   * § 271a Abs 1 wird ohne jede Größenschwelle angewendet. Im UGB gilt er nur bei fünffach großen Gesellschaften (dort `gruendeAnwendbar`). Ein Mitwirken an Informationssystemen sperrt so auch bei der kleinsten Gründung.
   * Fix: Befangenheit (Abs 1, 4) und Gesellschaftsgründe als Wertungen aufnehmen. Die Anwendung des § 271a „sinngemäß“ als Wertung führen.
3. **Klasse 1, § 10 Abs 4 mit Abs 2 Satz 1** (`p10/abs4`), `AktG/Inhaberaktien.lean:170` (`umwandlungAufVerlangen10`): Die Umwandlung einer nicht voll eingezahlten Namensaktie in eine Inhaberaktie kommt als `besteht` heraus. Nach Abs 2 Satz 1 dürfen Inhaberaktien erst nach voller Leistung ausgegeben werden, und `ausgabeInhaberaktie10` sagt dafür `ausgeschlossen`. Fix: Parameter `voll`.
4. **Klasse 2, § 19 Abs 3 Satz 1** (`p19/abs3/satz1`), `AktG/Satzung.lean:260` (`aufwandGedeckt19`): Die Unwirksamkeit ist nur für Sondervorteile gerechnet. Für den Gründungsaufwand gibt es bloß „gedeckt ja/nein/offen“, obwohl der Befund die Unwirksamkeit auch dafür behauptet. Fix: Funktion mit Rechtsfolge, ohne Festsetzung `besteht`.
5. **Klasse 2, § 262 Abs 28 und 33** (Übergang zu § 10), `AktG/Inhaberaktien.lean:75`: Der Kopf nennt nur die Behandlung als Namensaktien, ohne Fundstelle. Es fehlt, dass ausgegebene Urkunden über unzulässig gewordene Inhaberaktien und Zwischenscheine mit Ablauf des 30. September 2014 als für kraftlos erklärt gelten (Abs 33), ebenso der Umtauschanspruch (Abs 28). Datum und Folge stehen im Text und lassen sich rechnen. Für Inhaber alter Papiere ist das die wichtigste Aussage.
6. **Klasse 2, §§ 17, 216**, `AktG/Satzung.lean:92`: „Siehe § 31 und § 199 AktG“ ist falsch: § 199 regelt nichtige Hauptversammlungsbeschlüsse. Die Folge fehlender Firma, Grundkapitalhöhe oder Gegenstand steht in § 216 Abs 1 Z 1 (Klage auf Nichtigerklärung der Gesellschaft, Abs 3: ein Jahr ab Eintragung). Fix: Verweis berichtigen.
7. **Klasse 2, § 27 Abs 2 Satz 1** (`p27/abs2/satz1`), `AktG/PruefungAnmeldung.lean:220`: `none` heißt sowohl ‚vor der Fassung‘ als auch ‚Notwendigkeit offen‘. Fix: eigener Ergebnistyp oder die offenen Posten getrennt ausweisen.
8. **Klasse 3, mehrere Module:** Einige Funktionen reichen nur ihre Eingabe durch und haben kaum Nutzen: `mussPruefen25`, `mussUnterschriftZeichnen29`, `kreditinstitutVerantwortlich29`, `kostennachweisNoetig29`, `beurkundungNoetig22`, `bareinzahlungBleibt20`, `gelegenheitZurAbhilfe31`, `berichtEingereicht26`, `sammelurkundenPflichtErfuellt10`. Das ist im Projekt üblich und kein Blocker.
9. **Klasse 3, Satznamen:** `angaben_beispiele`, `drittel_grenze`, `listen_vollstaendig`, `weitere_beispiele` gibt es schon in anderen Modulen. Fix: umbenennen.
10. **Klasse 4, § 12a**, `AktG/Stimmrecht.lean:55-56`: `**Art:** Auslegung` ist kein gültiger Schlüssel (`site/build.py` warnt). Eine Wortlautfrage ohne Rechtssatz ist nach AGENTS.md auch keine Spannung. Mit Befund 1 entfällt der Eintrag.
11. **Klasse 4, § 19**, `AktG/Satzung.lean:87`: Dass Aufwand über der Festsetzung `offen` ist, ist eine Lesart. Sie gehört unter ‚Wortlautfragen‘ im Abschnitt Spannungen. Näher liegt, dass für den Mehrbetrag eine Festsetzung fehlt; `offen` ist vertretbar, muss dann aber begründet sein.
12. **Klasse 4, Rechtsprechungsabschnitte** (`AktG/FormKonzern.lean:38`, `AktG/GruenderFirma.lean:43`, `AktG/Inhaberaktien.lean:52,58`, Paketbericht): ‚Zum AktG 1965‘ wird als Zeichen für altes Recht verwendet. Das geltende AktG ist das Aktiengesetz 1965. Richtig: ‚zu einer früheren Fassung‘.
13. **Klasse 4, Frage Inhaberaktien**, `Fragen/Gesellschaften.lean:90`: Es fehlt der entscheidende Vorbehalt des § 10 Abs 3. Bis zur Zulassung oder MTF-Einbeziehung gelten auch für diese Inhaberaktien sinngemäß die Regeln für Namensaktien. Wer nur eine Absicht in die Satzung schreibt, bekommt also vorerst keine gewöhnlichen Inhaberaktien.
14. **Klasse 4, Schnittstellen:** `AktG/Grundzuege.lean:112` führt Namens- und Inhaberaktien und den Konzern noch als nicht modelliert. `GmbHG/Gesellschaftsvertrag4.lean:189` sagt, das Projekt habe die §§ 20, 24 bis 27 und 29 AktG nicht. Beides ist jetzt überholt. Die Sammelwertung in `barAnteil6a` braucht mindestens einen geänderten Text.
15. **Klasse 4, Prosa:** `AktG/GruenderFirma.lean:184` ‚10 Euro nur nach § 6 ff‘ ist unverständlich (gemeint: genau 10 Euro, § 8a sagt nichts). `AktG/Satzung.lean`, Annahme 3: § 18 ordnet die Wiener Zeitung selbst bundesgesetzlich an, auch für in der Satzung vorgesehene Veröffentlichungen. Die Wendung ‚die Satzung verweist auf § 18‘ braucht es nicht.

**Zahl je Klasse:** Klasse 1: 3 · Klasse 2: 4 · Klasse 3: 2 · Klasse 4: 6.

## Werkzeuge

* `stellen --streng`: 77/77 Absätze, 136/136 Sätze, 0 Fehler, 0 Warnungen.
* `hinweise`: 0 Fehler, 0 Hinweise; 15 Rechtssatz-Zitate geprüft, 2 nicht prüfbar.
* `zitate_gate`: keine Treffer in den AktG-Dateien (die Fehlzitate betreffen den Bestand).
* `kernlogik`: 0 harte Verstöße; die zwei Warnungen liegen außerhalb des Pakets.
* `doppelte-saetze`: vier Namen (Befund 9). `spannung-namen`: ohne Ausgabe.
* Mutation: nicht gelaufen (Auftrag); die Zahlen im Paketbericht sind ungeprüft.
* Jeder Modulkopf hat einen verständlichen Abschnitt ‚Befunde‘.
* Grenztests: Es fehlen Tests zu `verwendet > eingefordert` (§ 28) und zum 29. Februar in § 10 Abs 3; beides nachrangig.

## Wortvergleich

| Funktion | Stelle | stimmt / Abweichung |
|---|---|---|
| `istGruender`, `gruenderzahl` | § 2 | stimmt |
| `boersennotiert` | § 3 Satz 1 | stimmt (anerkannt/gleichwertig als Wertung) |
| `firma4`, `sitz5` | §§ 4, 5 | stimmt (über GmbHG) |
| `grundkapitalWaehrung6`, `ausgabe8a` | §§ 6, 8a | stimmt |
| `aktienunterschrift13`, `textform13`, `schriftformDurchTextform13` | § 13 Abs 1–3 | stimmt |
| `zugang13`, `internetseite13`, `nurFuerAktionaereGenuegt13` | § 13 Abs 4, 5 | stimmt |
| `werktag13` | § 13 Abs 6 | stimmt; Sonn-, Feiertage und Karfreitag sind als Annahme offengelegt |
| `gericht14` | § 14 | stimmt |
| `konzern15Abs1`, `konzern15Abs2` | § 15 | stimmt |
| `namensaktienPflicht9`, `teilleistungenAngeben9`, `aenderungVerbriefung9` | § 9 | stimmt |
| `inhaberaktieZulaessig10`, `ausgabeInhaberaktie10`, `sammelurkundenPflichtErfuellt10` | § 10 Abs 1, 2 | stimmt |
| `namensregelnAufInhaberaktien10` | § 10 Abs 3 | stimmt |
| `umwandlungAufVerlangen10` | § 10 Abs 4 | Abweichung (Befund 3) |
| `ausstellerZulaessig10a` | § 10a Abs 1 | ‚depotführend‘ ist kein Parameter, nur Annahme 3; sonst stimmt |
| `fehlendeAngaben10a` | § 10a Abs 2 Z 1–5 | stimmt |
| `alterDerDepotbestaetigung10a` | § 10a Abs 2 Schlussteil | stimmt |
| `formDerDepotbestaetigung10a`, `mussUeberNetzAnnehmen10a`, `mussSpracheAnnehmen10a` | § 10a Abs 3, 4 | stimmt |
| `stimmgewicht12`, `abstimmung12`, `stimmenMitHoechstbetrag12`, `mehrstimmrecht12` | § 12 | stimmt (Abstufungen offengelegt nicht gerechnet) |
| `stimmrechtAusschliessbar12a` | § 12a Abs 1 Satz 1 | stimmt; kein ‚nur‘ im Satz, der Umkehrschluss trägt aus § 12 Abs 1 Satz 1 |
| `andereRechte12a`, `vorzugsanteil12a` | § 12a Abs 1 Satz 2, Abs 2 Satz 1 | stimmt |
| `vorzugsStimmrecht12a` | § 12a Abs 2 Satz 2 | Abweichung (Befund 1) |
| `satzungForm16`, `vollmacht16`, `fehlendeAngaben16` | § 16 | stimmt |
| `fehlendeSatzungspunkte17`, `pflichtmedium18` | §§ 17, 18 | stimmt |
| `sondervorteilUnwirksam19`, `heilungDurchSatzungsaenderung` | §§ 19, 20 Abs 3 | stimmt |
| `aufwandGedeckt19` | § 19 Abs 2, 3 | Rechtsfolge fehlt (Befund 4) |
| `fehlendeFestsetzung20`, `sacheinlageTauglich20`, `sacheinlageUnwirksam20`, `satzungBleibtGueltig20`, `bareinzahlungBleibt20` | § 20 | stimmt |
| `errichtet21`, `beurkundungNoetig22`, `fehlendeAngaben22` | §§ 21, 22 | stimmt |
| `besteller23`, `beurkundungDerBestellung23`, `fehlendeBerichtspunkte24` | §§ 23, 24 | stimmt |
| `mussPruefen25`, `gruendungsprueferNoetig25`, `bestellbarAlsGruendungspruefer25` | § 25 Abs 1, 2, 4, 5 Satz 1 | stimmt |
| `ugbAusschlussGrund25` | § 25 Abs 5 Satz 2 | Abweichung (Befund 2) |
| `pruefpunkte26`, `berichtsmaengel26`, `berichtEingereicht26`, `berichtEinsehbar26` | § 26 | stimmt |
| `aufklaerungspflicht27`, `rechtsmittel…27`, `pruefberichtErstattet27`, `rekursGegenEntlohnung27` | § 27 | stimmt |
| `anspruchDerPruefer27` | § 27 Abs 2 Satz 1 | Ergebnistyp (Befund 7) |
| `anmeldendeVollzaehlig28`, `bareinlageErfuellt28`, `anmeldungZulaessig28`, `eingeforderterBetragGenuegt28a` | §§ 28, 28a | stimmt |
| `fehlendeAnmeldeangaben29`, `nachweis…`, `kreditinstitut…`, `kostennachweis…`, `beilagen29`, `mussUnterschriftZeichnen29`, `einreichformGenuegt29` | § 29 | stimmt |
| `ablehnungWegenErrichtung31`, `…Bericht31`, `…Wert31`, `gelegenheitZurAbhilfe31` | § 31 | stimmt |
| `eintragungsinhalt32` | § 32 | stimmt |

## Zusatzfragen

**1. § 12a.**
* Abs 2 Satz 2: Rückstand, Folgejahr, ‚neben dem vollen Vorzug‘ und das Aufleben sind richtig. Das Ende ist im ersten Durchgang richtig, danach nicht (Befund 1).
* Die Drittelgrenze wird gegen das ganze Grundkapital gerechnet, genau ein Drittel ist zulässig. Das entspricht dem Text. Das Mitzählen beim Kapital in Abstimmungen (§§ 129 ff) ist nicht Teil des Pakets.
* VwGH Ro 2022/02/0013 (29. 8. 2023): § 12a kommt nur im wiedergegebenen Vorbringen zu den börserechtlichen Meldepflichten vor. Ändert nichts.
* Von Hand (Stand je Jahr: Rückstand/Stimmrecht):

| Reihe | Ergebnis Modell | richtig? |
|---|---|---|
| (100,0) (100,100) | 100 nein · 100 ja | ja |
| (100,60) (100,140) | 40 nein · 0 nein | ja |
| (100,60) (100,120) | 40 nein · 20 ja | ja |
| (100,0) (100,150) (100,100) | 100 nein · 50 ja · 50 offen | `ja` (Befund 1) |
| (100,0) (100,150) (100,50) (100,150) | 100 nein · 50 ja · 100 offen · 50 offen | zweimal `ja` |
| (100,0) (100,0) (100,300) | 100 nein · 200 ja · 0 nein | ja |
| (0,0) (100,0) (0,0) | 0 nein · 100 nein · 100 ja | ja |

**2. §§ 9, 10, 10a.**
* Inhaberaktien: börsennotiert, MTF mit Wissen oder Absicht in der Satzung. Volle Leistung und Sammelurkunde sind richtig; die Lücke liegt bei der Umwandlung (Befund 3).
* Jahr nach Ende: Endet die Zulassung am 1. 3. 2025, gelten die Namensregeln ab 2. 3. 2026. Richtig, ohne Verschiebung an freien Tagen.
* Depotbestätigung: sieben Kalendertage zwischen Ausstellung und Vorlage (Annahme), die Satzung kann nur kürzen. Aussteller: Bank EWR oder OECD, Wertpapierfirma nur EWR und erst seit 30. 6. 2026. Die alte Fassung von § 10a wurde abgerufen und stimmt.
* Alte Inhaberaktien: Das Modell beantwortet nichts Falsches, sagt dem Inhaber aber auch nichts (Befund 5).

**3. §§ 16 bis 24.**
* Alle Pflichtangaben der §§ 16, 17, 20, 22, 24 sind vorhanden. §§ 19, 20: Unwirksamkeit und Heilungssperre stimmen, Ausnahme Befund 4.
* `offen` beim Mehraufwand: vertretbar, nicht zwingend (Befund 11).
* § 18: Das RIS führt heute noch ‚Wiener Zeitung‘. WZEVI-Gesetz § 6 Abs 1 erfasst ‚in Bundesgesetzen angeordnete‘ Verlautbarungen, § 12 Abs 2 gilt ab 1. 7. 2023. Weil § 18 selbst das Blatt anordnet, ist EVI auch bei von der Satzung vorgesehenen Veröffentlichungen richtig. Die spätere Frist 1. 1. 2025 (‚sonstige Verlautbarungen‘) greift nicht.
* Sacheinlagebegriff: Die Art ist Eingabe. Das ist für eine Definition in Ordnung.

**4. §§ 25 bis 32.**
* Prüfungspflicht und Gründungsprüfer (Z 1 oder Z 2) stimmen. Die UGB-Einbindung ist unvollständig und überschießend (Befund 2).
* § 25 Abs 3 (Gericht bestellt) ist nur zitiert, das ist tragfähig.
* § 31 hat keinen Abs 3. Die Wertabweichung steht in Abs 2 Satz 1 zweiter Halbsatz und ist richtig gerechnet.
* Einzahlung: bei 100 Mindestbetrag und 150 Ausgabebetrag 25 + 50 = 75. Richtig.

**5. §§ 13 bis 15.**
* Textform, Zugang, Internetseite, Werktag und § 14 stimmen.
* Konzern wie § 115 GmbHG. Der Hinweis auf eigene Begriffe in § 189a UGB ist zurückhaltend und unschädlich.
* VwGH zu § 15: Gelesen wurden 2002/14/0062 (kein Unterschied zwischen ‚bilden‘ und ‚gelten‘), 2008/15/0049 (Mindesterfordernis der einheitlichen Leitung; mehrere Spitzen), Ro 2016/15/0020 (Gleichordnungskonzern), Ro 2024/13/0002 und 97/17/0449. Kein Ergebnis ändert sich. 2008/15/0049 wäre ein guter Beleg im Modulkopf.

**6. §§ 2 bis 8a.** Einmanngründung, börsennotiert, Firma, Sitz, Schilling (als Wertung) und Ausgabebetrag stimmen.

**7. Die drei Fragen.** Kurz, verständlich, Anrede richtig.
* Vorzugsaktien: richtig.
* Inhaberaktien: falsche Entwarnung (Befund 13).
* Depotbestätigung: richtig. Der Hinweis auf § 111 gilt nach § 111 Abs 5 auch für MTF-Gesellschaften.
* Es fehlt die naheliegende Frage ‚Ich habe alte Inhaberaktien auf Papier. Was sind sie noch wert?‘ (§ 262 Abs 28, 33).

**8./14. Schnittstellen.** `einforderungOk` und `eingeforderterBetragGenuegt28a` rechnen ohne Aufgeld dasselbe und sind durch einen Satz verbunden. Widersprüche habe ich keine gefunden, überholte Texte siehe Befund 14. FBG, GmbHG und UGB/Firma sind nur aufgerufen.

**9. Funktionen ohne Nutzen.** Befund 8.

**10. Rechenproben.**
* GruenderFirma: 10,00 € × 7 000 = 70 000 €, `nichtGeregelt`.
* FormKonzern: 24. 12. 2026 (Donnerstag) ist Werktag.
* Inhaberaktien: Ende 1. 3. 2025, Stichtag 2. 3. 2026, `besteht`.
* Stimmrecht: 3 × 100 000,01 > 300 000, `ausgeschlossen`.
* Satzung: 99 von 100 übernommen, nicht errichtet belegt (`nichtGeregelt`).
* PruefungAnmeldung: 100 + 4 × 50 ≤ 4 × 75, genügt.

**11. Nicht modellierte Stellen.**
* `p3/t1/satz2`, `p9/abs3/satz1`, `p11`, `p18/t1/satz2`: bloße Erlaubnisse, Grund trägt.
* `p6/t1/satz1`: in `Grundzuege.aktienOk`, trägt.
* `p25/abs3`: Zuständigkeit, trägt.
* Außerhalb der Marken: § 262 gäbe Datum und Folge her (Befund 5). Fehlende Satzungsangaben haben eine Folge in § 216 (Befund 6). Abstufungen (§ 12 Abs 2) sind Satzungsinhalt, trägt.

**12. Ergebnistypen.** Die Trennung `ausgeschlossen`/`nichtGeregelt` ist durchgehend sauber. Ausnahmen: Befunde 1 und 7. Der tote Parameter in `firma4` ist gewollt und durch einen Satz belegt.

**13. @key.** An jeder Stelle wird gerechnet. Nur teilweise: `p19/abs3/satz1` (Befund 4) und `p25/abs5/satz2` (Befund 2).

**15. Übergang.** Vor den Stichtagen antwortet das Modell `none`, teils vorsichtiger als nötig. §§ 262 ff: nur der Gedanke von Abs 28 ist erwähnt, ohne Fundstelle (Befund 5).

## Rechtsprechung

| Nummer | Einordnung |
|---|---|
| OGH RS0080296 (1Ob586/94) | passt |
| OGH RS0114149 (6Ob167/00b) | passt; erging zu § 114 in der damaligen Fassung |
| OGH 6Ob180/25a | passt (zur FlexCo, so gekennzeichnet) |
| OGH RS0054821 (6Ob4/95) | passt |
| OGH RS0114152 (6Ob167/00b) | passt |
| OGH RS0118302 (1Ob253/03t) | passt |
| OGH 6Ob132/00f | passt (zur GmbH, so gekennzeichnet) |
| OGH RS0125868 (6Ob162/09f) | passt |
| OGH RS0123696 (1Ob128/07s) | passt |
| OGH RS0128599 (2Ob125/12i) | passt |
| OGH RS0049330 (8Ob629/93) | passt |
| OGH RS0049295 (6Ob579/83) | passt |
| OGH RS0117538 (16Ok20/02) | passt (Kartellrecht, so gekennzeichnet) |
| OGH RS0127549 (6Ob155/11d) | passt |
| OGH RS0113061 (6Ob98/99a) | passt |
| OGH RS0121130 (6Ob15/05g) | passt |
| OGH RS0010517 (6Ob519/82) | passt als Randhinweis; ‚AktG 1965‘ siehe Befund 12 |
| OLG Wien 33R183/23h | passt |

VwGH und VfGH zu §§ 9 bis 14 (Normsuche): nur VwGH 2000/16/0761 (§ 9, Kapitalerhöhung bei Stückaktien) und 2002/16/0211 (§ 14, Prüferbestellung beim Firmenbuchgericht). Keiner ändert ein Ergebnis. VfGH: keine Treffer. Die Zahl ‚13 Treffer‘ zu § 15 im Paketbericht habe ich nicht nachvollzogen: Die Normsuche liefert 23 Rechtssätze.

## RIS-Schreibfehler

§ 29 Abs 1 Satz 4: „so ist diese nach Art und Höhe“ (gemeint wohl ‚dies‘).

## Satz für Satz

| Paragraph | Ergebnis |
|---|---|
| §§ 2–6, 8a | in Ordnung (Befund 15 Prosa) |
| § 9 | in Ordnung |
| § 10 | Befunde 3, 5, 13 |
| § 10a, § 11 | in Ordnung |
| § 12 | in Ordnung |
| § 12a | Befunde 1, 10 |
| §§ 13–15 | in Ordnung |
| § 16 | in Ordnung |
| § 17 | Befund 6 |
| § 18 | in Ordnung (Befund 15) |
| § 19 | Befunde 4, 11 |
| §§ 20–24, 26, 28, 29, 31, 32 | in Ordnung |
| § 25 | Befund 2 |
| § 27 | Befund 7 |

## Eigene Mutanten

Keine (Auftrag).

## Gegenprobe Offenes Recht

Nicht gemacht.

## Nicht geprüft

* Nichts gebaut, kein Gate, keine Mutation. Ergebnisse sind aus dem Code gelesen; die § 12a-Reihen sind mit einer Nachbildung in Python nachgerechnet.
* Entscheidungstexte 6Ob180/25a, 33R183/23h und 6Ob132/00f nur an den zitierten Stellen.
* Trefferzahlen der Justiz-Abfragen in den Modulköpfen.
* Literatur.

## Erledigung

Alle 15 Befunde sind am Normtext geprüft und tragen. §§ 216 und 262 AktG sowie §§ 271 und 271a UGB wurden dafür abgerufen.

1. § 12a: Bei Vorjahresrückstand und Zahlung unter dem Fälligen besteht das Stimmrecht; `offen` kommt nicht mehr vor. Alle sieben Reihen der Tabelle sind Beispiele (`stimmrecht_endet_mit_nachzahlung`). Annahme, Befunde und die Frage zu den Vorzugsaktien angepasst.
2. § 25 Abs 5 Satz 2: `ugbAusschlussGrund25` erfasst Befangenheit (§ 271 Abs 1), die Gesellschaftsgründe (Abs 4) und § 271a (Abs 1 samt Abs 2 und 3) nur, soweit er sinngemäß gilt (Wertung). Ein offener Grund gibt `offen` (`pruefer_befangen_offen`).
3. § 10 Abs 4: Parameter `voll`; `umwandlung_und_ausgabe` zeigt, dass Umwandlung und Ausgabe einander nicht widersprechen.
4. und 11. § 19: `aufwandFolge19` statt `aufwandGedeckt19`: ohne Festsetzung unwirksam, festgesetzter Teil nicht betroffen, Mehrbetrag `offen`; Wortlautfrage im Modul.
5. § 262 Abs 28 und 33: `giltAlsNamensaktie262`, `umtauschAnspruch262`, `urkundeKraftlos262` mit Grenztagen, Frage zu alten Inhaberaktien, § 262 im Stand; die übrigen Absätze sind als noch nicht modelliert gekennzeichnet.
6. Verweis auf § 216 Abs 1 Z 1 und Abs 3 statt § 199.
7. `anspruchDerPruefer27` gibt `Anspruch27` (Feststehendes und offene Posten getrennt).
8. Gestrichen: `mussPruefen25` und `mussUnterschriftZeichnen29` (Stellen `@nicht-modelliert`), `kreditinstitutVerantwortlich29` (Haftung als nicht gerechnet genannt). Mit Tatbestand versehen: `kostennachweisGenuegt29` (vorher `kostennachweisNoetig29`), `beurkundungErfuellt22` (vorher `beurkundungNoetig22`), `bareinzahlungBleibt20`, `gelegenheitZurAbhilfe31`, `berichtEingereicht26`, `sammelurkundenPflichtErfuellt10`.
9. Umbenannt: `depotangaben10a_beispiele`, `inhaberaktien_beispiele`, `vorzugsdrittel12a_grenze`, `aktg_listen25_29_32`.
10. Spannung zu § 12a entfallen (mit Befund 1).
12. ‚Zu einer früheren Fassung‘ statt ‚zum AktG 1965‘.
13. Frage zu den Inhaberaktien nennt den Vorbehalt des § 10 Abs 3.
14. `AktG.Grundzuege` und der Text zu `barAnteil6a` in `GmbHG.Gesellschaftsvertrag4` berichtigt.
15. Beide Formulierungen berichtigt.

Zusätzlich: VwGH 2008/15/0049 als Beleg zu § 15 Abs 1 aufgenommen; die Normsuche zu § 15 ergibt beim VwGH 23 Rechtssätze.

**Mutation** der geänderten und neuen Definitionen: 73 Mutanten, 68 gültig, 65 getötet, 3 überlebt (alle gleichwertig, vertauschte Argumente von `und`/`oder`), 5 ungültig.

**Offen:** § 262 Abs 28 nennt kein Ende des Umtauschanspruchs; die sinngemäße Anwendung des § 271a UGB bleibt eine Wertung; der Mehrbetrag beim Gründungsaufwand bleibt `offen`. Kein Gate, kein Vollbau.

