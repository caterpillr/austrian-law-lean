# AktG Paket 7b (§§ 225c bis 234): Überprüfung, Gläubigerschutz, vereinfachte Verschmelzung, Neugründung

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer. Stand 25. Dezember 2026, Zweig aktg-7b.

## Umfang

Sechs Module unter `AustrianLawLean/AktG/`:

| Modul | Bestimmungen |
|---|---|
| `Ueberpruefung225c` | §§ 225c bis 225e |
| `Gremium225g` | §§ 225f bis 225h, 225m |
| `Ausgleich225i` | §§ 225i bis 225l |
| `Glaeubiger226` | §§ 226 bis 230 |
| `Vereinfacht231` | §§ 231, 232 |
| `Neugruendung233` | §§ 233, 234 |

Dazu zwei Fragen in `Fragen/Gesellschaften.lean` (zu wenige neue Aktien; Sicherheit für Gläubiger) und die Einträge in `stand/` samt zitierter älterer Fassungen.
`tools/stellen.py --streng`: 69/69 Absätze, 140/140 Sätze zugeordnet.

## Lesarten

* **§ 225c Abs 3 Z 2 (Mindestbeteiligung):** Der VfGH hat sie aufgehoben (G 175/10-12, BGBl I 98/2011). Für Anträge bis 9. November 2011 wird sie gerechnet (ab 2000; im Anlassfall nicht), danach nicht.
* **§ 225e Abs 2:** Ob die Monatsfrist materiell- oder verfahrensrechtlich ist, ließ OGH 6Ob317/03s offen. Beide Lesarten werden gerechnet; weichen sie ab, ist das Ergebnis `offen`.
* **§ 262 Abs 42:** Die 2019 geänderten Teile gelten, wenn der Beschluss nach § 225g Abs 1 nach dem 31. Juli 2019 gefasst wird. Ohne Beschluss gilt für Anträge ab 1. August 2019 das neue Recht (eigene Lesart), für frühere `offen`.
* **§ 225f Abs 4:** Gibt es zu Vertretende, aber keinen Antragsberechtigten, bleibt die Bestellung `offen`.
* **§ 225g Abs 6:** Die drei Monate beginnen mit dem auslösenden Ereignis; ob ihr Ende an freien Tagen rückt, bleibt offen.
* **§ 225j Abs 1:** fester Zinssatz bei Beginn der Verzinsung („zu diesem Zeitpunkt“); gleitend nur als benannte Lesart. Jahr zu 365 Tagen, abgerundet.
* **§ 227 Abs 3:** Fünf Jahre ab Bekanntmachung der Eintragung; bei möglicher Straftat im Sinn des § 1489 ABGB `offen` (wie § 101 Abs 2).
* **§ 228 Abs 3:** Reicht der Erlös nicht für alle gemeldeten Gläubiger, ist die Aufteilung nicht geregelt.
* **§ 231 Abs 1 Z 1:** Reichen nur indirekt gehaltene Aktien für die neun Zehntel, `offen`.
* **§ 234 Abs 4:** „jedenfalls dann“ begründet keinen Umkehrschluss.

## Mögliches Redaktionsversehen

* **§ 228 Abs 1 Satz 3** verweist auf „§ 225c Abs. 3 Z 2“, die seit 10. November 2011 nicht mehr besteht. Das Antragsrecht der Aktionäre ist seither `offen`.
* **§ 225h Abs 2 Satz 2** verweist auf die Voraussetzungen „gemäß Abs. 1 zweiter Satz“. Seit 1. August 2019 ist das der Satz „Ein Vergleich beendet das Schlichtungsverfahren.“; die Formerfordernisse stehen in Satz 1. Bei Formmangel ist das Ergebnis im neuen Recht `offen`.

## Wortvergleich je Funktion

### Ueberpruefung225c

| Funktion | Stelle | tragende Worte |
|---|---|---|
| `anspruch225c` | § 225c Abs 1 | „nicht angemessen festgelegt“ |
| `antragsberechtigt225c` | § 225c Abs 3, 4 | „bis zur Antragstellung“ |
| `mindestbeteiligungErfuellt225c` | § 225c Abs 3 Z 2 (aufgehoben) | Z 2 aF, nicht im heutigen Text |
| `verzichtWirkt225d` | § 225d | „schriftlich oder zur Niederschrift“ |
| `aussStrGAnwendbar225e` | § 225e Abs 1 | „Abänderungsverfahren“ |
| `monatsende225e` | § 225e Abs 2 Satz 1 | „binnen eines Monats“ |
| `rechtzeitig225e` | § 225e Abs 2 Satz 1, 3 | „binnen eines Monats“ |
| `antragRechtzeitig225e` | § 225e Abs 2 Satz 1, 3 | „unzulässig“ |
| `bekanntmachungInOrdnung225e` | § 225e Abs 2 Satz 2, 3 | „Bekanntmachungsblättern“ |
| `antragsgegner225e` | § 225e Abs 3 Satz 1 | „gegen die übernehmende Gesellschaft zu richten“ |
| `ermaechtigungsantrag225e` | § 225e Abs 3 Satz 2 | „erster Instanz“ |
| `rechtsmittelbefugnis225e` | § 225e Abs 4 Satz 1, 2 | „Vorstellung“ |
| `rekursfristEnde225e` | § 225e Abs 4 Satz 3 | „vier Wochen“ |
| `rekursRechtzeitig225e` | § 225e Abs 4 Satz 3 | „vier Wochen“ |
| `beantwortungsfristEnde225e` | § 225e Abs 4 Satz 4 | „Rekursbeantwortung“ |
| `beantwortungsberechtigt225e` | § 225e Abs 4 Satz 4 | „den anderen Parteien zuzustellen“ |

### Gremium225g

| Funktion | Stelle | tragende Worte |
|---|---|---|
| `regime225` | § 262 Abs 42 | Übergangsregel, nicht in §§ 225f bis 225m |
| `vertreterBestellen225f` | § 225f Abs 1, 4 | „verzichtet“ |
| `haftungVertreter225f` | § 225f Abs 2 | „grober Fahrlässigkeit“ |
| `bestellbar225f` | § 225f Abs 3 | „Rechtsanwälte, Notare sowie Wirtschaftsprüfer“ |
| `entlohnungVertreter225f` | § 225f Abs 5 Satz 1, 4 | „Barauslagen“ |
| `vorschussZulaessig225f` | § 225f Abs 5 Satz 3 | „Verlangen“ |
| `weiterfuehren225f` | § 225f Abs 6 | „sämtlicher Anträge“ |
| `jahresende225g` | § 225g Abs 1 Satz 3 | „Sachverständigen“ |
| `fortsetzungVerlangbar225g` | § 225g Abs 1 Satz 2, 3 | „eines Jahres“ |
| `mitglieder225g` | § 225g Abs 2 | „börsenotierte Gesellschaft“ |
| `beschlussfaehig225g` | § 225g Abs 5 Satz 1 | „beschlußfähig“ |
| `beschlossen225g` | § 225g Abs 5 Satz 2 | „Stimmenthaltung“ |
| `berichtFaelligBis225g` | § 225g Abs 6 Satz 2, 3 | „drei Monaten“ |
| `neuerlicheBeauftragung225g` | § 225g Abs 6 Satz 4 | „wesentlich erhöht“ |
| `auskunftspflicht225g` | § 225g Abs 7 | „Auskünfte“ |
| `vergleichFormgerecht225h` | § 225h Abs 1 Satz 1 | „Vollschrift“ |
| `genehmigungZuErteilen225h` | § 225h Abs 2 Satz 2 | „Genehmigung ist zu erteilen“ |
| `vergleichWirkung225h` | § 225h Abs 1 Satz 2, Abs 2 Satz 3 | „Schlichtungsverfahren“ |
| `bestellbar225m` | § 225m Abs 1, 4 | „75. Lebensjahr“ |
| `beisitzerGeeignet225m` | § 225m Abs 2 Z 2 | „zehn Jahre“ |
| `besetzungVollstaendig225m` | § 225m Abs 2 | „Stellvertreter“ |
| `funktionsende225m` | § 225m Abs 3 | „fünf Jahre“ |
| `satz225m` | § 225m Abs 6 Satz 1 | „halbe Stunde“ |
| `sitzungsverguetung225m` | § 225m Abs 6 Satz 1 | „halbe Stunde“ |
| `berichtsverguetung225m` | § 225m Abs 6 Satz 2 | „2500 Euro“ |

### Ausgleich225i

| Funktion | Stelle | tragende Worte |
|---|---|---|
| `wirkt225i` | § 225i Abs 1, 2 | „alle Aktionäre“ |
| `wirksam225i` | § 225i Abs 1 Satz 2 | „Rechtskraft“ |
| `zuzahlungJeAktie225i` | § 225i Abs 1 Satz 3 | „auch wenn“ |
| `gesamtwert225i` | § 225i Abs 3 | „Gesamtwert“ |
| `zinssatz225j` | § 225j Abs 1 | „Basiszinssatz“ |
| `zinsen225j` | § 225j Abs 1 | „Basiszinssatz“ |
| `aktienquellen225j` | § 225j Abs 2 Satz 1, 2 | „eigene Aktien“ |
| `neueAusFreienRuecklagen225j` | § 225j Abs 2 Satz 3 | „freien Rücklagen“ |
| `neueAktienZulaessig225j` | § 225j Abs 2 Satz 3 | „Nettoaktivvermögen“ |
| `pruefungNoetig225j` | § 225j Abs 2 Satz 4 | „letzteren Fall“ |
| `empfaengerNeuerAktien225j` | § 225j Abs 2 Satz 2 | „Einlagen“ |
| `bekanntzumachen225k` | § 225k | „unverzüglich“ |
| `zunaechstTraegt225l` | § 225l Abs 1, 2 Satz 1 | „selbst“ |
| `antragstellerKosten225l` | § 225l Abs 1 Satz 2 | „insoweit“ |
| `vertretungskosten225l` | § 225l Abs 2 Satz 2 | „beträchtliche Abweichungen“ |
| `ratgVorGremium225l` | § 225l Abs 2 Satz 2 | „RATG sinngemäß“ |
| `kostengrundlage225l` | § 225l Abs 2 Satz 3 | „§ 14 lit. a“ |
| `vollErsatzBeiMangelhaftenBerichten225l` | § 225l Abs 3 | „zur Gänze“ |

### Glaeubiger226

| Funktion | Stelle | tragende Worte |
|---|---|---|
| `sicherheit226` | § 226 Abs 1, 2 | „sechs Monaten“ |
| `hinweisInVeroeffentlichung226` | § 226 Abs 1 Satz 2 | „hinzuweisen“ |
| `sonderrechteGewahrt226` | § 226 Abs 3 | „gleichwertige Rechte“ |
| `ersatz227` | § 227 Abs 1 | „Sorgfaltspflicht“ |
| `vereinigung227` | § 227 Abs 2 | „fortbestehend“ |
| `rechtzeitig227` | § 227 Abs 3, § 229 | „fünf Jahren“ |
| `geltendmachung228` | § 228 Abs 1 Satz 1 | „besonderen Vertreter“ |
| `antragAktionaer228` | § 228 Abs 1 Satz 2, 3 | „§ 225c Abs. 3 Z 2“ |
| `antragGlaeubiger228` | § 228 Abs 1 Satz 4 | „Befriedigung oder Sicherstellung“ |
| `aufforderungInOrdnung228` | § 228 Abs 2 | „einen Monat“ |
| `offeneForderung228` | § 228 Abs 3 | „Gläubiger“ |
| `verteilung228` | § 228 Abs 3 | „Gläubiger“ |
| `auslagenErsatz228` | § 228 Abs 4 | „notwendigen baren Auslagen“ |
| `klagegegner230` | § 230 Abs 1 | „gegen die übernehmende Gesellschaft“ |
| `wirkungBleibt230` | § 230 Abs 2 Satz 1 | „unberührt“ |
| `aenderungOhne235_230` | § 230 Abs 2 Satz 2 | „§ 235“ |

### Vereinfacht231

| Funktion | Stelle | tragende Worte |
|---|---|---|
| `zustimmungUebernehmende231` | § 231 Abs 1 | „neun Zehntel“ |
| `offenlegungstag231` | § 231 Abs 2 | „maßgebend“ |
| `verlangenBerechtigt231` | § 231 Abs 3 Satz 1, 2 | „fünf vom Hundert“ |
| `hinweisInVeroeffentlichung231` | § 231 Abs 3 Satz 3 | „hinzuweisen“ |
| `fristbeginn231` | § 232 Abs 1a Satz 2 | „Bereitstellung“ |
| `verlangenRechtzeitig231` | § 231 Abs 3 Satz 1 | „Monat“ |
| `alleAktien232` | § 232 Abs 1 Satz 1 | „direkt oder indirekt“ |
| `erforderlich232` | § 232 Abs 1 Satz 1 | „soweit“ |
| `haftung232` | § 232 Abs 1 Satz 2 | „Verschmelzungsprüfer“ |
| `zustimmungUebertragendeErforderlich232` | § 232 Abs 1a Satz 1 | „nicht erforderlich“ |
| `eintragungNachWartefrist232` | § 232 Abs 1a Satz 2 | „ein Monat“ |
| `anwendbarTrotzVerzicht232` | § 232 Abs 2 | „verzichten“ |
| `informationAufsichtsrat232` | § 232 Abs 3 Satz 1 | „unverzüglich über die geplante Verschmelzung zu informieren“ |
| `arbeitnehmerInfo232` | § 232 Abs 3 Satz 2 | „Arbeitnehmer“ |

### Neugruendung233

| Funktion | Stelle | tragende Worte |
|---|---|---|
| `verweisung233` | § 233 Abs 1 Satz 1 | „sinngemäß“ |
| `giltAls233` | § 233 Abs 1 Satz 2, Abs 3 Satz 2 | „übertragende“ |
| `bestellungWirksam233` | § 233 Abs 2 | „Zustimmung“ |
| `gruendungsvorschrift233` | § 233 Abs 3 Satz 1 | „Gründung“ |
| `uebernahmePflicht233` | § 233 Abs 3 Satz 3 | „zu übernehmen“ |
| `pruefungNeueGesellschaft233` | § 233 Abs 3 Satz 4 | „Prüfung“ |
| `prueferKannVerschmelzungspruefer233` | § 233 Abs 3 Satz 5 | „Verschmelzungsprüfer“ |
| `anmeldungRichtig233` | § 233 Abs 4 Satz 1, 2 | „Sitz“ |
| `anmeldungVollstaendig233` | § 233 Abs 4 Satz 3 | „beizuschließen“ |
| `eintragungZugleich233` | § 233 Abs 5 | „Zugleich mit der Verschmelzung“ |
| `veroeffentlichung233` | § 233 Abs 6 | „Gattung“ |
| `verschmelzbar234` | § 234 Abs 1 | „Gewährung von Aktien“ |
| `ersatzorgan234` | § 234 Abs 2 | „Geschäftsführer“ |
| `gmbhRecht234` | § 234 Abs 3 | „§§ 97 bis 100“ |
| `pruefungPflicht234` | § 234 Abs 4 | „jedenfalls“ |

## Rechtsprechung

Die Abfragen (RIS Justiz und VfGH, 25. Dezember 2026) stehen samt Trefferzahlen in den Modulköpfen. Zitiert sind 14 Rechtssätze, ein Erkenntnis des VfGH und zwei Entscheidungen ohne Rechtssatz (6Ob317/03s, 6Ob246/20z); die wörtlichen Zitate sind mit den RIS-Texten abgeglichen. Als Spannungen mit Art geführt sind RS0133932 (§ 225e Abs 4), RS0132876 (§ 225i Abs 1) und RS0133049 (§ 230 Abs 2).

## Schnittstellen

* **Pakete 1 bis 6:** § 230 betrifft die Anfechtung nach §§ 195 ff (Paket 6, Anfechtungsgründe hier nicht gerechnet); § 228 Abs 3 nimmt die Verteilung nach § 212 Abs 2 sinngemäß nur für gleiche Einlagen und eine Gattung.
* **Paket 7a (§§ 209 bis 225b):** §§ 220 bis 224 und 225a werden verwiesen, nicht nachgebaut (§§ 231 bis 234); § 225j Abs 2 Satz 5 verweist auf § 223 Abs 1. Paket 7a ergänzt ebenfalls Fragen vor dem Abschnitt Genossenschaft (beim Mergen beide behalten).
* **GmbHG:** `sicherheit226` rechnet über `GmbHG.Verschmelzung96.sicherheit96` (§ 96 Abs 2 GmbHG verweist auf § 226). `sicherheit96` zählt immer ab der Eintragung; das ist geltendes Recht, für Eintragungen vor dem 1. Dezember 2022 rechnet `sicherheit226` ab der Veröffentlichung. `sonderrechteGewahrt226` und `GmbHG.Verschmelzung96.rechteInhaber96` betreffen denselben § 226 Abs 3. §§ 97 bis 100 GmbHG sind verwiesen.
* **UGB:** Bekanntmachung nach § 10 (Vollzugstag); Ausschlussgründe nach §§ 270 bis 271a als Wertung; § 202 Abs 1 (Buchwerte) als Eingabe.
* **BörseG, ÜbG:** „börsenotiert“ ist Eingabe.
* **AktG/Grundzuege:** keine Überschneidung.

## Nicht modelliert

Gründe je Stelle stehen in den Modulköpfen (`@nicht-modelliert`): vor allem Höhe von Kosten und Vergütungen nach Ermessen, Geschäftsordnung und Kanzlei des Gremiums, Verfahrensschritte des Gerichts, Verschwiegenheit, die Bewertung selbst, das Recht vor den jeweils genannten Stichtagen.

## Geänderte Ergebnisse

Keine. Kein bestehendes Modul wurde geändert.

## Geänderte Signaturen

Keine.

## Mutation

`tools/mutiere.py` über die sechs Module (`-j 1`):

| Modul | Mutanten | gültig | getötet | überlebt |
|---|---|---|---|---|
| `Ueberpruefung225c` | 105 | 88 | 87 | 1 |
| `Gremium225g` | 216 | 176 | 174 | 2 |
| `Ausgleich225i` | 98 | 75 | 72 | 3 |
| `Glaeubiger226` | 113 | 87 | 86 | 1 |
| `Vereinfacht231` | 102 | 86 | 85 | 1 |
| `Neugruendung233` | 111 | 102 | 91 | 11 |
| Summe | 745 | 614 | 595 | 19 |

Alle 19 Überlebenden sind gleichwertig:

* `rechtzeitig225e` und `berichtFaelligBis225g`: Das Karfreitags-Kennzeichen wirkt bei § 126 ZPO nicht.
* `beschlossen225g`: „<“ und „≤“ stimmen überein, weil drei und fünf ungerade sind.
* `zinsen225j` (zwei): Die Lesart „jeweils“ ergibt bei gleichem Satz dasselbe.
* `neueAktienZulaessig225j`, `sonderrechteGewahrt226`, `bestellungWirksam233` (je einer): vertauschte Argumente einer kommutativen Verknüpfung.
* `verlangenBerechtigt231`: Ein Vorgabewert 51 statt 50 verschwindet im Minimum.
* `Neugruendung233` (zehn): `fassung233alt` und `fassung234` sind derselbe Tag.

Ohne gültigen Werkzeug-Mutanten: `pruefungNoetig225j` (ihr Satz `aktien_225j` prüft alle vier Zweige). Ohne brechenden Mutanten: die Unerheblichkeits-Sätze (`zuzahlung_225i`, `beschluss_befreit_nicht_227`, `unerheblich_230`, `unerheblich_232`, `unerheblich_233`) und `gmbhSeite_234`, das eine Funktion des GmbHG prüft.

## Werkzeuge

* `verify/check_sources.sh --ohne-tests`: OK.
* `verify/zitate_gate.py`, `test_ris.py`, `test_gesetze.py`, `test_rechtsprechung.py`, `hash_gate.py`, `kernlogik.py`: grün, keine neuen Verstöße.
* `tools/stellen.py --streng`: 0 Fehler, 0 Warnungen. `tools/hinweise.py --nur-fehler`: 0 Fehler.
* Spannungsnamen, `tools/module_erzeugen.py --pruefen`: ohne Befund.
* Bau der sechs Module und von `Fragen/Gesellschaften` mit `--wfail`: fehlerfrei.

## Nicht geprüft

* Kein Gate, kein Vollbau, kein Link-Check der API-Seiten.
* Die Treffer der Textsuchen zu §§ 225f, 225j, 227, 228 und 231 sind nicht oder nicht vollständig durchgesehen; VwGH nicht abgefragt.
* Ältere Fassungen sind nur so weit gelesen, wie sie für die genannten Stichtage nötig waren; Schillingbeträge vor 2000 sind nicht erfasst.
* RIS: Neben den Dokumenten im Volltext wurden zum Fassungsvergleich die Vorfassungen der Paragraphen abgerufen, zusammen mehr als die vorgesehenen rund 30 Abfragen (mit 3 Sekunden Abstand).
* Unabhängiges Review steht aus.
