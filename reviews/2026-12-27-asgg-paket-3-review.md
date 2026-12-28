# Review ASGG Paket 3 (76b3e4845: §§ 60 bis 90)

Zweiter Leser, nur gelesen. Inoffiziell, keine Rechtsauskunft. `A/` = `AustrianLawLean/ASGG/`.

## Falsche Ergebnisse und falsche Antworten (K1)

**K1-1 Säumnis: Die Wartezeit läuft oft nicht ab dem Antrag auf die Leistung.** `Fragen/Sozialgericht.lean:27` (`frage_saeumnisklage`), `A/DiagrammKlage67.lean` (`fragDrei`, `fragSechs`), `site/dot/sozialklage.*`, `site/gerichte.md:22`, `site/fristen.md:112`.
§ 67 Abs 1 Z 2: »lit a: nach dem Eingang des Antrags auf Erlassung eines Bescheides, wenn ein solcher nur auf ausdrückliches Verlangen zu erlassen ist (§ 367 Abs. 1 Z 2 ASVG); lit b: sonst nach dem Eingang des Antrags auf Zuerkennung der Leistung«.
§ 367 Abs 1 ASVG (NOR40190825): Bei Leistungen der Krankenversicherung und bei Tag-, Familien-, Versehrten- und Übergangsgeld der Unfallversicherung wird ein Bescheid erst erlassen, wenn die Leistung abgelehnt wird »und der Anspruchswerber ausdrücklich einen Bescheid verlangt«.
Die Antwort sagt dagegen »Bei Leistungen der Krankenversicherung genügen drei Monate ab dem Eingang Ihres Antrags«, der Baum fragt »Sind seit Ihrem Antrag drei Monate vorbei?«. Für den Hauptfall (Krankengeld) ist das falsch. Die Klage kommt zu früh und wird zurückgewiesen (§ 73).
Die Funktion `saeumig` kann lit a, wenn man das richtige Datum eingibt (Doc-Text); die Texte sagen es nicht.
Vorschlag: In Frage, Baum und beiden Seiten sagen: »Zuerst einen Bescheid verlangen; bei Krankengeld und anderen Leistungen, für die es nur auf Verlangen einen Bescheid gibt, zählt die Wartezeit ab diesem Verlangen.«

**K1-2 Säumnis beim Kinderbetreuungsgeld: eigene Regel, das Modell sagt `ja`.** `A/Sozialklage67.lean:225, 245` (`saeumig`, `klageErlaubt`), `Fragen/Sozialgericht.lean:27`, Baum.
§ 27 Abs 4 KBGG (NOR40182295): »Abweichend von § 67 Abs. 1 Z 2 Arbeits- und Sozialgerichtsgesetz (ASGG) … liegt eine Säumnis des Krankenversicherungsträgers nur dann vor, wenn die Sache entscheidungsreif ist«.
`klageErlaubt .kinderbetreuungsgeld false .ja = .ja`. Die Frage beginnt mit »Die Krankenkasse hat über Ihren Antrag auf eine Leistung …« und antwortet »Ja«. Das Kinderbetreuungsgeld zahlt die Krankenkasse, es ist keine Leistung der Krankenversicherung; wer im Baum »Krankenversicherung: ja« wählt, liest nach drei Monaten »Sie können jetzt klagen«. Der Modulkopf führt § 27 Abs 4 als »nicht modelliert«, das Ergebnis ist trotzdem `ja`.
Vorschlag: Eingabe `entscheidungsreif : Wertung` für `.kinderbetreuungsgeld` (oder `.offen`); Kinderbetreuungsgeld im Baum und in der Frage nennen.

**K1-3 Entscheidungsbaum: Arbeitslosengeld, Versicherungspflicht und Beiträge führen zum falschen Gericht.** `A/DiagrammKlage67.lean`, `site/gerichte.md:22-25`.
Titel »Ihr Antrag wurde abgelehnt oder nicht erledigt«, Überschrift der Seite »Antrag bei der Sozialversicherung …«. Wer einen Bescheid des AMS oder über die Versicherungspflicht hat, antwortet »Bescheid: ja«, »Pension oder Pflegegeld: nein« und liest »Klage beim Arbeits- und Sozialgericht … binnen 4 Wochen«. § 65 Abs 1 nennt beides nicht (das Modul selbst: `ziffer .arbeitslosengeld = none`); dort ist die Beschwerde an das Bundesverwaltungsgericht der Weg. Auch Rückforderungen (§ 69) und das Kinderbetreuungsgeld (K1-2) fehlen im Bild. `asgg_baum_wie_modell` prüft nur gegen `.leistungsanspruch` und merkt das nicht.
Vorschlag: Erste Frage »Geht es um Arbeitslosengeld, Versicherungspflicht oder Beiträge?« mit eigenem Blatt (anderer Weg, Frist im Bescheid); Titel auf Leistungen einschränken.

**K1-4 Berufung im Kündigungsstreit: »Gehalt aus Zeiten, in denen Sie gearbeitet haben« ist verkehrt.** `Fragen/Sozialgericht.lean:62`, `A/Urteilswirkung61.lean:27-39`.
§ 61 Abs 1 Z 1 erfasst Urteile »über den Fortbestand des Arbeitsverhältnisses und daraus abgeleitete Ansprüche auf das rückständige laufende Arbeitsentgelt«. Wer den Kündigungsstreit gewinnt, bekommt aus dem Fortbestand gerade das Entgelt für die Zeit nach der unwirksamen Kündigung, in der in der Regel nicht gearbeitet wurde (§ 1155 ABGB; OGH RS0113094: der vorläufige Weiterbestand ermöglicht die Anwendbarkeit des § 1155). Die Antwort bejaht zuerst und nimmt mit dem dritten Satz genau diesen Fall wieder weg.
Der Satz stammt aus RS0085775 (3 Ob 86/89). Im Volltext gelesen: Die Entscheidung legt **§ 61 Abs 1 Z 2** aus (»Als rückständiges laufendes Arbeitsentgelt **im Sinne dieser Bestimmung**«, gemeint ist das bei Beendigung rückständige Entgelt nach fristloser Entlassung), erging 1989 zur Fassung vor der ASGG-Novelle 1994 (geltend NOR12015046) und sagt nichts darüber, was Z 1 aus dem Fortbestand ableitet. Der Modulbefund »Die Kündigungsentschädigung fällt nicht unter Z 1 (RS0085775)« und der Doc-Text schreiben sie Z 1 zu.
Vorschlag: Satz streichen. Sagen: »Das gilt für das laufende Gehalt, das Ihnen das Urteil wegen des Fortbestands zuspricht, nicht für eine Kündigungsentschädigung.« RS0085775 als Entscheidung zu Z 2, Vorfassung, kennzeichnen.

**K1-5 § 72: Neue Klage sofort erlaubt, obwohl die vier Wochen noch laufen.** `A/Klagewirkung71.lean:129-138` (`neuerBescheidRechtzeitig`, `neueKlageNachRuecknahme`).
§ 72 Z 2 lit c und d: Der Versicherungsträger hat »binnen vier Wochen ab Kenntnis« zu entscheiden; neu klagen darf man, »wenn der Versicherungsträger seiner Verpflichtung nach lit. c nicht nachkommt«.
Die Funktion hat keinen Stichtag: `neueKlageNachRuecknahme .leistungsanspruch 100 none = .besteht`, auch am Tag 101. Eine solche Klage ist nach § 73 (er nennt § 72 Z 2 lit d) zurückzuweisen. `asgg_zuruecknahme` beweist das falsche Ergebnis.
Zusätzlich: Tag 28 wird nie verschoben. Fällt er auf Samstag oder Sonntag, gilt ein Bescheid am Montag als verspätet und die neue Klage als zulässig. Der Kopf nennt das als Annahme; nach der Fristenregel wäre dazwischen `offen`.
Vorschlag: Parameter `stichtag`; `none` vor Fristende ist `.nichtGeregelt`; Fristende über `Grundlagen/Fristende`, offene Verschiebung als `offen`.

**K1-6 § 77 Abs 2: 3 600 Euro gelten nicht nur beim Erfolg.** `A/Sozialkosten77.lean:86` (`bemessungsgrundlage`), Satz `asgg_bemessung`.
»Hat die Rechtsstreitigkeit eine Feststellung oder einen Anspruch des Versicherten auf eine wiederkehrende Leistung zum Gegenstand, so ist – auch wenn er nur teilweise obsiegt – bei der Festsetzung seines Kostenersatzanspruchs von einem Betrag von 3 600 Euro auszugehen.«
Der Satz knüpft an den Gegenstand an, nicht an den Erfolg; »auch wenn« schließt das volle Unterliegen nicht aus. Auch der Ersatz nach Billigkeit (lit b) ist ein Kostenersatzanspruch. Das Modell gibt bei `.gar` `none` zurück, laut Doc-Text »gilt der Wert des Ersiegten«, also null, und `asgg_bemessung` legt das fest.
Vorschlag: `e != .gar` streichen. (Die Praxis des OGH dazu habe ich nicht abgefragt.)

## Unehrlicher Typ, Umkehrschluss, Widerspruch (K2)

**K2-1 Rückersatz: Die Antwort verschweigt, dass man klagen muss.** `Fragen/Sozialgericht.lean:73`. § 89 Abs 4 gilt nur, wenn »die Klage abgewiesen« wird. Wer gegen den Rückforderungsbescheid nicht fristgerecht klagt, hat kein Gericht, das Raten oder Nachsicht gewähren könnte. Die Antwort beginnt mit »Ja« ohne diese Bedingung. Vorschlag: »Ja, wenn Sie gegen den Bescheid rechtzeitig klagen (bei Pension drei Monate) …«.

**K2-2 Modulkopf und Code widersprechen sich bei alten Fassungen.** `A/Urteilswirkung61.lean:48` sagt »vor dem 1. Jänner 1995: `offen`«, `wirktTrotzBerufung` gibt `.nichtGeregelt` (Satz `asgg_tabellen61` mit 31. 12. 1994). `A/Sozialkosten77.lean:44` sagt »§ 77 vor 2002: `offen`«, `bemessungsgrundlage` gibt `none` mit der Bedeutung »Wert des Ersiegten«. Vorschlag: eigener Offen-Ausgang.

**K2-3 Konstanten und eine Identität tragen `@key`.** `alterBescheidLebtAuf` (p72/z1, p72/t1/satz1), `antragGiltZurueckgezogen x = x` (p72/z2/satz1, lit a, lit b; lit a »bedarf er hiezu in keinem Fall der Zustimmung« rechnet nichts), `kostenvorschussAnzuordnen` (p75/abs1a), `vergleichZulaessig` (p75/abs3), `gradOderMonateNoetig` (p82/abs3/z2, z3; ohne Eingabe auch für andere Gegenstände »nein«), `nurLeistungsfristAnfechtbar` (p90/abs1/z1), `gesundheitsaenderungImErgaenzungsverfahrenZulaessig` (p90/abs2/satz2). AGENTS.md: »eine Konstante und eine Identität sind kein Modell«. Vorschlag: Eingaben, die der Satz unterscheidet, oder `@nicht-modelliert` mit Grund.

**K2-4 Halbe `@key`.** `istSozialrechtssache` (p65/abs2/satz1 und satz2: keine Eingabe für Feststellungsklage oder Unfallfolge); `aenderungOhneZustimmung` (p86 Satz 2 »Die §§ 67 und 69 sind insoweit nicht anzuwenden« wird nicht ausgegeben); `vollstreckbarkeitGehemmt` (p61/abs6: Aufnahme ins Urteil und »kein Rechtsmittel« fehlen).

**K2-5 Stille Entscheidungen.** `berechtigt` (`A/Sozialverfahren75.lean:137`): Laut Annahme bleiben eingetragene Partner offen, aber `Nachfolger` kennt sie nicht; ein Haushalt nur mit Partner ergibt definitiv die Verlassenschaft. § 43 EPG (NOR40233249) nennt in seiner Liste das ASGG nicht; entscheiden lässt es sich damit nicht, also `offen` ausgeben. `gerichtEntscheidetInDerSache .andere = .nein` (`A/Sozialklage67.lean:276`): § 68 sagt zu anderen Zurückweisungen nichts.

## Fehlende Prüfung (K3)

**K3-1 Antworten ohne Stichtag.** Unter anderem `bescheidAnzuschliessen` (§ 83, Fassung nach § 98 Abs 31 seit 1. Mai 2022), `versaeumungsfolgenAnwendbar` (§ 75, § 98 Abs 25: 1. Juli 2011), `neueKlageNachRuecknahme` (§ 72, NOR40111618), `versicherterErsetztTraegerkosten` und `versicherterErhaeltKosten` (§ 77). Gleiche Fehlerart wie K3-1 in Paket 2. § 98 Abs 33 knüpft an Bescheiddatum oder Säumnisklage, `istSozialrechtssache` an einen nicht erklärten »Stichtag«.

**K3-2 `@nicht-modelliert` p63/abs2/satz1 »Verfahrensführung«.** Der Satz hat eine Frist (»bis zum Schluß der mündlichen Berufungsverhandlung«) und erlaubt die Neuerung auch dem vertretenen Gegner. Beides ist rechenbar.

**K3-3 Baum-Satz prüft zu wenig.** `nachModell` rechnet immer mit `.leistungsanspruch`; K1-2 und K1-3 bleiben unsichtbar.

## Text (K4)

* `site/befunde.md:195` (Kündigungsstreit): Bedingung fehlt, dass das Urteil den Fortbestand bejaht und das Entgelt zuspricht; eine Anfechtung allein spricht kein Geld zu.
* `Fragen/Sozialgericht.lean:19` (Krankengeld): Österreich steht nur in der Frage, nicht in der Antwort.
* `site/befunde.md` »verliert die schon zuerkannte Leistung nicht«: die Ausnahme Heilbehandlung (§ 71 Abs 4) fehlt.

## Fragen aus dem Auftrag, kurz

* Klagefrist § 67 Abs 2: vier Wochen / drei Monate, Beginn Zustellung, Postenlauf, § 126 Abs 2 ZPO (Samstag, Sonntag, Feiertag, Karfreitag; **kein** 24. Dezember, am NOR40138482 geprüft) stimmen. »Prozessual« stützt sich auf RS0085647 und RS0036524.
* Pflegegeld Stufe 2/3: Die Antwort nennt den neuen Bescheid wegen Änderung. Ob das Gericht auch ohne neuen Bescheid eine Besserung berücksichtigen darf, habe ich nicht geprüft.
* § 98 Abs 31 gegen RS0134885: Wortlaut und Spannung sind dargestellt, Art »Höchstgericht«. `kostenersatzAufzuerlegen` (Abs 5) folgt dem Gesetz, `nachsichtMoeglich` (Abs 4) dem OGH; das passt zur Reichweite des Rechtssatzes. Ob die Entscheidung die Aussage trägt, habe ich **nicht** im Volltext geprüft.
* `stand/`: nichts gelöscht; alle in den neuen Modulen zitierten Nummern stehen drin. Hash-Prüfung: 94 Normen, 0 geändert.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `istSozialrechtssache` | § 65 | Ziffern stimmen; Abs 2 halb (K2-4) |
| `giltWieVersicherungstraeger` | § 66 Abs 1 | stimmt |
| `klagefrist`, `fristEndeKlage`, `klageRechtzeitig` | § 67 Abs 2 | stimmt |
| `wartezeitMonate`, `saeumig`, `widerspruchSaeumig` | § 67 Abs 1 Z 2, 3 | Funktion stimmt; Texte K1-1; KBGG K1-2 |
| `klageErlaubt`, `klageZurueckzuweisen` | §§ 67, 69, 73 | stimmt bis auf K1-2 |
| `gerichtEntscheidetInDerSache` | § 68 | K2-5 |
| `sozialhilfeKlageErlaubt`, `fristEnde…` | §§ 68 bis 70 | stimmt |
| `giltAlsBeiGericht` | § 84 | stimmt |
| `bescheidTrittAusserKraft`, `vorlaeufigWeiterZahlen`, `unfallAlsAnerkannt`, `fruehereRechtskraftUnbeachtet` | § 71 | stimmt |
| `zuruecknahmeAusgeschlossen` | § 72 Z 3 | stimmt |
| `alterBescheidLebtAuf`, `antragGiltZurueckgezogen` | § 72 Z 1, 2 | K2-3 |
| `neuerBescheidRechtzeitig`, `neueKlageNachRuecknahme` | § 72 Z 2 lit c, d | K1-5 |
| `wirdAngerechnet` | § 78 | stimmt (Vorbehalte beim Aufrufer) |
| `unterbrechungWegenVorfrage`, `vorlaeufigeLeistung` | § 74 | stimmt |
| § 75-Funktionen | § 75 | stimmt; Konstanten K2-3 |
| `todUnterbricht`, `reihenfolge`, `berechtigt`, `massgabeBPGG` | § 76 | stimmt bis auf K2-5; die Teilberechtigung mehrerer Kinder oder Geschwister wird nicht gerechnet |
| `geldbetragNoetig` bis `bescheidAnzuschliessen` | §§ 82, 83 | stimmt; Familienzeitbonus, Sonderruhegeld u. a. `offen`, obwohl Leistungen |
| `beantwortungsFristWochen`, `weiterleitungRechtzeitig`, `aenderungOhneZustimmung` | §§ 85, 86 | stimmt; K2-4 |
| § 87-Funktionen | § 87 | stimmt |
| `versicherterErsetztTraegerkosten`, `versicherterErhaeltKosten` | § 77 Abs 1, 3 | stimmt; lit b »beides nötig« folgt OLG Graz (ausgewiesen) |
| `bemessungsgrundlage` | § 77 Abs 2 | K1-6 |
| `ersatzFuerErscheinen`, `gebuehrenfrei` | §§ 79, 80 | stimmt |
| `teilurteilFortbestandZulaessig`, `wirktTrotzBerufung`, `vollstreckbarkeitGehemmt`, `wirktWeiter`, `rueckzahlungMoeglich` | §§ 60, 61 | stimmt bis auf K1-4, K2-2 |
| § 62-Funktionen, `neuerungsverbotEntfaellt` | §§ 62, 63 | stimmt |
| `kuenftigeLeistungZulaessig` bis `kostenersatzAufzuerlegen` | § 89 | stimmt |
| `revisionHemmtVollstreckbarkeit`, `auftragVonAmtsWegenErgaenzen` | § 90 | stimmt |

## Geprüft ohne Befund

`stellen.py --streng` 0 Fehler (19 Warnungen); `zitate.py` mit Netz OK für die sechs neuen Fachmodule; `zitate_gate.py`, `kernlogik.py`, `check_sources.sh --ohne-tests` grün; `hinweise.py` 0 Fehler; `test_uebersicht_fristen.py` und `_gerichte.py` grün. `doppelte-saetze.py` meldet nur `asgg_ablehnung` (ältere Module, außerhalb des Umfangs).

## Nicht geprüft

* Kein Bau, keine Mutation, kein Gate; `site/build.py` nicht ausgeführt.
* **Abrufgrenze überschritten:** ein `judikatur`-Lauf zu § 61 mit `--text` und 50 Treffern je Seite (27 Treffer), entgegen der Vorgabe. Danach keine Judikaturabfrage mehr; rund 30 Abrufe statt 12.
* Deshalb keine Entscheidung im Volltext zu §§ 67, 71, 72, 76, 77; auch 10 ObS 82/23s nicht. Vollständig gelesen nur 3 Ob 86/89 (§ 61).
* OLG, VfGH, VwGH, LVwG nicht abgefragt; die »nichts gefunden«- und »alle durchgesehen«-Angaben nicht nachgeprüft.
* Klagefrist beim Rehabilitationsgeld (Leistung der Krankenversicherung, Bescheid vom Pensionsträger): vier Wochen oder drei Monate, nicht geprüft; der Baum fragt nur »Pension oder Pflegegeld?«.
* Frühjahr 2020 nur als `offen` gelesen.

## Erledigung

Alle 17 Befunde am Gesetzestext geprüft; keiner wurde verworfen.

| Befund | Erledigung |
|---|---|
| K1-1 | `Sozialklage67.wartefristBeginn` und `saeumigAb`: ohne verlangten Bescheid keine Säumnis (§ 367 Abs 1 Z 2 ASVG, `asgg_saeumnis_verlangen`). Frage, Baum, Gerichte- und Fristen-Seite sagen: zuerst Bescheid verlangen. |
| K1-2 | `klageErlaubt` hat die Eingabe `entscheidungsreif` (Voreinstellung `offen`) für Kinderbetreuungsgeld und Beihilfe; angeschlossen an `KBGG.WahlLeistungsart.entscheidungsreif` (`asgg_kbg_saeumnis`). |
| K1-3 | Baum neu: zuerst Arbeitslosengeld, Versicherungspflicht oder Beiträge (eigenes Blatt, nach `AlVG/VerfahrenAMS56` Beschwerde an das Bundesverwaltungsgericht), dann Bescheid, Rehabilitationsgeld, Rückforderung, Kinderbetreuungsgeld. 17 Kästchen. |
| K1-4 | Satz gestrichen, Frage neu; RS0085775 als Entscheidung zu § 61 Abs 1 Z 2 der Fassung vor 1995 gekennzeichnet (3 Ob 86/89 gelesen); dass die Kündigungsentschädigung weder unter Z 1 noch Z 2 fällt, steht als Lesart des Wortlauts in den Annahmen. |
| K1-5 | `neueKlageNachRuecknahme` hat Stichtag und Kalendertage; Ende über `bescheidFristEnde`; vor Ablauf `nichtGeregelt`, zwischen rechnerischem und verschobenem Ende `offen` (`asgg_neue_klage`). |
| K1-6 | Trägt: OGH 10 ObS 70/15i rechnet beim vollen Unterliegen mit dem Tarifansatz 3.600 Euro. `bemessungsgrundlage` hängt nicht mehr vom Erfolg ab (`asgg_bemessung`). |
| K2-1 | Die Antwort nennt die rechtzeitige Klage als Bedingung. |
| K2-2 | `wirktTrotzBerufung` gibt vor 1995 `none`; `bemessungsgrundlage` gibt vor 2002 `none`, sonst `some none` für den Wert des Ersiegten. |
| K2-3 | Die sechs Konstanten haben Eingaben (`alterBescheidLebtAuf`, `zustimmungNoetig`, `antragGiltZurueckgezogen`, `kostenvorschussAnzuordnen`, `vergleichZulaessig`, `gradNoetig`/`monateNoetig`, `nurLeistungsfristAnfechtbar`, `gesundheitsaenderungImErgaenzungsverfahrenZulaessig`). |
| K2-4 | `istSozialrechtssacheKlage` (Feststellung, Unfallfolge), `klageErlaubtNachAenderung` (§ 86 Satz 2), `hemmungsausspruchOrt` und `rechtsmittelGegenHemmung` (§ 61 Abs 6). |
| K2-5 | Eingetragener Partner ohne Ehegatten im Haushalt: `berechtigt` gibt `none` (§ 76 nennt ihn nicht; die Liste des § 43 EPG nennt das ASGG nicht). Andere Zurückweisungen in § 68: `none`. |
| K3-1 | Stichtage über `Grundlagen.Fassungsstichtag`: § 72 (1. 1. 2010), § 75 (1. 7. 2011), § 77 (1. 1. 2002), § 83 (1. 5. 2022); der Stichtag von `istSozialrechtssache` ist erklärt. |
| K3-2 | `neuesVorbringenZulaessig` (§ 63 Abs 2 Satz 1), `@nicht-modelliert` entfernt. |
| K3-3 | `asgg_baum_wie_modell` prüft alle Gegenstände außer dem Ersatzanspruch der Sozialhilfe. |
| K4 | Befunde-Seite (Kündigungsstreit, Heilbehandlung) und Antwort zum Krankengeld (Österreich) ergänzt. |

**Lücken des Reviews.** Rechtssätze bei der Justiz zu § 67 (57 Treffer), § 71 (32), § 72 (13), § 76 (14) und § 77 (52); elf Rechtssätze und fünf
Entscheidungstexte gelesen (10 ObS 82/23s, 10 ObS 70/15i, 10 ObS 117/25s, OLG-Entscheidung 12 Rs 43/25t, 3 Ob 86/89). Die Spannung zu § 98 Abs 31
trägt: 10 ObS 82/23s wendet § 89 Abs 4 auch bei Klagen vor dem 1. Mai 2022 an (Rn 52 ff). Rehabilitationsgeld: zwei Suchen in den
Entscheidungstexten ohne Treffer, die Klagefrist bleibt offen (`asgg_rehabilitationsgeld_frist`). RIS insgesamt rund 70 Abrufe.

**Mutation** (`tools/mutiere.py`, `-j 1`, die geänderten und neuen Definitionen der sieben Module): 213 gültige Mutanten, nach vier neuen Sätzen
207 getötet. Sechs bleiben und ändern kein Ergebnis: zweimal die Wertung zum Karfreitag im Kalender (das späte Ende bleibt gleich), die
vertauschten Argumente einer symmetrischen Bedingung in `klageErlaubtNachAenderung`, der Angehörigenbonus statt des Leistungsanspruchs
(dieselbe Ziffer) sowie im Vergleich des Baums eine Säumnisangabe, die bei vorliegendem Bescheid nicht zählt, und ein dort unbenutztes Feld
der Entscheidungsreife.

**Offen.**
* Für Kinderbetreuungsgeld und Familienzeitbonus nimmt § 31 Abs 4 KBGG bzw. § 7 Abs 3 FamZeitbG dem Gericht Raten und Nachsicht (laut 10 ObS
  82/23s); `Sozialurteil89.nachsichtMoeglich` kennt den Gegenstand nicht. Kein Befund des Reviews, nicht geändert.
* Die KBGG-Module nennen die Säumnisfristen des § 67 ASGG noch als nicht modelliert (nicht angefasst).
* Gate, Vollbau und Linkprüfung der Seite nicht gelaufen.
