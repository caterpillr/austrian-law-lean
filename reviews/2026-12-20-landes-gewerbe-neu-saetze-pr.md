# Review der Satzaussagen: Landes-Prostitution, Tanzschulgesetze, Wiener Veranstaltungsgesetz

Branch `pr/landes-gewerbe-neu`, Stand 20. 12. 2026. Geprüft nur die Aussagen der Sätze und Beispiele gegen Docstring, Name, Befund und AGENTS.md 3.2
("Namen, Überschriften und Befunde halten, was bewiesen ist", Kernlogik-Regeln). Dateien: `WrVG/{Anmeldung,Betrieb,Spielapparate,Verfahren,Zuverlaessigkeit}`,
`WrProstG`, `StmkProstG`, `KtnProstG`, `NOeProstG` (je `Querschnitt`), `LandesProstitution`, `WrTanzG`, `StmkTanzG`, `OoeTanzG` (je `Bewilligung`),
`Faelle/Veranstaltung`, `Fragen/{Veranstaltungen,LandesProstitution,Tanzschulen}`. Nichts gebaut, kein RIS-Zugriff; Wochentage der Beispiele nachgerechnet
(alle Angaben stimmen: 28. 2. 2027 Sonntag, 15. 3. 2027 Montag, 4. 7. 2027 Sonntag, 24. 12. 2027 Freitag usw.).

Klassen: 1 falsche Aussage, 2 irreführend (Name, Befund oder Antwort sagt mehr als der Satz), 3 Verbesserung, 4 Prosa.

Allgemein sauber: keine `Bool := true/false`-Voreinstellungen und keine `Option := none`-Felder in den neuen Strukturen, `Wertung`-Voreinstellungen nur `.offen`,
keine stille Projektion `Wertung` nach `Bool` (alle `…W`-Sichten bleiben dreiwertig), Hypothesen der Allsätze erfüllbar (Beispiele zeigen jeweils einen Fall),
kein `sorry`/`axiom`/`native_decide`.

## Klasse 1 (falsche Aussage)

**1.1 `WrVG/Anmeldung.lean:78-80` (Befund) gegen `:278-287` (`anmeldepflicht_feststehend_schlaegt_offen`).** Der Befund sagt, bei festem Fall des § 4 sei die
Anmeldepflicht `ja`, "auch wenn die Wertungen (Lärm, Gefahrenpotenzial, Einordnung als einfacher Bau, Ausnahme nach § 2 Abs 1 und 2) offen sind". Der Satz hat
aber `hn : v.ausnahmeAbs1Abs2 = .nein`; bei offener Ausnahme gilt `ausnahme_offen_laesst_anmeldung_offen` (`offen`), und der nächste Satz des Befunds sagt
das Gegenteil. Der Docstring des Satzes ("die drei übrigen Wertungen") ist richtig, nur der Befund falsch.
Vorschlag: "Wertungen (Lärm, Gefahrenpotenzial, einfacher Bau) offen; bei offener Ausnahme bleibt die Pflicht offen".

## Klasse 2 (irreführend)

**2.1 `WrVG/Spielapparate.lean:184-189` (`ticket_gewinn_unzulaessig`) und `Fragen/Veranstaltungen.lean` (`frage_spielautomat_tickets`).** Als Praxisfall und
als Anwendung des Rechtssatzes Ra 2021/02/0172 verkauft; `einsatzZulaessig 100 (.ware 2400) = false` folgt aber allein aus `w ≤ 500` und hängt nicht am Rechtssatz,
`.geldOderWertgutschein = false` ist die Definition. Das Ticket-Merkmal ist nicht Eingabe, der Rechtssatz also nicht getestet. Auch die Frage "Ist das ein
zulässiger Unterhaltungsspielapparat?" wird nur auf Einsatz und Gewinn geprüft. Vorschlag: Eingabe "Tickets gegen Ware tauschbar" mit Wertung "Umgehung" einführen
oder den Satz als Beispiel zu Abs 2 (nicht als Praxisfall, nicht als Anwendung des Rechtssatzes) bezeichnen; Frage: "im Modell: Einsatz und Gewinn unzulässig".

**2.2 `WrVG/Spielapparate.lean` Befund "mehr nur bei allen fünf Voraussetzungen (`drei_immer_zulaessig`)".** `drei_immer_zulaessig` ist der Satz für höchstens drei; das
"nur bei allen" beweist kein Satz (es gibt nur `unter_400_hoechstens_drei` für die Fläche und Beispiele in `grenze_anzahl_voraussetzungen`). Vorschlag: Satz
`anzahlZulaessig s n = true → 3 < n → (alle Voraussetzungen)` ergänzen oder die Verweisklammer ändern. Dazu: "Bei höchstens 1 000 m² sind es höchstens 200" im Befund
liest sich als Regel für diese Flächen, der Satz gilt für jede Fläche (darüber nur drei).

**2.3 `WrVG/Verfahren.lean:116-123` (`entscheidungsEnde`), `Spielapparate.lean:124` (`untersagungsEnde`), Beispiele `beispiel_entscheidungsfristen`, `beispiel_untersagung`,
`Fragen/Veranstaltungen.lean`.** Fristende als `plusMonate`/`plusTage` ohne Kalenderbaustein; AGENTS 3.2 verbietet das ("Fristen nie von Hand rechnen", "Rahmen ist
Parameter", "Grenzfall auf Feiertag gehört zu den Beispielen"). Die Beispiele nennen "bis 28. 2. 2027" und "bis 1. 6.", der 28. 2. 2027 ist ein Sonntag; ob § 33 Abs 2 AVG
verschiebt, bleibt ein offener Rahmen. Der Dateikopf nennt das "nicht modelliert", das ersetzt die Regel nicht. Die Wiener Prostitutionsmodule und `KtnProstG`
machen es mit `Fristende.rechtzeitigMitOderOhneVerschiebung` richtig. Vorschlag: ebenso umstellen (Ergebnis `Wertung`/`Ende`, Beispiel mit Fristende am Sonntag), oder die Regel
im PR ausdrücklich Harald vorlegen. `rechtzeitigVorher` (Rückwärtsfrist, Beginn am Samstag/Sonntag möglich) hat denselben Mangel.

**2.4 `StmkTanzG/Bewilligung.lean:176-180` (`zwoelf_monate_ausschluss`) und Befund "fahrlässige Verurteilung zu zwölf Monaten".** Die Struktur `Verurteilung` hat kein Feld für
Vorsatz oder Rechtskraft; der Satz kann über Fahrlässigkeit nichts aussagen ("ohne dass nach dem Vorsatz gefragt wird" im Docstring, "auch eine fahrlässige Verurteilung"
im Befund). Die Lesartenzeile unten räumt das selbst ein ("sagt über Fahrlässigkeit nichts"). Vorschlag: Befund und Docstring auf "das Modell fragt nicht nach Vorsatz;
der Wortlaut nennt keinen" kürzen, den Satz nicht als Beleg führen. Entsprechend `Fragen/Tanzschulen.lean` `frage_stmk_vier_monate`: gefragt wird "Darf ich eine Tanzschule
anzeigen?", Antwort "nein", beantwortet wird (laut eigener Erklärung im Text) die Frage nach dem Unterricht; Frage umformulieren ("Darf ich Tanzunterricht erteilen?").

**2.5 `KtnProstG/Querschnitt.lean` Befund "die höchsten des Gesetzes … alle anderen Verstöße nach lit b sind nur nach oben begrenzt" (`mindeststrafe_nur_ohne_bewilligung`).**
`Tat` hat nur den Platzhalter `sonstigerVerstoss` ("Auswahl"), 1 800/3 600 Euro; weder "höchste" noch "alle anderen Verstöße" sind bewiesen oder belegt. `…_nur_…` beweist nur die
zweite Hälfte. Vorschlag: Befund auf "für die modellierten Tatbestände" beschränken, Satz um `bordellOhneBewilligung.mindeststrafe false ≠ none` und den Vergleich der Höchstbeträge ergänzen.

**2.6 `NOeProstG/Querschnitt.lean` Befund "die Verbote der Z 1, 2, 3, 5 und 6 bleiben (`ausnahme_nur_z4`)" und `Fragen/LandesProstitution.lean` `frage_noe_hausbesuch`.**
`ausnahme_nur_z4` ist ein Einzelfall (Z 2, 100 m) und beweist keinen Allsatz. Vorschlag: Satz `∀ o, o.hausbesuch ↔-frei`: `{ o with hausbesuch := true }.keinVerbotModelliert` hängt nur von Z 4 ab, oder im Befund
"zum Beispiel Z 2".

**2.7 `OoeTanzG/Bewilligung.lean:117-118` (`untersagung_wirkt_spaet`).** Der Name sagt "wirkt spät", der Satz ist `berechtigtNachAbs1 true true = .nein` ohne Zeit; der Docstring und der Befund
räumen es ein. Vorschlag: Name `untersagt_nicht_berechtigt_beispiel`. Entsprechend `Fragen/Tanzschulen.lean` `frage_ooe_untersagung_spaet`: gefragt wird, ob die späte Untersagung "zulässig" ist; die
Antwort "Im Modell ja" stützt sich auf keinen Satz (das Ergebnis betrifft die Berechtigung, nicht die Zulässigkeit der Untersagung, und die Voraussetzung "Überprüfung ergab
Nichterfüllung" ist keine Eingabe). Vorschlag: Antwort "Nach dem gelesenen Text nennt § 7 Abs 2 keine Frist; im Modell endet die Berechtigung mit dem Bescheid".

**2.8 `WrVG/Zuverlaessigkeit.lean:183-184` (`nachsichtZuErteilen`) und Beispiel `…:281`.** § 9 Abs 1 lautet "zu erteilen, wenn …"; das Modell macht aus `keineBefuerchtung = .nein` ein `.nein`
("Nachsicht nicht zu erteilen"). Der Text sagt zum Fall, dass die Bedingung fehlt, nichts (Umkehrschluss, AGENTS: Schweigen ist nicht "nein"). Satz 2 und Abs 3 sagen ausdrücklich "ausgeschlossen" bzw.
"nicht zu erteilen" (diese Zweige sind in Ordnung). Vorschlag: für fehlende Bedingung `.offen` ("Pflicht besteht nicht", Ermessen nicht geregelt) oder Ergebnistyp mit eigenem Ausgang "keine Pflicht".

## Klasse 3 (Verbesserung)

**3.1 `WrVG/Anmeldung.lean:319-330` (`anmeldepflicht_und_anzeigepflicht_nie_beide`).** Folgt aus der Definition von `anzeigepflichtW` (`nicht anmeldeGrundW`), Docstring nennt "§ 3 Abs 1" als Quelle, der
Befund "Anmelden oder anzeigen, nie beides" liest sich wie ein Gesetzesbefund. § 3 Abs 1 sagt das für Z 2 bis 4 des § 5 nicht (Lesart, im Befund genannt). Als Eigenschaft der Lesart kennzeichnen, nicht als Schlüsselsatz.

**3.2 `WrVG/Anmeldung.lean:343-350` (`schwelle_mono_besucher`).** Docstring "Wer bei `n` Personen anmelden muss, muss es bei `m ≥ n` auch" meint nur `schwelleAbs1`, nicht die Anmeldepflicht (Befund sagt das). Docstring auf "die Schwelle des Abs 1 bleibt erreicht" ändern.

**3.3 `WrVG/Betrieb.lean:268-271` (`mindeststrafe_unter_hoechststrafe`).** Name und Docstring "unter", der Satz beweist `m ≤` (nicht `<`); die zweite Hälfte (`v = .verboteneVeranstaltung`) entfaltet die Definition.
Vorschlag: `<` beweisen (1 200 < 12 000) oder "höchstens". Ebenso `StmkProstG` `mindest_unter_hoechst` (Name "unter", Aussage vier Zahlen, nur Ziffer 4).

**3.4 `WrVG/Betrieb.lean:249-266, 256-260` (`ohne_anmeldung_17_milder_als_16`, `ersatzfreiheitsstrafe_proportional`, `rauchen_gast_und_veranstalter`, `beispiel_strafrahmen`).** Reine Datenvergleiche
(`decide` auf Konstanten); der Befund "Die Strafdrohung folgt der Schwere" ist keine Aussage der Sätze. Die Proportionalität ist rechnerisch richtig (je 168 h/Woche), aber eine Eigenschaft der Zahlenreihe, kein Gesetzesinhalt.
Im Docstring als Datenvergleich kennzeichnen, nicht als Schlüsselsatz in die Modultabelle (dort steht `ersatzfreiheitsstrafe_proportional`).

**3.5 `WrVG/Betrieb.lean` Befund "Sperrzeit: Im Freien 22 Uhr, in Räumen 2 Uhr".** Gilt nur ohne Sonderfall (`sperrzeit_ohne_sonderfall`, `grenze_sperrzeit`); die Annahme im Befund nennen.

**3.6 `WrVG/Verfahren.lean:185-191` (`vier_wochen_wahren_eine_woche`, Befund "Vorlaufzeiten sind Rückwärtsfristen").** Arithmetik zwischen zwei verschiedenen Pflichten (§ 14 Abs 3, § 15 Abs 3); rechtlich ohne Aussage.
Nicht als Befund führen. `grossveranstaltung_nie_frueher` ist eine Kalendereigenschaft (58 Tage), Name "nie früher" nennt weniger als bewiesen, ist aber korrekt; als Hilfssatz bezeichnen.

**3.7 `WrVG/Spielapparate.lean:152-153` (`geld_nie`).** `rfl`, im Docstring nicht als Entfaltung gekennzeichnet (AGENTS: Sätze, die nur eine Definition entfalten, kennzeichnen).
Gleiches: `WrVG/Zuverlaessigkeit.lean:190-193` (`geschaeftsfuehrer_noetig_gdw`, steht in der Modultabelle und im Befund; `_gdw` korrekt, aber nur Neuformulierung der Definition),
`strafenGrund_nein_und_offen`, `WrTanzG` `unter_grenze_nie_ausschluss` (Modultabelle), `nicht_rechtskraeftig_nie_ausschluss`, `StmkTanzG` `getilgt_nie_ausschluss`, `OoeTanzG` `untersagt_nie_berechtigt`,
`NOeProstG` `strafe_verdoppelt`, `KtnProstG` `abstand_unbekannt` (`rfl`, als Befund zitiert). Kennzeichnen und nicht als Schlüsselsatz führen.

**3.8 `WrVG/Spielapparate.lean:114-120` (`anzahlZulaessig`).** `hoechstens_zweihundert` ist nur eine obere Schranke (200 erreicht nur bei genau 1 000 m²); der Name suggeriert eine Höchstzahl des Gesetzes. Docstring: "Schranke des Modells".

**3.9 `WrVG/Zuverlaessigkeit.lean` (`verurteilungSchliesstAus`).** Bool für feststehende Tatsachen in Ordnung; `persoenlichGeeignet` und `unzuverlaessigW` sind getrennt, `p.eigenberechtigt` geht in `unzuverlaessigW` nicht ein
(Absicht laut Docstring, aber `Person` trägt das Feld ohne Wirkung in dieser Funktion: Scheinparameter-Regel). In `Faelle/Veranstaltung.lean` `faell_geschaeftsfuehrer` heißt "Person B ist geeignet", bewiesen ist nur "nicht unzuverlässig".

**3.10 `WrTanzG/Bewilligung.lean:128-138` (`befugnisNachAbs1`).** `voraussetzungen : Bool` fasst §§ 3 und 14 (Eignung der Stätte, unbestimmt) zusammen: Sammelwertung als Bool (AGENTS: "Wertung je Merkmal").
`binnenMonatUntersagt : Wertung` modelliert eine Tatfrage (ist untersagt worden) als Wertung; `StmkTanzG.Untersagung` (Induktiv) und `OoeTanzG` (Bool) machen es anders, einheitlich halten. `voraussetzungen_entscheiden` wiederholt `ohne_untersagung_befugt` und `ohne_voraussetzungen_offen`.

**3.11 `WrTanzG` `strafeMax (abs1 : Bool)`, `abs1_hoeher_als_abs2`, `strafe_betraege`.** `true`/`false` als "Absatz 1/Absatz 2" ist kein Fachtyp; die "Befunde" sind Konstantenvergleiche.

**3.12 `StmkTanzG.berechtigtNachAbs1` (`Untersagung.keine`).** Ohne Zeitachse bleibt offen, ob "keine" "noch keine (Frist läuft)" oder "nie" heißt; das Ergebnis `.ja` gilt auch innerhalb der vier Monate.
Eingabe `binnenFrist`/`nachFrist` ist eine aus Daten berechenbare Tatfrage (AGENTS: Tatsachen berechnen, nicht eingeben), das Modell nennt es nur als Nicht-Modelliert.

**3.13 `OoeTanzG` `dreiJahreVerwendung (jahre : Nat)` und die Alterseingaben `kindFortfuehrungAlter`, `fortbetriebAlterErfuellt`.** AGENTS: Dauer in der kleinsten Einheit (Monate/Tage). Bei Dauern in vollendeten Jahren
ist die Grenze hier zufällig richtig; für `jahre` Monate verwenden. Namen `kindFortfuehrungAlter` (Bool) in `…Erfuellt` umbenennen wie in `StmkTanzG`.

**3.14 Bool-Funktionen mit "false heißt nicht nein":** `KtnProstG.verlaesslichkeitAusgeschlossen`, `WrTanzG/StmkTanzG.ausschlussNachZ1` (Docstring nennt das richtig; Namenskonvention `…Feststehend`/`…Festgestellt` verlangt für solche Bool).
Keine Projektion einer `Wertung`, daher nur Warnstufe.

**3.15 `StmkProstG` `standort_blickkontakt_nein`.** Der Docstring behauptet zwei Dinge ("nie frei, wenn Nähe und Blickkontakt feststehen"; "frei bei fehlendem Blickkontakt"), der Satz beweist nur das zweite; das erste steht in `standort_frei` (Einzelfall). Aufteilen.

**3.16 `StmkProstG` `wiederholung_nie_niedriger`, `KtnProstG` `fiktion_kdlg_offen`.** "für alle Ziffern 0 bis 12 (außerhalb: nicht geregelt)" beweist nur `List.range 13`; die Hälfte "außerhalb" fehlt. `fiktion_kdlg_offen` sagt "höchstens `offen`", beweist zwei Einzelfälle (Allsatz: `fiktionErteilt … .offen ≠ .ja`).

**3.17 `WrProstG` `anzeige_zwei_tatbestaende`, `ausuebungVerboten_grenze`.** Der Satz nennt zwei Zahlen, der Befund "kann unter zwei Tatbestände fallen" ist die Lesart (Docstring räumt es ein). Der Befund "drei Verbotsgründe, jeder für sich ausreichend (`ausuebungVerboten_grenze`)": der Satz zeigt nur die Altersgrenze;
"jeder für sich ausreichend" braucht je ein Beispiel/Satz (gibt es nur für Pflegschaftsbedenken, nicht für lit c).
`aenderungDarfBegonnen`: `untersagtAm` vor dem Einlangen wird als "binnen" gewertet (keine Hypothese `einlangen ≤ u`); Satz oder Eingabeprüfung ergänzen.

**3.18 `LandesProstitution.lean`.** `stmk_hoeher_als_ktn` (Name "höher", Aussage zwei Zahlen und `≠`; `<` ergänzen, dritter Konjunkt ist redundant) und `Fragen/LandesProstitution.lean` `frage_stmk_hoeher_ktn` ("Ja, höher": Vergleich fehlt im Satz).
`altersgrenze_gleich`: Kärnten `eigenberechtigt 17 = false` ist nicht dasselbe wie "Ausübung verboten"; der Docstring "Grenze 18 in allen vier Ländern" und `frage_vier_laender_alter` ("darf nicht ausüben" in allen vier) setzen die Brücke voraus (Lesart nur im Docstring).
Der Docstring "Kärnten kennt diesen Grund nicht" (Pflegschaftsbedenken) ist durch kein Beispiel gedeckt. `kaernten_abstand_genuegt_auch_noe`: Implikation korrekt, Docstring "Kärnten ist strenger" bezieht sich nur auf die Zahl (Listen verschieden, im Text gesagt).
`Fragen/Tanzschulen.lean` `frage_stmk_kind_23`: Antwort "Offen, nach dem Alter ja", bewiesen ist nur der Alterskonjunkt.

## Klasse 4 (Prosa/Form)

* Sätze ohne Docstring: `KtnProstG` `abstand_grenze`, `NOeProstG` `verbot_grenze_18`, `umkreis_grenze`, mehrere Einzelsätze in `WrTanzG`/`StmkTanzG`/`OoeTanzG` (Folgesätze unter einem gemeinsamen "Befund").
* Namen mit führendem Unterstrich: `WrTanzG._180_tagessaetze_kein_ausschluss`, `_181_…`, `StmkTanzG._180_kein_ausschluss`, `_181_ausschluss`.
* `KtnProstG` `meldungRechtzeitig`-Docstring: "beide Lesarten sind dort `offen`", obwohl beim Samstag beide übereinstimmen (siehe `Grundlagen/Fristende.lean`, `samstag_rueckwaerts`); Beispiel selbst konsistent.
* `Fragen/Veranstaltungen.lean` `frage_keller_125`: Annahmenliste nennt "keine unzumutbare Belästigung durch Musik" nicht (`muster` setzt `musikRaumBelaestigung := .nein`).
* `WrTanzG` `voraussetzungen_entscheiden` doppelt zu den Einzelsätzen davor.

## Zählung

Klasse 1: 1. Klasse 2: 8 (2.1 bis 2.8, mehrere Befunde/Fragen je Punkt gebündelt). Klasse 3: 18 Punkte (gebündelt, etwa 40 Einzelstellen). Klasse 4: 5 Punkte.

Keine Mängel gefunden bei: Hypothesen (alle Allsätze erfüllbar), `…_gdw` (nur `geschaeftsfuehrer_noetig_gdw`, echte Äquivalenz), "nie/immer" (alle mit Allquantor, die
Hypothesen stehen im Docstring), `Wertung`-Voreinstellungen, `Wertung` nach `Bool`.

## Erledigung (20. 12. 2026)

Alle Funde zum Wiener Veranstaltungsgesetz (1.1, 2.1 bis 2.3, 2.8 und die WrVG-Punkte der Klasse 3 und 4) sind gegenstandslos, weil das Gesetz aus diesem PR genommen wurde.
Gebaut mit `--wfail` (alle verbliebenen Module und Fragen), `tools/zitate.py` ohne Befund.

* **2.4 (Stmk `zwoelf_monate_ausschluss`, `frage_stmk_vier_monate`):** Befund und Docstring auf „Wortlaut nennt keinen Vorsatz; Zahlenbeispiel; sagt über Fahrlässigkeit nichts“ gekürzt; Frage lautet „Darf ich Tanzunterricht erteilen?“. Zusätzlich `frage_gleiche_180_grenze` nicht mehr „die Steiermark nicht“, sondern „nennt sie im Wortlaut nicht (offen)“.
* **2.5 (Ktn Strafen):** Befund auf die beiden modellierten Tatbestände beschränkt (lit a gegen den Platzhalter `sonstigerVerstoss`), keine Behauptung „höchste des Gesetzes“; neuer Satz `ohne_bewilligung_hoeher_als_sonstige` (alle `w`).
  Dazu `fiktion_kdlg_nie_ja` als Allsatz (offen: nie `ja`, nein: nie Fiktion); `fiktion_kdlg_offen` bleibt als Einzelfall gekennzeichnet.
* **2.6 (NÖ `ausnahme_nur_z4`):** jetzt Allsatz über jeden `Ort` (Ergebnis mit `hausbesuch := true` gleich dem eines Orts ohne fremde Wohnungen; Z 1, 2, 3, 5, 6 unverändert); das 100-m-Beispiel steht als `example`. Befund und `frage_noe_hausbesuch` angepasst.
* **2.7 (Oö):** `untersagung_wirkt_spaet` umbenannt in `untersagt_nicht_berechtigt_beispiel`; `frage_ooe_untersagung_spaet` stützt sich nicht mehr auf „zulässig“ (Antwort: Berechtigung entfällt im Modell mit dem Bescheid, Rechtmäßigkeit nicht beantwortet).
* **3.12 (Stmk `berechtigtNachAbs1` ohne Zeitachse) und 3.14 sowie die Klasse-3-Punkte** zu `…_nie_…`-Sätzen, `stmk_hoeher_als_ktn`, `standort_blickkontakt_nein` u. a. sind nicht geändert (Klasse 3). `berechtigtW` (Stmk, Oö) deckt den Ausschluss, nicht die Zeitachse.
* **Nicht erledigt:** Die Felder Vorsatz und Rechtskraft in `StmkTanzG.Verurteilung` (offen), siehe Review `…-landes-gewerbe-neu-pr.md` 2.5.
