# Review UrhG, Paket 4 (§§ 1 bis 23)

Inoffiziell, keine Rechtsauskunft. Stand `efde719b9`. Nur gelesen.

**Zahl je Klasse:** K1: 2, K2: 8, K3: 5, K4: 5.

**Vor dem PR zu beheben:** K1-1, K1-2, alle K2.

## K1 (falsches Rechtsergebnis)

### K1-1 Lied zu zweit: Anfang und Schluss führen in die Irre
`Fragen/UrheberrechtWerkUndUrheber.lean` (`urhg_lied_zu_zweit`), `UrhG/Urheber.lean:71` (`miturheberBeiWerken`).
§ 11 Abs 3: „Die Verbindung von Werken verschiedener Art - wie die eines Werkes der Tonkunst mit einem Sprachwerk oder einem Filmwerk - begründet an sich keine Miturheberschaft.“
- Text und Musik sind das Beispiel des Gesetzes. Die Antwort geht vom untypischen Fall aus („untrennbare Einheit“) und endet mit „ist das keine Miturheberschaft“. Ein Laie liest: Dann darf ich das Lied allein veröffentlichen. Das stimmt nicht: Der Teil der anderen Person ist deren Werk, für das ganze Lied braucht es deren Erlaubnis. Nach RS0131703 (4 Ob 64/17s) entsteht durch die Werkverbindung außerdem eine Gesellschaft bürgerlichen Rechts.
- `miturheberBeiWerken true ja ja = nein` verneint allein wegen „verschiedener Art“. Das Gesetz sagt „an sich“, und die Rechtsprechung stellt auf die untrennbare Einheit ab (RS0131704).

Vorschlag: Antwort mit dem Regelfall beginnen: „Das ganze Lied nicht. Stammt der Text von Ihnen und die Musik von der anderen Person, brauchen Sie für deren Teil die Erlaubnis; Ihren eigenen Teil dürfen Sie grundsätzlich gesondert verwerten, soweit zwischen Ihnen nichts anderes gilt.“ In der Funktion bei `untrennbareEinheit = ja` nicht aus der Verbindung allein verneinen (oder den Parameter als „nur Verbindung“ fassen).

### K1-2 Folgerecht ohne „Werk der bildenden Künste“
`UrhG/Folgerecht.lean:73, 98` (`Verkauf`, `anspruch`).
§ 16b Abs 1: „für die Weiterveräußerung des Originals eines Werkes der bildenden Künste“. Dieses Merkmal ist weder Eingabe noch Annahme; `original` meint laut Kommentar nur Abs 3. Ein eigenhändiges Noten- oder Romanmanuskript, über ein Auktionshaus um 3.000 € verkauft, ergibt `.besteht` mit Betrag.
Vorschlag: Eingabe `werkDerBildendenKunst` ergänzen, mit Beispiel für das Manuskript (`nichtAusDieser`).

## K2 (unehrlicher Typ, Umkehrschluss, Widerspruch)

### K2-1 Framing und umgangene Sperren sind entschieden
`UrhG/Wiedergabe.lean:171` (`linkGreiftEin`), Kopf, `urhg_verlinken`.
EuGH 9. 3. 2021, C-392/19 (VG Bild-Kunst), Tenor: Das Einbetten mit Framing-Technik ist öffentliche Wiedergabe, „wenn sie unter Umgehung von Schutzmaßnahmen gegen Framing erfolgt, die der Rechtsinhaber getroffen oder veranlasst hat“. `linkGreiftEin ja ja = offen` ist damit unnötig (auch EuGH C-466/12 Svensson zu umgangenen Zugangssperren). Für Links auf rechtswidrig eingestellte Inhalte gibt EuGH C-160/15 (GS Media) Merkmale (Gewinnabsicht: Kenntnis vermutet; sonst Kennen oder Kennenmüssen). Die Antwort „bei … umgangenen Sperren … nicht beantwortet“ kann als „vielleicht erlaubt“ gelesen werden.
Vorschlag: `ja` bei Umgehung; Antwort: „Wer eine Sperre umgeht, braucht die Erlaubnis.“ GS Media als Wertung abbilden oder in der Antwort nennen. „Rechtsprechung des EuGH dazu ist nicht gelesen“ ersetzen.

### K2-2 Computererzeugte Werke: Die Rechtsprechung ist nicht „nicht entschieden“
`UrhG/Werk.lean` (Kopf, `kannOriginaerUrheberSein` Z. 216), `urhg_ki_ist_nicht_urheber`, Bericht des Autors („Zweifel“).
OGH 4 Ob 105/11m, Punkt 1 (vom Autor für die Links gelesen): Werden Werke ohne Eingreifen eines gestaltenden Menschen nur vom Computer geschaffen, „liegt … kein urheberrechtlich schützbares Werk vor“. Ebenso RS0076658, Beisatz T4. Der Kopf sagt „ist nicht entschieden (keine Entscheidung gelesen)“, die Antwort „dazu ist hier nichts entschieden“.
Vorschlag: „Hat die KI das Bild ohne Ihr gestaltendes Eingreifen erzeugt, ist es nach dem OGH gar kein geschütztes Werk. Wie viel eigenes Gestalten genügt, hängt vom Einzelfall ab.“ Satz dazu (etwa Eingabe „ohne gestaltenden Menschen“ führt zu „kein Werk“).

### K2-3 Vermieten: Module widersprechen der Antwort
`UrhG/Verwertungsrechte.lean:149` (`verbreitungVorbehalten … .gebrauchsueberlassung = nein`), `urhg_buch_vermieten`.
Die Antwort sagt „Nein“ (nicht vermieten). Bewiesen ist nur, dass die Erschöpfung nicht hilft; zugleich verneint das Modul bei jeder Gebrauchsüberlassung das Verbreitungsrecht, auch beim gewerblichen Vermieten, auch bei einem nie rechtmäßig in Verkehr gebrachten Stück. Ein anderes Recht, das greifen könnte, rechnet kein Modul.
4 Ob 61/16y: Der Volltext betraf nachgebaute Möbel der angewandten Kunst, zur Benützung aufgestellt; für das Vermieten von Büchern ist die Aussage zu § 16a ein zweiter Grund neben der Ausnahme für das Kunstgewerbe. Dagegen steht 4 Ob 319/99m (23. 11. 1999): „§ 16a UrhG normiert ein Ausschließungsrecht für das Vermieten von Werkstücken“. Diese Entscheidung und Art 3 der RL 2006/115/EG (ausschließliches Vermietrecht) fehlen.
Vorschlag: `verbreitungVorbehalten` für Gebrauchsüberlassung nur bei bloßem Gebrauch (Aufstellen) `nein`, für das Vermieten `offen` oder nach § 16a; Spannung um 4 Ob 319/99m und die Richtlinie ergänzen. Die Antwort „Nein“ halte ich für richtig, sie braucht dann diese Stütze.

### K2-4 `darstellungswerk` gibt „Werk der Literatur“ ohne Eigentümlichkeit
`UrhG/Werk.lean:196`. § 2 Z 3 sagt „Werke wissenschaftlicher oder belehrender Art …“; § 1 Abs 1 verlangt die eigentümliche Schöpfung. `darstellungswerk ja nein = ja` folgt aus zwei nur notwendigen Merkmalen. Die Tabelle im Bericht des Autors nennt „Eigentümlichkeit“ als Merkmal, die Funktion hat sie nicht.
Vorschlag: Parameter ergänzen wie bei `istFilmwerk`.

### K2-5 `leitungssendungGleichgestellt` lässt „ähnlich wie durch Rundfunk“ weg
`UrhG/Sendung.lean:75`. § 17 Abs 2: „… ähnlich wie durch Rundfunk, aber mit Hilfe von Leitungen wahrnehmbar gemacht wird.“ Mit nur „Leitung“ und „Öffentlichkeit im Inland“ ergibt auch der Abruf über das Internet `ja`, der unter § 18a fällt.
Vorschlag: dritte Eingabe `aehnlichWieRundfunk`.

### K2-6 `beruehrtUrheberrecht` steht nicht in § 6
`UrhG/FreieWerke.lean:109`. § 6 sagt nur, die Rechte an den Beiträgen „bleiben unberührt“. Die Funktion verodert zwei Eingaben und trägt den Schlüssel: Wer aus einem geschützten Sammelwerk einen einzelnen gemeinfreien Beitrag übernimmt, erhält `ja`, obwohl Auswahl und Anordnung (RS0076563) nicht übernommen werden.
Vorschlag: streichen; der zweite Halbsatz als Vermerk oder als Funktion „Recht am Beitrag besteht fort“.

### K2-7 `urhg_auskunft_bei_anspruch` beweist keine Verbindung
`UrhG/Folgerecht.lean:184`. Der Satz ist die Konjunktion zweier unabhängiger Rechnungen mit festen Eingaben; `folgerechtAuskunft ja ja ja` hängt nicht vom Anspruch ab. Der Kommentar („Wer den Anspruch hat, ist auch zur Auskunft berechtigt“) ist nicht bewiesen.
Vorschlag: streichen oder `berechtigt` aus `anspruch` ableiten und allgemein beweisen.

### K2-8 „Bild verändern“: „Offen“ ist unnötig
`urhg_bild_veraendern`. § 21 Abs 1 und 2 sind klar: ohne Einwilligung oder gesetzliche Zulassung keine Änderung am Urstück. Wer nur gekauft hat, ist dadurch nicht „zu einer Werknutzung berechtigt“. Vorschlag: „Grundsätzlich nein.“ Danach die Ausnahmen (Einwilligung, Gesetz, für Nutzungsberechtigte die Gebräuche) und die Abwägung mit der Kunst- und Meinungsfreiheit (RS0132625).

## K3 (fehlende Prüfung)

1. **§ 9 Abs 2, genau 30 Tage** (`FreieWerke.lean:170`): `offen` ist vermutlich unnötig. Die Regel folgt Art 3 Abs 4 der Berner Übereinkunft („innerhalb von 30 Tagen seit der ersten Veröffentlichung“); auch nach der üblichen Fristrechnung (der Anfangstag zählt nicht, § 902 ABGB) liegt der Abstand 30 noch im Zeitraum. Unsicher: keine Entscheidung und keine Materialien gelesen.
2. **Folgerecht vor dem 14. 1. 2010:** Das Recht gibt es seit 1. 1. 2006. `NOR40074742` (BGBl I 22/2006) hat dieselbe Staffel und denselben Deckel, aber Mindestpreis **3.000 €**; Art IV Abs 1 erstreckt § 16b auf ältere Werke, eine Sperre für verstorbene Künstler fand ich dort nicht. Kopf („In Kraft seit 14. Jänner 2010“) berichtigen; die Vorfassung lässt sich rechnen.
3. **Ausländische Künstler** (§§ 94 bis 96): Schutz und damit Folgerecht hängen bei nicht im Inland erschienenen Werken an Staatsvertrag oder Gegenseitigkeit. Steht weder in den Annahmen noch in der Gemäldeantwort.
4. **Werkbegriff nach Unionsrecht fehlt:** Die Module zitieren die „Werkhöhe“ (RS0076367) ohne EuGH C-683/17 (Cofemel: kein zusätzliches ästhetisches Erfordernis). Vorschlag: Spannung; RS0115496 als Maßstab voranstellen.
5. **E-Book-Verleih:** EuGH C-174/15 erfasst das Verleihen einer digitalen Kopie (eine Kopie je Nutzer) als Verleihen. Für die Bibliotheksfrage und `erschoepft .eBookDownload` erwähnen; ob § 16a Abs 2 in Österreich dafür hilft, bleibt zu prüfen.

## K4 (Text)

1. **§ 17 Abs 2:** Die Vorfassung `NOR12024418` führt „(2)“ als eigenen Absatz; die geltende Konsolidierung zeigt ihn im Text des Abs 1. Das spricht für einen Eintrag unter `site/ris-abweichungen/` (Bundesgesetzblatt nicht geprüft).
2. **Bericht des Autors:** „25 Dokumente der §§ 2 bis 23“, in `stand/` sind es 26; die Nummern einzeln anführen. Tabelle bei `darstellungswerk` falsch (K2-4).
3. **Antworten:** Radio: „Nein, nicht allein deshalb“ ist schwer verständlich (besser „Nicht ohne Erlaubnis, wenn die Gäste eine Öffentlichkeit sind.“). Übersetzung: Für die Übersetzung ist die Antwort „Nein, nicht ohne Erlaubnis“, offen ist nur die Fan-Fiction. Gemälde: „Verkaufspreis ohne Steuern“ und wer zahlt (Verkäufer, Kunsthandel haftet als Bürge) fehlen. Text/Logo: „automatisch“ beantworten (keine Registrierung nötig).
4. `gerichteInnereStadt ja = nein`: § 11 Abs 2 Satz 4 begründet eine Zuständigkeit und verneint keine; Doc auf „nicht nach dieser Regel“ ändern.
5. `uebertragbar (.todesfall .unterLebenden)` ist eine unmögliche Eingabe; eigener Typ nur für Todesfälle wäre sauberer.

## Wortvergleich (Kurzform)

| Funktion | Stelle | Ergebnis |
| --- | --- | --- |
| `pruefe`, `istLichtbildwerk`, `istFilmwerk`, `vermutung`, `vermutungBeiDarbietung`, `urheberWeiterSinn` | §§ 1, 3, 4, 10, 12 | stimmt |
| `darstellungswerk` | § 2 Z 3 | K2-4 |
| `einordnen`, `sammelwerk`, `freiesWerk`, `veroeffentlicht`, `erschienen` | §§ 5 bis 9 Abs 1 | stimmt |
| `beruehrtUrheberrecht` / `zaehltNachAbs2` | § 6 / § 9 Abs 2 | K2-6 / K3-1 |
| `miturheber`, `darfMiturheber`, `klageAufEinwilligung`, `verwaltungsvollmacht`, `besitzerPflicht`, `uebergang` | §§ 11, 13, 22, 23 | stimmt |
| `miturheberBeiWerken` | § 11 Abs 3 | K1-1 |
| `bearbeiterGesperrt`, `inhaltsmitteilungVorbehalten`, `vervielfaeltigungVorbehalten`, `ausstellenVorbehalten`, `erschoepft`, `zubehoerAusgenommen`, `ueberlassungsart`, `weitergabe`, `anteilAm…` | §§ 14 bis 16a | stimmt |
| `verbreitungVorbehalten` | § 16 Abs 1 | K2-3 |
| `staffel`, `ausnahmeJungerErwerb`, `original`, `haftetAlsBuerge`, `verzichtWirksam`, `uebertragbar` | § 16b | stimmt (Stufen, Deckel bei 2 Mio. €, Grenzen nachgerechnet) |
| `anspruch` | § 16b Abs 1, 2 | K1-2, K3-2 |
| `keineNeueSendung`, `direkteinspeisung`, `sendungAusgeschlossen`, `sendestaat`, `handlungAlsSendung` | §§ 17 bis 17b, § 116 Abs 13, 14 | stimmt, auch Vorfassung mit 500 m und 500 Teilnehmern |
| `leitungssendungGleichgestellt` | § 17 Abs 2 | K2-5 |
| `wiedergabeVorbehalten`, `rechtBeiWiedergabe`, `zurverfuegungstellungVorbehalten`, `nurImSitzstaat`, `grossePlattform`, `plattformNimmtNutzungVor` | §§ 18 bis 18c, § 116 Abs 15 | stimmt |
| `linkGreiftEin` | § 18a | K2-1 |
| `urheberschaftGeltendMachen`, `verzichtWirksam`, `bezeichnungVerlangbar`, `…BezeichnungVerboten`, `aenderungsverbotGilt`, `aenderungZulaessig` | §§ 19 bis 21 | stimmt |

## In Ordnung

- `stellen.py --streng` über die acht Module: 77/77 Absätze, 114/114 Sätze, 0 Fehler, 0 Warnungen. `hinweise.py` und `zitate.py --offline` ohne Befund. `stand/`: 28 neue Dokumentnummern, keine verloren. Neue Sätze in `UrhG/` und `Fragen/` beginnen mit `urhg_`.
- Antworten zu Gesetzen und Urteilen, gebrauchtem Buch, Bibliothek, Verkauf des Urheberrechts, Name beim Foto: gedeckt. Befund zum E-Book und beide Beträge-Zeilen stimmen. `Faelle/Wanderblog` unverändert im Ergebnis.

## Naheliegende fehlende Fragen (höchstens drei)

1. Darf ich ein Bild aus dem Internet auf meiner eigenen Seite neu hochladen? (EuGH C-161/17: nein ohne Erlaubnis.)
2. Wem gehört das Werk, das ich bezahlt oder als Arbeitnehmerin geschaffen habe? (RS0076658.)
3. Muss ich mein Werk anmelden oder mit © versehen?

## Nicht geprüft

Bau, Mutation, `alle.sh`. Materialien. Volltexte außer 4 Ob 61/16y und den genannten Stellen aus 4 Ob 105/11m und 4 Ob 64/17s; die übrigen Rechtssätze nur stichprobenweise. EuGH: Tenor von C-392/19, C-160/15, C-174/15, C-683/17 abgerufen; C-466/12 und C-161/17 aus Vorwissen, nicht abgerufen. Berner Übereinkunft aus Vorwissen. Nullmeldungen: Rechtssätze der Justiz zu §§ 9, 17a, 18c bestätigt (0); im Entscheidungstext nennt 4 Ob 97/24d (27. 8. 2024) § 18c am Rand; § 18b nicht eigens nachgesucht; VwGH/VfGH nur zwei Stichproben, deren Normnamen nicht durchprobiert. Übersichtsseiten (fehlende Zeilen) nicht durchgesehen.
