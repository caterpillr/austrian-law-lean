# Review UrhG Paket 3 (§§ 81 bis 93), Branch `urhg-3` (`72508e205`)

**K1: 3 · K2: 12 · K3: 5 · K4: 8.** Nur gelesen. Inoffiziell, keine Rechtsauskunft.

## Vor dem PR zu beheben
Alle K1 und K2.

## K1 (falsches Rechtsergebnis, falsche Entwarnung)

**K1-1 Gewinnherausgabe bei Darbietung und Rundfunksendung** (`UrhG/Geldansprueche.lean`, `gewinnfall`, `gewinn_beispiele`)
§ 87 Abs 4 Satz 2: „wenn eine Darbietung dem § 68 Abs. 1 zuwider oder eine Rundfunksendung dem § 76a zuwider auf einem Bild- oder Schallträger verwertet … wird“. § 68 Abs 1 Z 1 nennt „festzuhalten, diesen zu vervielfältigen und zu verbreiten“.
`gewinnfall` kennt nur `aufTraegerVerwerten`; `.darbietung .vervielfaeltigen`, `.darbietung .verbreiten` und dieselben für `.rundfunksendung` fallen in `_ => nein`. Der Satz `gewinnherausgabe .darbietung .vervielfaeltigen ja ja = .nichtAusDieser` beweist das sogar. Wer Mitschnitte presst und verkauft, verwertet auf Bild- oder Schallträgern.
Vorschlag: Vervielfältigen und Verbreiten (auf Trägern) bei beiden auf `ja`; Beispielsatz umkehren.

**K1-2 Frage `nach_vier_jahren`** (`Fragen/UrheberrechtDurchsetzung.lean`)
„Ja, wenn bis dahin nicht geklagt wurde …“. Es fehlt: nur, wenn das Foto danach nicht weiter verwendet wurde. Steht es noch auf der Website, sind die Nutzungen der letzten Jahre neue Eingriffe; für sie läuft eine eigene Frist. Für Laien ist das eine falsche Entwarnung. Daneben steht die 3-Jahres-Aussage nur für die Ansprüche nach dem UrhG, nicht für andere Grundlagen.
Vorschlag: „Ja, für eine einmalige, beendete Nutzung …; wird das Foto weiter gezeigt, nicht.“ (Lesart der fortgesetzten Handlung am OGH nicht geprüft.)

**K1-3 Frage `hoechstbetrag_foto`**
„Was kann höchstens verlangt werden?“ Die Antwort nennt Entgelt, Doppeltes, höheren Schaden und immateriellen Schaden, aber nicht die Gewinnherausgabe (§ 87 Abs 4, beim Lichtbild bei Vervielfältigen/Verbreiten). Sie kann alle genannten Beträge übersteigen; `vermoegensforderung` rechnet sie nicht.
Vorschlag: Satz zur Gewinnherausgabe (mit § 87 Abs 5) ergänzen oder die Frage auf Entgelt und Schaden einengen.

## K2 (unehrlicher Typ, Umkehrschluss, Widerspruch)

1. `gegenstandBeseitigbar84 ja = .besteht` (`Unterlassung`). § 84 Abs 3 Satz 1: „nur, wenn sie zur widerrechtlichen Verbreitung bestimmt sind“. Das ist eine notwendige Bedingung; Verstoß gegen §§ 79/80 und Klagebefugnis fehlen. Vorschlag: Eingabe `beseitigungsanspruch : Anspruchsfolge`; `nein` → `ausgeschlossen`, `ja` → durchreichen.
2. `beseitigungGegenEigentuemer ja ja ja = .besteht`. Weder Verletzung noch Ausschließungsrecht noch das Ergebnis von `beseitigung` gehen ein; § 82 Abs 6 sagt nur, gegen wen und wie lange. Vorschlag: `beseitigung`-Ergebnis als Eingabe.
3. `klageberechtigt84 .nachrichten .nachrichtensammler = .besteht`. Gerechnet ist nur, wer klagen darf; „besteht“ heißt sonst Anspruch. Vorschlag: Ergebnis `Wertung` („berechtigt“) oder Anspruch als Eingabe.
4. `kostenersatzFestsetzen obsiegt antrag` (`Durchsetzung`): § 85 Abs 3 betrifft „die Kosten der Veröffentlichung“ und setzt die zugesprochene Befugnis (Abs 1) voraus. Ohne sie gibt `true true` trotzdem `besteht`. Vorschlag: Eingabe „Veröffentlichung zugesprochen“.
5. `beschlagnahmeErsatz false false false = .besteht` (`Strafen`): § 93 Abs 5 „Erkennt das Gericht nicht auf Vernichtung …“. `aufVernichtungErkannt = false` trifft auch auf das noch laufende Verfahren zu; dann gibt es keinen Ersatz. Vorschlag: Eingabe „entschieden“ bzw. dreiwertiger Ausgang des Antrags.
6. `beschwerdestelleAnrufbar ja ja = .besteht` (`Plattformen`): § 89b Abs 7 Satz 3 ist „Voraussetzung“, also notwendig. Der Gegenstand (Satz 1: Informationen, Formular, Beschwerdeverfahren; Satz 2: Streit über Maßnahmen) fehlt. Vorschlag: Eingabe für den Gegenstand.
7. `eigentuemerBeteiligt ja nein = .nichtAusDieser`: § 92 Abs 3 Satz 2 gibt den Eigentümern Vorbringen, Anträge und Rechtsmittel; nur die Ladung (Satz 1) steht unter „soweit es möglich ist“. Satz 5 rechnet selbst mit abwesenden Eigentümern. Vorschlag: Rechte nur von `istEigentuemer` abhängig, Ladung getrennt.
8. `veroeffentlichungImStrafurteil false true ja = .nichtAusDieser`: § 91 Abs 4 wendet § 85 Abs 1 „entsprechend“ an; dort ist „der obsiegenden Partei“ die Befugnis zuzusprechen. Ein Freigesprochener mit berechtigtem Interesse wäre obsiegend. Vorschlag: Freispruch mindestens `offen` (Reichweite von „entsprechend“ unsicher).
9. `none` trägt zwei Bedeutungen: `doppelterSatz offen _ = none` laut Doc „§ 90a Abs 2 gibt nichts“; `vermoegensforderung` gibt `none` für „nicht § 86“ und für „Verschulden offen“. Vorschlag: eigener Ergebnistyp mit `offen` und `nichtAusDieser`.
10. `gewinnfall .anderes .zurVerfuegungStellen = nein`, der Kopftext sagt aber zu § 87 Abs 4 Satz 3: „Ob er für andere Schutzgegenstände gilt, ist offen“ (`.anderes` deckt Datenbank, Presseveröffentlichung, Veranstalter). Vorschlag: `offen`.
11. `aufsichtsverfahren` hat keine Eingabe zur Art des Verstoßes und gibt bei zwei Bescheiden auch für Z 3/Z 4 `geldstrafenverfahren`, während `geldstrafeHoechst` und die Spannung für genau diese Fälle die Grundlage offen lassen. Vorschlag: `Verstoss` als Eingabe, Z 3/4 in lit b → `offen`.
12. Mit K1-3 verwandt, Docstring `vermoegensforderung`: „Was kann für den Vermögensschaden … verlangt werden“ mit `none` für Bildnis/Titel bei Verschulden, obwohl § 87 Abs 1 den Schaden auch dort gibt. Vorschlag: bei `ja` den nachgewiesenen Schaden zurückgeben oder im Typ „nichtAusDieser“.

## K3 (fehlende Prüfung)

1. `Unterlassung.Recht` hat keine Urheberpersönlichkeitsrechte (§§ 19 bis 21: Urheberschaft, Bezeichnung, Werkschutz; entsprechend Interpreten). Gerade dort klagen Urheber nach §§ 81, 82.
2. Zeitliche Geltung: außer `klageGegen` (Vermittler) und `Tat.strafbar` hat nichts einen Stichtag. `haftung` (§ 89a, in Kraft erst nach Kundmachung von BGBl I 244/2021) und `entgeltGeschuldet .presseveroeffentlichung` (§ 116 Abs 18 Satz 1) antworten auch für ältere Handlungen mit `besteht`. `leiterStrafbar` ignoriert § 116 Abs 18 Satz 2, den `strafbar` beachtet. `haftung` verlangt auch keine große Online-Plattform.
3. Fristen-Seite: § 87b Abs 4 Satz 2 (drei Jahre, Anspruch **erlischt**) trifft die Urheber und Erben, nicht den Kunsthandel; die Begründung im Bericht des Autors trägt nicht. § 90 Abs 2 (Ansprüche gegen die Verwertungsgesellschaft, drei Jahre **ohne** Kenntnis) ist für Bezugsberechtigte alltagsnah und fehlt samt Begründung. Für § 85 Abs 2, § 89b, § 90a trägt die Begründung.
4. Rechtsprechung: Website-Sperren gegen Access-Provider (4Ob121/17y, RS0131728 bis RS0131734: Anspruch auch gegen sie, keine Subsidiarität, Grundrechtsabwägung) stehen in den vom Autor geholten Rechtssätzen zu § 81, kommen im Modul aber nicht vor. Auch die Abwägung als Merkmal der Vermittlerklage fehlt (`meinungsfreiheitUeberwiegt` wirkt nur gegen den Verletzer).
5. Schlüssel ohne Rechnung bei § 93 Abs 2: `aufzuheben` trägt `abs2/satz2` („kann … von einem Erlag einer Sicherstellung abhängig machen“), rechnet ihn aber nicht. Vorschlag: Schlüssel zu `@nicht-modelliert`.

## K4 (Text, Kleineres)

1. Kopftext `Durchsetzung` nennt `unterlassungVerjaehrung` („antwortet offen“); die Funktion gibt es nicht. Rechtssätze zur Verjährung des Unterlassungsanspruchs nach UrhG habe ich mit zwei Suchen nicht gefunden (0 Treffer, kein Beweis für das Fehlen).
2. `foto_strafbar` beginnt mit „Offen“, obwohl der Satz „Ja, bei Vorsatz“ beweist; besser „Nur bei Vorsatz.“
3. `name_vom_anbieter`: „lässt das Modell die Frage offen“; über das Recht sprechen.
4. `eigenes_bild_veroeffentlicht`: „verschwindet“ ist auch Beseitigung (§ 82); bei Ausnützung der Bekanntheit gibt § 1041 ABGB Geld (RS0019890), das fehlt.
5. `beschlagnahme` (§ 93 Abs 1 „können“) und `inhaberHaftetNach87`: Docstring soll sagen, dass das Gericht entscheidet bzw. die übrigen Voraussetzungen des § 87 dazukommen.
6. `automatischeSperreZulaessig offen ja ja` ist nach beiden Lesarten zulässig (`nichtAusDieser`), gibt aber `offen`.
7. § 90c Abs 1 Z 2: die Handlungen sind nur eine Eingabe `handlungZ2`; als Aufzählung wäre sie prüfbar. `mittelBereitzustellen` hat keine Eingabe, ob überhaupt eine Maßnahme verwendet wird.
8. Lesarten ohne Hinweis (unsicher): `.bauwerk .wiederherstellungGestatten = .ausgeschlossen` (Abs 3 Satz 2 nennt nur Abtragen, Umbauen, Überlassen; RS0077646 stützt); Brief `offen` (RS0126873 behandelt § 77 als Persönlichkeitsrecht; ob §§ 81, 82 tragen, nicht geklärt); Taten vor April 2022 ganz `offen`, obwohl § 91 seit 2003 gleich lautet (Materialien nicht gelesen).

## Wortvergleich (Kurzfassung)
Stimmt: `unterlassung`, `klageGegen`, `vernichtung`, `teileImUrteil`, `teileAusnehmen`, `vernichtungStattUnbrauchbarmachung`, `ueberlassung`, `ueberlassung84`, `werkaenderung` (s. K4-8), §§ 86 bis 89 außer oben, §§ 87a, 87b, 90a (außer K2-9), §§ 85 Abs 1, 2, 87c, 90, `massstab`, `entlastet`, `sperreUnzulaessig`, `ausschnitt`-Grenzen, `zugaenglichNach*`, §§ 90b bis 90d, Strafrahmen und Ausnahme § 91, §§ 92 Abs 1, 2, 93 Abs 3, 4.
Übernahmen aus dem Markenschutz: bei §§ 82, 85, 87a, 87b Abs 2, 87c, 89, 90, 91 Abs 3 deckt sich der Tatbestand des UrhG mit der aufgerufenen Regel; Abweichungen des MSchG (Zumutbarkeit, Dritte, Betriebsfall § 54 Abs 2, Verfall) sind richtig nicht übernommen. Bei § 90 ist die Offenheit der 30 Jahre für Entgelt, Gewinn, Auskunft wie im MSchG und im Kopftext genannt.

## Naheliegende fehlende Fragen
Mein Foto oder das fremde Foto ist noch online: was gilt für Verjährung und Unterlassung? Haftet die Firma, wenn eine Mitarbeiterin ein fremdes Foto hochlädt? Was kann ich als Fotografin verlangen?

## Werkzeuge
`stellen.py --streng` (7 Module): 0 Fehler. `hinweise.py`: 0 (7 Rechtssatz-Zitate ohne Text im Zwischenspeicher). `zitate.py --offline`: OK, 12 Dokumente ohne Text. `vorpruefung.py`: 10 Hinweise, außer K3-3 unbedenklich.

## Nicht geprüft
Bau, Mutation, Gate; `verify/kernlogik.py` und Doppelsatz-Skript; Volltexte der Entscheidungen (nur Rechtssätze); VfGH/VwGH-Suche und Nullmeldungen zu §§ 89a bis 90d, 93; Materialien; EU-Recht (EuGH zu Verkehrsdaten, Art 17 RL 2019/790, DSA Art 4 bis 6); TKG 2021 (ob § 87b Abs 3 heute klarer ist, daher `offen` nicht beanstandet); Nachzählen von `stand/` und Dokumentnummern gegen Vorfassungen.
