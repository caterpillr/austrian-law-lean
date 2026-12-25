# Review GewO, Paket 8 (§§ 337 bis 358)

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

Stand: Zweig `gewo-8` (77981be1f, mit main f20da70ea). Nur gelesen und von Hand gerechnet: kein Build, keine Mutation, kein Gate, keine eigenen Mutanten.

**Urteil: nicht reif** (drei Befunde der Klasse 1, davon einer in einer Antwort für Laien). Die Korrekturen selbst sind überschaubar.

Zahl je Klasse: Klasse 1: 3, Klasse 2: 6, Klasse 3: 3, Klasse 4: 3.

Dateien ohne Pfadangabe liegen in `AustrianLawLean/GewO/`.

## Befunde

### Klasse 1: falsches Recht

1. **§ 356a Abs 6** (`10007517/p356a/abs6/satz1`, `…/satz2`), `Mitanwendung356a.lean:200`, `beiAuslaendischemVerfahren`, ebenso `staat_faelle`.
   Falsch: Das Ergebnis ist `[.ergebnisseUndEntscheidungUebermitteln]`. Der Text verlangt: „so hat die Behörde im Sinne des Abs. 1 vorzugehen“ (Bekanntgabe) und „Bei der Behörde eingelangte Stellungnahmen sind von der Behörde dem Staat zu übermitteln“. Ergebnisse und Entscheidung eines eigenen Verfahrens kommen nicht vor.
   Richtig: eigene Leistungen ‚nach Abs 1 bekannt geben‘ und ‚eingelangte Stellungnahmen an den Staat übermitteln‘.

2. **§ 340 Abs 1 mit §§ 127, 136a, 136b, 136e, 137c** (`10007517/p340/abs1/satz1`), `Anmeldung339.lean:257`, `darfBeginnen`; `Fragen/Gewerbe.lean` `frage_gewerbeanmeldung_anfangen`.
   Falsch: Ausser bei den Ziffern des § 95 antwortet die Funktion ‚ja‘ ab dem Tag der Anmeldung. Die Module des Projekts zitieren selbst das Gegenteil: § 137c Abs 3 Satz 3 („erst ab dem Zeitpunkt der Eintragung in das GISA“), § 136e Abs 2 Schlussteil, § 136a Abs 4 Satz 2, § 136b Abs 2 Satz 2, für die Reiseleistungen § 127 Abs 2 Satz 2. Die Rauchfangkehrer-Sicherheitstätigkeiten nimmt nur der Doc-Kommentar aus, der Code antwortet ‚ja‘. VwGH Ra 2026/04/0045 (Rechtssatz L05, gelesen) nennt die Versicherungsvermittlung ausdrücklich als ‚ebenfalls nicht konstitutiv‘.
   Richtig: die Eintragungsfälle als Eingabe oder Verweis rechnen (bzw. ‚nicht geregelt‘) und in der Antwort nennen: ‚bei manchen Gewerben erst mit dem rechtskräftigen Bescheid oder mit der Eintragung im Register‘.

3. **§ 356b Abs 4** (`10007517/p356b/abs4`), `Mitanwendung356a.lean:223, 237, 263, 278, 288, 316`.
   Falsch: „Die Abs. 1 bis 3 gelten nicht“ für AWG- und UVP-Anlagen, aber `konzentrationsfolgen`, `wrgMitanzuwenden`, `wrgBestimmungMitanzuwenden`, `planungsorganRechte` und `wahrnehmungDurchGewerbebehoerde` haben keinen Parameter dafür und antworten auch für solche Anlagen, etwa ‚Gewerbebehörde nimmt wahr: ja‘. `zuKoordinieren` (Abs 2) ebenso. `gesonderteGenehmigungEntfaellt` gibt für AWG/UVP `.gilt false`: Der Text sagt nur, dass § 356b nicht gilt, nicht, dass gesonderte Genehmigungen nötig bleiben.
   Richtig: in allen Funktionen zu Abs 1 bis 3 Abs 4 berücksichtigen und `.nichtGeregelt` liefern.

### Klasse 2: fehlende Stelle oder unehrlicher Ergebnistyp

4. **§ 338 Abs 1 Satz 1** (`10007517/p338/abs1/satz1`), `Kontrolle338.lean:154`; `frage_gewerbekontrolle_ohne_ankuendigung`.
   Falsch: Ausserhalb der Betriebszeiten `.gilt .nein`, ein Umkehrschluss ohne ‚nur‘. Zugleich hat `mitwirkungspflicht` (Zeile 204) für das Ermöglichen des Betretens keine Zeitbedingung: Das Modell sagt ‚nicht befugt‘ und ‚muss ermöglichen‘.
   Richtig: entweder den Schluss begründen (die Befugnis ist Eingriffsnorm und nennt nur diese Zeit) und als Annahme ausweisen, oder `.nichtGeregelt`; die Zeit auch bei der Mitwirkung führen. Den Antwortsatz ‚gibt dieses Recht nichts her‘ klar fassen.

5. **§ 344a Abs 1** (`10007517/p344a/abs1`), `Gisa342.lean:184`, `verfahrenNachEndigung`.
   Falsch: Die Verfahrensart fehlt. Jedes nicht abgeschlossene Verfahren wird zum Feststellungsverfahren.
   Richtig: Parameter für § 87 Abs 1 Z 3a, § 91 Abs 1, § 91 Abs 2, sonst ‚nicht geregelt‘.

6. **§ 349 Abs 1 Z 2** (`10007517/p349/abs1/z2`), `Feststellung346.lean:223`, `ministerZustaendig`.
   Falsch: Die Bedingung „die Gegenstand einer Gewerbeanmeldung ist“ fehlt.
   Richtig: als Parameter führen.

7. **§ 356a Abs 4 Satz 2** (`10007517/p356a/abs4/satz2`), `Mitanwendung356a.lean:190`.
   Falsch: `konsultationenErforderlich == .ja` behandelt `.offen` wie ‚nein‘ (AGENTS.md 3.2).
   Richtig: `.offen` im Ergebnis weitergeben.

8. **§ 352 Abs 5 Satz 2** (`10007517/p352/abs5/satz2`), `frage_meisterpruefung_einsicht`.
   Falsch: ‚Später haben Sie darauf keinen Anspruch mehr‘ ist allgemein behauptet; gerechnet ist nur der Anspruch aus § 352. Andere Grundlagen (Datenschutzrecht, Akteneinsicht) wurden nicht geprüft.
   Richtig: ‚Nach der Gewerbeordnung haben Sie dieses Recht nur ein Jahr lang.‘

9. **§ 339 Abs 1** (`10007517/p339/abs1`), `Anmeldung339.lean:81`.
   Falsch: Als nicht modelliert geführt (‚kein Tatbestand‘), obwohl er Pflicht und Zuständigkeit nennt und `anzeigeStelle` die gleichartige Zuständigkeit für Anzeigen rechnet.
   Richtig: Stelle der Anmeldung rechnen.

### Klasse 3: schwacher Satz oder Test

10. **Konstanten, Durchreichungen, Aliase** mit `@key`: `originalVerlangbar` (`Anmeldung339.lean:167`, gibt die Eingabe zurück), `weisungsgebunden` (`Kontrolle338.lean:129`, Alias), `stellenwahlFrei` (`Pruefung350.lean:304`), `abgesondertesRechtsmittel` (`Anlagenantrag353.lean:315`), `praejudiziertSpaetereFeststellungen` (`Nachbarn356.lean:261`), `zuHoeren348` (`Feststellung346.lean:184`), `ergebnisBekanntgabe` (`Pruefung350.lean:345`), `mitteilung` (`Gisa342.lean:138`, lässt ausserdem „unter Angabe der jeweils zuständigen Behörde“ weg). Bei `berechtigungFeststellen` ist `vonAmtsWegen` Eingabe und Ergebnis zugleich. Richtig: eine Tatsache rechnen oder als nicht modelliert führen.

11. **Satznamen:** `python3 doppelte-saetze.py` meldet zehn mehrfach vergebene, inhaltsleere Namen: `beginn_je_funktion`, `vor_beginn`, `rand_faelle`, `ablauf_faelle`, `bekanntgabe_faelle`, `bestellung_faelle`, `folge_faelle`, `kumulativ_faelle`, `mitwirkung_faelle`, `rechtsmittel_faelle`. Vorschlag: Gegenstand und Aussage nennen, z. B. `anmeldung_vor_fassung_ohne_antwort`, `anlagenantrag_fassungsgrenzen`, `nachbar_verliert_parteistellung_ohne_einwendung`, `pruefungsanmeldung_sechs_wochen`.

12. **§ 340** `Gewerbe.lean:411`, `ausuebung` (älteres Modul, Schnittstelle): ‚darf ausüben‘ schon mit der Anmeldung, auch für § 95-Gewerbe, im Widerspruch zu `darfBeginnen`. Nicht vom Paket verursacht; beim Fix zu Befund 2 mitklären.

### Klasse 4: Prosa

13. **§ 353b Abs 5**, `Anlagenantrag353.lean:302`: Der Doc-Text sagt nicht, dass die Anordnung sonst nicht gesondert anfechtbar ist (§ 63 Abs 2 AVG: erst mit dem Bescheid). ‚Nicht anfechtbar‘ liest sich endgültig.

14. **§ 338 Abs 9 Satz 2 und 7**, `Kontrolle338.lean:72–73`: ‚Inhalt hier nicht gelesen‘ ist kein Grund aus dem Recht. Entweder MING lesen oder offen als Lücke nennen.

15. **Antworttexte:** ‚rechtskräftig‘ und ‚Parteistellung‘ sind für Laien nicht erklärt (AGENTS.md 3c).

## Werkzeuge

* `tools/stellen.py … --streng`: 134/134 Absätze, 311/311 Sätze, 0 Fehler, 0 Warnungen.
* `tools/hinweise.py` (mit und ohne `--nur-fehler`): 0 Fehler, 0 Hinweise; 0 Rechtssatz-Zitate geprüft (nichts einzuordnen).
* `verify/zitate_gate.py`: besteht. Je Datei mit `tools/zitate.py --offline`: OK; bei `Mitanwendung356a` fehlt ein Dokument im Zwischenspeicher, die Datei ist damit nicht geprüft.
* `verify/kernlogik.py`: 0 harte Verstösse, 7 Warnungen (die angezeigten liegen ausserhalb der neun Module).
* `spannung-namen.py`: ohne Ausgabe. Alle neun Module führen unter Spannungen ‚Keine belegte‘; eine ‚Art‘ ist daher nirgends zu prüfen.
* `tools/mutiere.py`: nur der Paketbericht gelesen (1174 Mutanten, 1058 gültig, 41 erklärte Überlebende).

## Wortvergleich

| Modul / Funktionen (Stelle) | Ergebnis |
|---|---|
| Kontrolle338: `eigenerWirkungsbereichGemeinde` (§ 337), `uebertragenerWirkungsbereich`, `verstaendigungGewahrt`, `urkundeVorzuweisen`, `ausweispflicht` (§ 338 Abs 1), `mitwirkungspflicht` (Abs 2), `probeZulaessig`, `auszufolgen`, `entschaedigung`, `stoerungZuVermeiden` (Abs 3 ff.), `verwendungZulaessig`, `verstaendigungAndererBehoerdenErlaubt`, `zusammenarbeitspflicht`, `bevZustaendig`, `bevVerstaendigung`, `bvbBeratungStattStrafe`, `tkkBeauftragbar` | stimmt (zu `mitwirkungspflicht` siehe Befund 4) |
| `betretenBefugt` (§ 338 Abs 1 Satz 1) | Abweichung, Befund 4 |
| `weisungsgebunden` | Alias, Befund 10 |
| Anmeldung339: `standortangabe`, `fehlendeAngaben`, `belege`, `belegEingelangtAm`, `belegEntbehrlich`, `abfrageZulaessig` (§ 339), `tagDerAnmeldung`, `voraussetzungen`, `erledigung`, `umgehendEinzutragen`, `dreiMonateEnde`, `innerhalbDreiMonate`, `anhaengigesBeruecksichtigen`, `rauchfangkehrerBescheidNoetig`, `rauchfangkehrerEintrag`, `eintragungVerweigern`, `saeumnisbeschwerde` (§ 340), `geschaeftsfuehrerBelege`, `filialAnsuchenstelle` (§ 341) | stimmt |
| `originalVerlangbar` | Durchreichung, Befund 10 |
| `darfBeginnen` | Abweichung, Befund 2 |
| Gisa342: `authentifiziert`, `fehlendeVoraussetzungen`, `erledigungsweg` (§ 342), `giltAlsGenehmigt` (§ 343), `erklaerungGenuegtFuerAuslandsgruende`, `registerpruefungEinflusspersonenGenuegt`, `registerpruefungRechtstraegerGenuegt` (§ 344), `feststellungMitErledigung`, `feststellungMitAufforderung` (§ 344a) | stimmt |
| `mitteilung` (§ 343 Abs 3) | unvollständig, Befund 10 |
| `verfahrenNachEndigung` | Abweichung, Befund 5 |
| Anzeigen345: `anwendbar`, `anzeigeStelle`, `belege`, `standortangabenNachP339`, `belegEntbehrlich`, `erledigungAnzeige`, `aenderung81`, `zweiMonateEnde`, `bescheidRechtzeitig`, `betriebDerAenderungErlaubt` (§ 345) | stimmt |
| Feststellung346: `gutachtenAufforderbar`, `gutachtenGliederung`, `gutachtenFristEnde`, `bescheidFristEnde`, `bescheidRechtzeitig`, `gutachtenRechtzeitig` (§ 346), `industrieAnmeldungUntersagen`, `industrieFeststellung`, `zuHoeren347`, `sechsWochenEnde`, `beschwerdeGrund`, `beschwerderecht347` (§ 347), `zuEntscheiden348`, `beschwerderecht348`, `feststellungsinhalt` (§ 348), `antragsberechtigt`, `antragFormgerecht`, `zurueckweisungMoeglich`, `antragVonAmtsWegen`, `stellungnahmen`, `parteiMitRechtsmittel` (§ 349) | stimmt |
| `zuHoeren348`, `berechtigungFeststellen` | Befund 10 |
| `ministerZustaendig` | Abweichung, Befund 6 |
| Pruefung350: `zusaetzlicheBeisitzerHoechstens`, `kommissionZulaessig`, `kommissionenZuBilden`, `vonKommissionsbildungAbsehbar`, `bestellungBis`, `vorsitzGeeignet`, `vorsitzZuBeachten`, `beisitzerGeeignet`, `adHocBetrauungZulaessig`, `eintragungStattzugeben`, `bescheidUeberNichteintragung`, `befangen`, `pruefersVersprechen` (§ 351), `jahresterminErfuellt`, `imRegelabstand`, `anmeldungZurPruefungRechtzeitig`, `zulassung`, `muendlicherTeilOeffentlich`, `vorGesamterKommission`, `einsichtZuGewaehren`, `pruefungBestanden`, `auszeichnung`, `ergebnisNachStimmen`, `bestaetigungen`, `abschluss`, `nichtZuWiederholenFestlegbar`, `bescheidUeberAnrechnung`, `abweichendeMethodeRecht`, `ungueltigErklaerbar`, `beschwerderechtKandidat`, `befreit` (§ 352), `gebuehrenDeckend` (§ 352a Abs 3), `verarbeitungErmaechtigt` (§ 352b) | stimmt |
| `stellenwahlFrei`, `ergebnisBekanntgabe` | Befund 10 |
| Anlagenantrag353: `verlangt`, `fehlendeUnterlagen`, `verzeichnisGenuegt`, `ausfertigungen`, `folgeFehlender` (§ 353), `fehlendeIppcAngaben`, `planungsorganVorabAnzeigen`, `berichtMaengel` (§ 353a), `antragRechtzeitig353b`, `antragFolge`, `erlagsauftragFristEnde`, `erlagsstand`, `beginnEntscheidungsfrist`, `kostenTraegtAntragsteller` (§ 353b), `vorabGenehmigungMoeglich` (§ 354), `gemeindeZuHoeren`, `sicherheitsbehoerdeZuHoeren` (§ 355) | stimmt. Randfall: `beginnEntscheidungsfrist` nimmt bei noch nicht rechtskräftiger Zurückweisung den Ablauf der Erlagsfrist |
| `verfahrensanordnungAnfechtbar` | Befund 13 |
| `abgesondertesRechtsmittel` | Befund 10 |
| Nachbarn356: `fehlendeWege`, `fehlenderInhalt`, `anschlagZuDulden`, `besondereFormEingehalten`, `kundmachung`, `parteistellung356`, `besichtigungGestattet` (§ 356), `zustellbevollmaechtigterAuftragbar`, `fristZulaessig`, `bevollmaechtigtenstand` (§ 356c), `privatrechtlicheEinwendung` (§ 357), `abs1Sinngemaess` | stimmt |
| `parteiImFolgeverfahren` | klein: die Einschränkung ‚insoweit‘ des Abs 4 geht verloren |
| `feststellung358` (§ 358) | klein: `(_, .ja, .ja)` unterbricht auch, wenn die Offenkundigkeit `.offen` ist |
| `praejudiziertSpaetereFeststellungen` | Befund 10 |
| Mitanwendung356a: `fehlendeBekanntgabewege`, `angabeInBekanntgabeZulaessig`, `fehlendeInformationen`, `einsichtsfristGenuegt`, `staatBenachrichtigen`, `benachrichtigungRechtzeitig`, `absaetzeDreiBisSechsAnwendbar` (§ 356a), `konzentrationAnwendbar`, `geltenImForstverfahren`, `umweltorganisationRechte` (§ 356b), `erfasst`, `beiWenigerStrengenGrenzwerten`, `generalgenehmigungZuErteilen`, `spezialgenehmigungNoetig`, `spezialgenehmigungErloschen` (§§ 356d, 356e), `rechtsmittel356f`, `bereitstellungGenuegt`, `zugestelltAm`, `beschwerdefristEnde`, `akteneinsichtZuGewaehren` (§ 356f) | stimmt |
| `leistungenAnTeilnehmendenStaat` | Befund 7 |
| `beiAuslaendischemVerfahren` | falsch, Befund 1 |
| `gesonderteGenehmigungEntfaellt`, `konzentrationsfolgen`, `wrgMitanzuwenden`, `wrgBestimmungMitanzuwenden`, `planungsorganRechte`, `zuKoordinieren`, `wahrnehmungDurchGewerbebehoerde` | Abweichung, Befund 3 |

## Zusatzfragen

**1. Nicht modelliert.** § 338 Abs 6: trägt. Abs 8 Satz 1 und 3: trägt (Organisationsauftrag). Abs 9 Satz 2 und 7: Befund 14. § 339 Abs 1: trägt nicht (Befund 9). Abs 3 Z 2 Satz 2 und Abs 4 Satz 1: trägt. § 345 Abs 3 Satz 1: trägt (Verweis auf § 339 Abs 4, der als Wegwahl offen ist). Abs 6 Satz 2 und 4: trägt. § 348 Abs 2 Satz 3: trägt. § 350: trägt (übertragener Wirkungsbereich steht in `Kontrolle338`). §§ 351, 352: die genannten Sätze sind Organisation ohne eigene Rechtsfolge; die Niederschrift (§ 352 Abs 6) gibt nach diesem Text kein Einsichtsrecht. § 352a: Verordnungsauftrag; Abs 3 Satz 2 erlaubt eine Gebührenermässigung (‚kann‘), das wäre für Kandidaten eine Erwähnung wert, rechenbar ist es nicht. § 356a Abs 1 Satz 3 und Abs 8: trägt.

**2. § 338.** Lagerräume sind erfasst. ‚Nur in den Betriebszeiten‘: Befund 4; eine Alternative (Gefahr, Verdacht) steht im gelesenen Text nicht, ein Vergleich mit anderen Gesetzen wurde nicht gemacht. Verständigung spätestens beim Betreten, Probe, Entschädigung mit 36 Euro, Abs 7, Datenweitergabe: ohne Befund. Abs 9: Befund 14.

**3. §§ 339 bis 341.** Belege, Tag der Anmeldung (Einlangen aller Nachweise und Wirksamkeiten), Frist von drei Monaten, Säumnisbeschwerde (die Frist des Materiengesetzes tritt an die Stelle der sechs Monate des § 8 VwGVG), Untersagung: ohne Befund. Die Liste der § 95-Ziffern stimmt mit dem RIS überein. Sofortbeginn: Befund 2. Bei freien Gewerben und fehlenden Unterlagen stimmt die Antwort (VwGH Ra 2024/04/0305 L05, Ra 2023/04/0003 L01). `Voraussetzungen8` und `Befaehigung17` rechnen den Beginn nicht; `Gewerbe.ausuebung` weicht ab (Befund 12). Die Fassungsanfänge 23.07.2024 (§ 339) und 01.11.2025 (§ 340) passen zu den Fassungslisten im RIS; die BGBl. 56/2024, 130/2024 und 66/2025 selbst wurden nicht verglichen.

**4. §§ 342 bis 349.** Ein einheitlicher Ansprechpartner kommt im gelesenen Text des Pakets nicht vor. § 345: Die Änderung nach § 81 Abs 3 darf erst nach dem Bescheid betrieben werden (Abs 6 Satz 5), Frist zwei Monate; für die übrigen Anzeigen regelt § 345 Abs 4 die Eintragung, die Wirkung ergibt sich aus der jeweiligen Stelle. §§ 348, 349: Antragsrecht, sechs Wochen, Parteistellung ohne Befund bis auf Befunde 6 und 10. Fassungsanfang 01.01.2026 ist in den Modulen geführt.

**5. §§ 350 bis 352b.** Sechs Wochen rückwärts, am freien Ende offen: ohne Befund. Wiederholung (Abs 9), Zusammensetzung, Einsicht binnen eines Jahres, Gebühren: ohne Befund. ‚Einmal im Jahr‘ ist als zweideutig ausgewiesen und mit `.offen` richtig behandelt. `Meisterpruefung20` hat keine Funktionen zu Gebühren, Wiederholung oder Einsicht; keine Überschneidung gesehen. Rechtsprechung zu Prüfungen: Trefferzahl § 350: 4, § 352: 0; die vier Treffer wurden nicht gelesen, eine Einordnung von BVwG-Funden enthält das Modul nicht.

**6. §§ 353 bis 355.** Unterlagen je litera und IPPC-Angaben: ohne Befund. § 354: Bedingungen richtig; der Text nennt keine Dauer des Versuchsbetriebs; kein abgesondertes Rechtsmittel (vgl. VwGH 2001/04/0107, Rechtssatz 1). § 355: Anhörung, keine Parteistellung behauptet.

**7. §§ 356, 356c, 357, 358.** Kundmachung in allen Formen, persönliche Verständigung statt Anschlag, Präklusion nach § 42 AVG mit Amtsstunden und Quasi-Wiedereinsetzung: ohne Befund. ‚Schriftliche‘ Einwendungen ist richtig (§ 13 Abs 1 Satz 2 AVG: fristgebundene Anbringen). Die Nachbarfrage trägt ‚nicht erscheinen nötig‘ (Einwendung am Vortag) und die Kundmachung. § 356b Abs 7: Fassung ab 24.12.2025, davor keine Antwort. § 358 gegen `Genehmigungspflicht74`: keine Überschneidung gefunden (dort nur § 358a).

**8. §§ 356a, 356b, 356d bis 356f.** VwGH Ra 2022/04/0117 im Volltext gelesen (27.02.2025): Rz 10 sagt, die Aufzählung in § 356b Abs 1 sei ‚taxativ‘, zur Fassung des § 356b nach BGBl. I Nr. 65/2020 (mit Z 1 bis 7); Rz 13 bestätigt die Genehmigungsfiktion. Beide Zitate im Modul passen.
Abs 3 ‚Z 1 bis 6‘: BGBl. I Nr. 96/2017 fasst nur § 356b Abs 1 neu (mit der neuen Z 7); § 382 Abs 89 nennt Abs 1, nicht Abs 3. Die Zahl in Abs 3 wurde also nicht nachgezogen; ob absichtlich, sagt der Text nicht. Vorschlag für eine Fehlerseite (Muster `gewo-376-z-73-verweis-382-abs-122.md`):

> titel: GewO § 356b Abs 3 nennt beim Wasserrecht nur die Z 1 bis 6, Abs 1 hat seit 2017 sieben Ziffern
> art: nicht nachgezogener Verweis (möglich auch bewusste Ausnahme)
> Was ungereimt ist: BGBl. I Nr. 96/2017 fügt in Abs 1 die Z 7 (Brücken und Stege im Hochwasserabflussbereich) an und lässt Abs 3 unverändert. Die Kontrollbefugnisse zur Z 7 gehen nach dem Wortlaut nicht auf die Gewerbebehörde über, obwohl sie mitgenehmigt.
> Was das Modell tut: Für Z 7 weist es die Kontrolle nicht der Gewerbebehörde zu.

**9. Die fünf Fragen.** Höchstens fünf Sätze, ‚Sie‘, klare Antwort zuerst, kein Satz über das Modell. Anmeldung: Befund 2. Kontrolle: Befund 4. Nachbar: ohne Befund bis auf die Wortwahl (15). Einsicht: Befund 8. Anmeldefrist: ohne Befund. Zwei Fragen zur Meisterprüfung sind für die Breite der Leser wenig; an die Stelle der Einsichtsfrage passt ‚Dürfen Sie Ihre geänderte Betriebsanlage gleich nach der Anzeige betreiben? Nein, erst mit dem Bescheid.‘ (§ 345 Abs 6 Satz 5, schon gerechnet).
‚Vor der gelesenen Fassung‘ (`none`) und ‚nicht geregelt‘ werden in den gelesenen Funktionen nicht vermischt. Schnittstellen: Befund 12; Paket 9 nur bei GISA und der Parteistellung im vereinfachten Verfahren angesehen (nur Kopfzeilen und Treffer), kein Widerspruch gesehen. Paket 10 nicht gelesen. Doppelte Namen: Befund 11.

**10. Rechenprobe (von Hand).**
* Kontrolle338: Betriebsraum, erforderlich, ausserhalb der Betriebszeiten → Modell ‚nein‘.
* Anmeldung339: Anmeldung vollständig am 15.01.2027, drei Monate → 15.04.2027 (Donnerstag).
* Gisa342: elektronisch im Weg des GISA, E-ID, Rechtsinhaber, voll prüfbar → unmittelbare Eintragung.
* Anzeigen345: Anzeige am 15.01.2027, zwei Monate → 15.03.2027 (Montag).
* Feststellung346: Antrag am 15.01.2027, vier Monate → 15.05.2027 (Samstag) → nach der ausgewiesenen Annahme offen.
* Pruefung350: Termin 15.06.2027 minus 42 Tage → 04.05.2027; 30.04. rechtzeitig, 08.06. nicht.
* Anlagenantrag353: langes Verfahren ‚ja‘, Zulässigkeit ‚nein‘, Vorarbeiten ‚ja‘, verhandelt → ‚ja‘; ohne Verhandlung ‚nein‘.
* Nachbarn356: Verhandlung 11.02.2027, Einwendung 10.02. in den Amtsstunden → Partei bleibt; keine → verloren.
* Mitanwendung356a: 01.03. bis 12.04.2027 = 42 Tage → ‚ja‘; bis 11.04. = 41 → ‚offen‘.

**11. Nicht modellierte Stellen aller Module.** Siehe Frage 1. `Gisa342`, `Feststellung346` (ausser Abs 2 Satz 3), `Anlagenantrag353`, `Nachbarn356` führen keine oder nur den genannten Eintrag. Ohne Trägerschaft sind nur § 339 Abs 1 und § 338 Abs 9 Satz 2 und 7.

**12. Ergebnistypen.** Befunde 3, 4, 7, 10. Keine weiteren Bool-Stellen gefunden, an denen eine Wertung nötig wäre.

**13. `@key`.** Ohne echte Rechnung: Befund 10. Falsche Rechnung: `p356a/abs6` (Befund 1).

**14. Schnittstellen und Rechtsprechung.** Siehe 9 und Tabelle. Trefferzahlen VwGH, Rechtssätze: §§ 338: 8, 339: 83, 340: 101, 345: 45, 348: 33, 353: 88, 354: 11, 356: 201, 356b: 56, 357: 2, 358: 35. Gesehen wurden die Listen und einzelne Sätze, nicht alle Treffer; unter den gelesenen ändert nur Ra 2026/04/0045 ein Ergebnis (Befund 2).

**15. Zeiten davor.** Vor dem Fassungsanfang antworten die Module nicht. Übergang: § 382 Abs 89 lässt die neue Fassung des § 356b Abs 1 auf beim Inkrafttreten nicht abgeschlossene Verfahren nicht anwenden; für solche Altverfahren wäre die heutige Antwort falsch (selten geworden, als Annahme nennen). §§ 376 ff. nicht systematisch geprüft.

**16. Werkzeuge, Tests, Befund-Abschnitte.** Siehe oben. Jedes der neun Module hat einen verständlichen Abschnitt Befunde. Grenztests fehlen vor allem zu den Fehlern: AWG/UVP bei den Funktionen nach § 356b Abs 1 bis 3, `.offen` bei den Konsultationen, ein Eintragungsgewerbe bei `darfBeginnen`, ein anderes Verfahren bei § 344a.

RIS-Schreibweisen (nur genannt): § 353 Z 1 führt die litera ‚c‘ in Klammern; § 356b Abs 3 ‚Z 1 bis 6‘ (siehe 8); § 349 wechselt die Ressortbezeichnung.

## Rechtsprechung

Höchstens 15 Abrufe; was nicht abgerufen wurde, ist nicht geprüft.

| Modul | Zitat | Ergebnis |
|---|---|---|
| Kontrolle338 | VwGH Ra 2019/04/0124 L04 | passt |
| | VwGH Ra 2024/04/0330 L03 | passt |
| | VwGH Ro 2017/04/0019 J01; 98/04/0101 X02; 2008/04/0216 X03 | nicht geprüft |
| Anmeldung339 | VwGH Ra 2024/04/0305 L05 | passt |
| | VwGH Ra 2023/04/0003 L01 | passt |
| | VwGH Ra 2026/04/0045 L05 | passt |
| | VwGH Ra 2024/04/0305 L01, L02; Ra 2026/04/0064 L03 | nicht geprüft |
| Anzeigen345 | VwGH Ra 2021/04/0225 L02 | passt |
| | VwGH Ra 2023/04/0277 L01 | passt |
| | VwGH Ra 2025/04/0183 L04; Ra 2017/04/0082 L03 | nicht geprüft |
| Feststellung346 | VwGH Ra 2018/04/0162 L01 | passt |
| | VwGH 2013/04/0118 X02; Ro 2016/04/0002 J04; Ra 2019/04/0051 L01; Ra 2024/04/0418 L03 | nicht geprüft |
| Anlagenantrag353 | VwGH Ra 2021/04/0132 L03, L04; Ra 2016/04/0126 L01 | nicht geprüft |
| Nachbarn356 | VwGH Ra 2024/04/0389 L01 | passt |
| | VwGH Ra 2024/04/0389 L03 | passt |
| | VwGH Ro 2019/04/0015 J01; Ra 2018/04/0198 L01; Ra 2024/04/0389 L02; Ra 2025/04/0236 L02; Ro 2014/04/0044 J04; 2010/04/0108 X04; Ra 2015/04/0100 L01, L02 | nicht geprüft |
| Mitanwendung356a | VwGH Ra 2022/04/0117 L06, L07 (am Volltext, Rz 10 und 13) | passt |
| | VwGH Ra 2024/04/0426 L01 | passt; der Satz spricht von Abs 7 Z 1, das Modul allgemein von Abs 7 |
| | VwGH Ra 2024/04/0426 L06 | nicht geprüft |

## Satz für Satz

Verglichen mit dem Gesetzestext des Pakets (§ 339 aus dem RIS): §§ 337 ohne Befund; 338: Befunde 4, 14; 339: 9; 340: 2; 341: ohne; 342: ohne; 343: 10; 344: ohne; 344a: 5; 345: ohne; 346, 347, 348: ohne (10); 349: 6; 350, 351: ohne; 352: 8, 10; 352a, 352b: ohne; 353, 353a: ohne; 353b: 13; 354, 355: ohne (10); 356, 356c, 357, 358: ohne (kleine Randfälle in der Tabelle); 356a: 1, 7; 356b: 3; 356d, 356e, 356f: ohne.

## Eigene Mutanten

Keine (laut Auftrag).

## Gegenprobe Offenes Recht

Nicht gemacht.

## Nicht geprüft

* Kein Build: Die Beweise selbst wurden nicht nachvollzogen.
* Rechtsprechung: die in der Tabelle als nicht geprüft geführten Sätze, alle übrigen Treffer, VfGH und BVwG, keine Volltexte ausser Ra 2022/04/0117.
* BGBl. zu §§ 339, 340; §§ 376 ff.; Unionsrecht und Judikatur des EuGH.
* Die Zahl ‚32 Bestimmungen‘ des Paketberichts.

## Erledigung

Alle 15 Befunde am Normtext geprüft; alle tragen.

| Nr | Erledigung |
|---|---|
| 1 | `beiAuslaendischemVerfahren` liefert Bekanntgabe nach Abs 1 und Übermittlung der Stellungnahmen. Beim Satz-für-Satz-Vergleich fehlten aus Abs 3 die Verfahrensinformationen und die Frist für den Teilnahmewunsch: neu `mitBenachrichtigungZuErbringen`. |
| 2 | `darfBeginnen` hat den Parameter `Beginnfall` und rechnet die Eintragung oder den Bescheid über die Module der §§ 125, 127, 136a, 136b, 136e und 137c; die Antwort ist neu gefasst. |
| 3 | Alle Funktionen zu § 356b Abs 1 bis 3 liefern für AWG- und UVP-Anlagen ‚nicht geregelt‘; die Übergangsregel des § 382 Abs 94 (im BGBl. Abs 89) steht als Annahme im Kopf. |
| 4 | Außerhalb der Betriebszeiten ist das Betreten und das Ermöglichen des Betretens nicht geregelt; Annahme und Antwort angepasst. |
| 5 | `verfahrenNachEndigung` hat den Parameter `Verfahren`; andere Verfahren sind nicht geregelt. |
| 6 | `ministerZustaendig` verlangt für die Einordnung, dass die Tätigkeit Gegenstand einer Gewerbeanmeldung ist. |
| 7 | `leistungenAnTeilnehmendenStaat` gibt die Erforderlichkeit der Konsultationen als Wertung weiter. |
| 8 | Die Einsichtsfrage ist ersetzt durch `frage_betriebsanlage_nach_anzeige_betreiben`. |
| 9 | `anmeldestelle` rechnet die Stelle der Anmeldung. |
| 10 | `originalVerlangbar` ist in `belegEingelangtAm` aufgegangen; `weisungsgebunden` in `uebertragenerWirkungsbereich`; `stellenwahlFrei`, `abgesondertesRechtsmittel` und `praejudiziertSpaetereFeststellungen` sind als nicht modelliert geführt; `ergebnisBekanntgabeOrdnungsgemaess` prüft die Form; `zuHoeren348` und `feststellungAufAntrag` hängen an ihrer Bedingung; `mitteilung` nennt die Behörde. |
| 11 | Die zehn Namen sind sprechend und projektweit eindeutig. Die Randfälle: `parteiImFolgeverfahren` unterscheidet ‚insoweit‘, `feststellung358` bleibt bei offener Offenkundigkeit offen. |
| 12 | `Ausuebung.darfAusueben` heißt `anmeldungBefaehigungUndKeinAusschluss` und verweist auf `darfBeginnen`; Eintrag in `CORRECTIONS.md`. |
| 13 | Der Doc-Text nennt die Anfechtung erst mit dem Bescheid (§ 63 Abs 2 AVG). |
| 14 | §§ 7, 10 und 13a MING gelesen; gerechnet sind § 7 Abs 4 und 8, der Rest ist als nicht gerechnet genannt. |
| 15 | Die Antworten erklären oder ersetzen ‚rechtskräftig‘ und ‚Parteistellung‘. |

Fehlerseite zu § 356b Abs 3 angelegt. Rechtssätze: siehe die Tabelle im Paketbericht; kein Abruf nötig, alle lagen im Zwischenspeicher.

Offen: die Anpassung der Verfahrenskosten nach § 7 Abs 8 MING an den Verbraucherpreisindex; die übrigen verwiesenen Regeln des MING; die Zwei-Wochen-Frist des § 7 Abs 4 MING an einem arbeitsfreien Endtag bleibt nach `Grundlagen.Fristende` offen.

Mutation der geänderten und neuen Definitionen (`tools/mutiere.py`, `-j 1`), gültige Mutanten / Überlebende: `Mitanwendung356a` 77/10, `Anmeldung339` 16/2, `Kontrolle338` 26/0, `Gisa342` 11/0, `Feststellung346` 14/0, `Pruefung350` 4/0, `Nachbarn356` 17/0, `Gewerbe` 11/0. Überlebende: drei Tausche von Fassungskonstanten mit gleichem Datum und sieben Tausche von AWG und UVP (beide wirken gleich); in `darfBeginnen` ein unerreichbarer Zweig. Der Grenzfall der Rechtskraft am selben Tag beim Rauchfangkehrer hat jetzt einen Test (`zusatzErfuellt` im Nachlauf 5/0).

Kein Gate und kein Vollbau; gebaut wurden mit `--wfail` die geänderten Module und ihre Aufrufer.
