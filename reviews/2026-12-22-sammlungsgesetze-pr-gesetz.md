# Unabhängiges Review (Gesetz gegen Modell): Sammlungsgesetze von sechs Ländern (22. Dezember 2026)

Geprüft: die sechs Module `…/Sammlung.lean` und `Fragen/Sammlungen.lean` gegen die am selben Tag abgerufenen RIS-Volltexte. Nicht gebaut,
keine RIS-Abfragen; die Angaben unter `## Rechtsprechung` sind nicht gegen das RIS geprüft.

**Ergebnis:** Noch nicht reif. Fünf Fehler der Klasse 1, mehrere Aussagen der Klasse 2.

## Klasse 1 (falsches Rechtsergebnis)

**1.1 `VbgSG/Sammlung.lean`, Feld `ausgenommen`, Kopf, `## Nicht modelliert`: § 3 Abs 1 lit i, j und k fehlen.**
Das Modul führt „§ 3 Abs 1 lit a bis h“. Der Text reicht bis lit k: i) „die übliche Anwerbung unterstützender Mitglieder durch Vereine“,
j) Aufforderungen zu Spenden, „solange sie ganz allgemein gehalten sind“, k) „das Betteln“. Wer der Felddoku folgt, setzt dafür
`ausgenommen := false` und erhält `verbotFrei = .nein`, obwohl das Gesetz nicht gilt.
Fix: überall „lit a bis k“; i, j und k (mit ihren Bedingungen) in Felddoku, Zitaten und „Nicht modelliert“ nennen, auch § 3 Abs 2
(Bettelvorschriften bleiben unberührt) dabei belassen.

**1.2 `WrSG/Sammlung.lean`, `Sammlung.abrechnungVorhanden`, `bewilligungRechtswidrig`: Erstveranstalter.**
§ 6 Abs 3 sperrt die Bewilligung „vor Kenntnisnahme der Abrechnung“. Ohne frühere Sammlung gibt es keine Abrechnung, das Feld ist dann
`false`, und jede erste Straßen-, Haus- oder Gaststättenbewilligung gilt als rechtswidrig.
Fix: Feld `abrechnungAusstehend` (es gibt eine Sammlung, deren Abrechnung der Magistrat noch nicht zur Kenntnis genommen hat);
`bewilligungRechtswidrig = bewilligt && abrechnungVerlangt form && abrechnungAusstehend`. Ein Beispiel für den Erstveranstalter. Die
Lesart, wessen Abrechnung gemeint ist, im Kopf nennen.

**1.3 `WrSG/Sammlung.lean`, `erteilungErgebnis`: die Sperre des § 6 Abs 3 fehlt bei der Erteilung.**
`erteilungErgebnis .ja .ja .nein = .ja`, auch wenn bei Form Z 1, 2 oder 4 eine Abrechnung aussteht. Der Befund sagt, `ja` heiße, „dass
nichts entgegensteht“. Nach § 6 Abs 3 „darf“ dann nicht erteilt werden.
Fix: `Form` und `abrechnungAusstehend` als Eingaben; `abrechnungVerlangt f && ausstehend` ergibt `.nein`; Satz dazu. § 6 Abs 4
(Zurückweisung) als nicht eingerechnet nennen.

**1.4 `StmkSG/Sammlung.lean`, `verbotenInDienststelle`: § 3 übergangen.**
Die Funktion ist `oeffentlich && dienststelle`. Für eine nach § 3 ausgenommene Sammlung (etwa Z 5, Sammlung im Betrieb) liefert sie
`true`, während `verbotFrei` `.ja` liefert. § 3: „Die Bestimmungen dieses Gesetzes finden keine Anwendung“, also auch nicht § 7.
Fix: `&& !s.ausgenommen`, oder die ungenutzte Funktion streichen.

**1.5 `SbgSG/Sammlung.lean`, `verbotFrei`, `ausnahme_ja`: Anzeigepflicht nach § 3 Abs 2.**
Eine nicht angezeigte Parteien- oder Feuerwehrsammlung, die nicht auf einen Personenkreis beschränkt ist, ergibt `.ja`. § 3 Abs 2
verlangt die Anzeige, § 10 Abs 1 bestraft „Übertretungen dieses Gesetzes“. Der Docstring sagt „§ 3 nimmt aus dem ganzen Gesetz aus“ und
führt § 3 unter den Vorschriften, die nicht entgegenstehen.
Fix: Tatsache `anzeigepflichtVerletzt` (Z 3 oder 5, offener Personenkreis, nicht rechtzeitig angezeigt), vor der Ausnahme geprüft und
mit `.nein`; `ausnahme_ja` und Befund entsprechend einschränken. Stelle der Anzeige (lit a bis c) unter „Nicht modelliert“ nennen.

## Klasse 2 (Prosa oder Typ sagt mehr als der Text oder Beweis)

**2.1 `VbgSG`, Kopf:** „Neukundmachung 10. Dezember 2015“ ist falsch. Laut § 0 ist die „StF (Neukundmachung)“ LGBl.Nr. 48/1969;
„10.12.2015“ ist ein Datumsfeld des RIS-Eintrags. Fix: Angabe streichen.

**2.2 `VbgSG`, `## Rechtsprechung`:** Erst „zu ‚Sammlungsgesetz‘ kein Treffer“ bei VwGH und VfGH, dann meldet die Nachsuche mit genau
diesem Suchwort G 5, 6/67 und 1411/66. Fix: Den ersten Absatz auf die tatsächlich gestellte Abfrage berichtigen.

**2.3 `StmkSG`, `## Nicht modelliert`:** „Abs 3 (Versuch, Verfall, Verwendung der Geldstrafen)“. § 10 Abs 3 regelt nur, wem Geldstrafen
und Verfall zufließen; eine Versuchsstrafe gibt es nicht. Fix: „Versuch“ streichen; Arrest, Verfall und Kumulierung nach Abs 1 nennen.

**2.4 `StmkSG`, Felder `dienststelle` und `oeffentlich`:** Bei `dienststelle` fehlen die „anderen öffentlich-rechtlichen Körperschaften“
(§ 7). Bei `oeffentlich` fehlt das Feilbieten mit Erlöshinweis (§ 2 Abs 3); „Nicht modelliert“ beschreibt § 2 Abs 2 und 3 dafür unklar
(Abs 2 definiert die Spende). Fix: beides in die Felddoku.

**2.5 `TirSG`, Feld `dienststelle`:** „aufgesucht bzw. dort gesammelt“ geht über § 6 hinaus, der nur das „Aufsuchen … zur Durchführung“
verbietet. Fix: „bzw. dort gesammelt“ streichen. „Dienststelle, Anstalt“ auf die öffentlich-rechtlichen Träger beschränken.

**2.6 `SbgSG`, `bewilligungErgebnis`:** `bewilligungErgebnis true .ja = .ja` gilt auch während einer Sperre, obwohl nach § 7 Abs 1 bis 3
nicht „bewilligt“ werden darf. Fix: Eingabe `sperre` mit `.nein`, oder im Docstring und unter „Nicht modelliert“ sagen.

**2.7 `Fragen`, `frage_wien_sammelbuch`:** Der Satz verwendet `verbotFrei`, das weder Form noch Abrechnung liest; er belegt die Antwort
zu § 6 Abs 3 nicht. Fix: `bewilligungRechtswidrig ⟨true, false, true, .bekannteWohltaeter, …⟩ = false` (nach 1.2).

**2.8 `WrSG`, `verbotFrei`:** Der Docstring nennt „§ 8“, § 8 Abs 1 Z 2 bis 6 ist nicht modelliert (etwa die Schein-Mitgliederwerbung der
Z 5: Das Modell kann `.ja` liefern). Fix: „§ 8 Abs 1 Z 1“.

**2.9 Allgemeine Aussage, Satz nur an Beispielen:** `KtnSG.fehlender_zweck_nein` (ein Wertequadrupel; Fix: `∀ e, e.zweck = false → …`);
`WrSG.abrechnung_vor_bewilligung_rechtswidrig` (Docstring nennt Haus und Gaststätten, bewiesen ist nur `.strasse`);
`WrSG.mit_abrechnung_frei` (behauptet „ohne Widerspruch zu § 6 Abs 3“, beweist nur `verbotFrei`); `TirSG.ausnahme_ja` (Docstring
„nicht öffentliche oder ausgenommene“, Satz nur für ausgenommene).

## Klassen 3 und 4 (kleiner)

* `KtnSG`, „Nicht modelliert“: „§ 3 Abs 3 bis 7“ enthält den modellierten Abs 5. § 9 Abs 1 lit b, c, e fehlen. Die Felddoku `ausgenommen`
  nennt Gemeinde und Gemeindeverband nicht und lässt Bedingungen weg (lit b Schulgebäude, lit j erkennbare Parteibezeichnung, lit l
  Aufgaben, lit m Ausrüstung).
* `TirSG`, Felddoku `ausgenommen`: lit d (Opferstöcke) und lit g (geschlossene Veranstaltungen) fehlen. „Nicht modelliert“: § 10 Abs 3
  und Abs 1 lit b bis g fehlen. `antragsErgebnis false` mit verneinter Voraussetzung (`.nein`) hat keinen Satz; lit b und c verneint
  haben kein Beispiel.
* `TirSG`, `frage_tir_warenhinweis`: Lose sind als „Waren“ ein schlechtes Beispiel; besser Kerzen oder Karten.
* `VbgSG`, „Nicht modelliert“: „§ 5 Abs 1 bis 4“ enthält den modellierten Abs 2 lit c; die Untersagung nach § 5 Abs 3 nennen (`bewilligt`
  meint eine aufrechte Bewilligung). § 9 Abs 4 Satz 1 (zwingender Verfall) ist weder modelliert noch als fehlend genannt. Befund
  Mindestalter: „was … unter vierzehn ohne Bewilligung darf“ ist unverständlich. Docstring `sammlerAlterVorgabeErfuellt`: Die Vorgabe
  ist fest, keine Eingabe. `erteilung_nur_bei_allen_ja`: verneinte Gewähr und Rücksichten ohne Beispiel.
* `SbgSG`: Felddoku `ausgenommen` nennt die Bundesregierung (Z 1) nicht. Befund `geschlossener_kreis…` „Ohne Bewilligung nach § 5“
  umformulieren („Im geschlossenen Kreis nach § 5 …“). Befunde zu Sperre, Aufsuchen und Ausschluss um „nicht ausgenommene“ ergänzen.
  `zustaendigkeit true false false = .landesregierung` beruht auf einer unmöglichen Eingabe (Gemeindebereich außerhalb eines Bezirks).
* `StmkSG`, `Fragen`: Die Antwort zum Fünfzehnjährigen lässt die Vertrauenswürdigkeit (§ 5 Abs 3) weg.
* `Fragen`, `frage_wien_abrechnung`: „Nein, nicht in Ordnung ist die Erteilung“ umstellen; `verbotFrei` ist hier `.ja`.
* `WrSG`: Die Zwei-Monats-Frist (§ 2 Abs 1) auch unter „Nicht modelliert“ führen; `bewilligung_offen_bei_wertung` ohne Beispiel für
  verneinte Gewähr. Das Zitat § 1 Abs 2 lässt den Warenverkauf weg, auf den sich „sofern …“ bezieht.

## In Ordnung

Grundfälle der Bewilligungspflicht; Alter 11/12/17/18 (Stmk); Fristen 14, 28 und 56 Tage als ausgewiesene Lesart mit offenem Bereich;
Kärnten § 3 Abs 2 und 5 im Code; Tirol § 4 Abs 2 und 4 sowie die Ankündigung; Vorarlberg § 1 Abs 2 und § 4; Wien § 2 Abs 3 im Code;
die Strafhöchstbeträge; die Übergangsbestimmungen Stmk § 11 Abs 3 und Tirol § 11 sind als nicht modelliert genannt.

## Erledigung

| Punkt | Erledigung |
|---|---|
| 1.1 Vorarlberg lit i bis k | Kopf, Zitat, Felddoku und ‚Nicht modelliert‘ ergänzt. |
| 1.2 Wien Erstveranstalter | Feld `abrechnungAusstehend`; Lesart genannt; Beispiel ohne frühere Sammlung. |
| 1.3 Wien Erteilung | `erteilungErgebnis` sperrt nach § 6 Abs 3 (`abrechnung_sperrt_erteilung`). |
| 1.4 Stmk `verbotenInDienststelle` | Gestrichen. |
| 1.5 Sbg Anzeigepflicht | Tatsache `anzeigeVersaeumt`, zunächst mit Ergebnis `nein` (siehe Nachprüfung unten). |
| 2.1 bis 2.8 | Köpfe, Felddoku, Fragen berichtigt wie vorgeschlagen; die Sperren des § 7 bei der Erteilung in Salzburg als nicht geprüft genannt. |
| 2.9 | Allsätze für Kärnten Zweck und Wien Abrechnung; die übrigen Docstrings eingeschränkt. |
| Klassen 3 und 4 | Listen, Felddoku und Beispiele ergänzt. Das Zitat Wien § 1 Abs 2 und die unmögliche Eingabe der Zuständigkeit sind im Zitat bzw. Allsatz unverändert bzw. ersetzt. |

## Nachprüfung vor dem PR (23. Dezember 2026)

Alle sechs Gesetzestexte wurden noch einmal Satz für Satz neben die Definitionen gelegt, und die Rechtsprechung wurde neu gesucht. Dabei geändert:

| Punkt | Änderung |
|---|---|
| Rechtsprechung (Klasse 2) | Die Köpfe sagten, zu keinem der Gesetze gebe es Entscheidungen. Das war falsch: Verwaltungsgericht Wien VGW-001/003/25424/2014 (Wien), VfGH K II-4/79 (Entwurf Kärnten), VwGH 0266/67 (Vorarlberg, Fassung 1948); dazu VwGH 90/01/0217 zur Vereinswerbung (Niederösterreich). Alle gelesen und eingeordnet; neu `foerderbeitritt_ohne_bewilligung_nein`. |
| Kärnten § 6 Abs 1 (Klasse 2) | Endet die Frist an einem freien Tag, war das Ergebnis `offen`. Nach § 33 Abs 2 AVG wie nach Art 5 EuFrÜb (VwGH 95/18/0786) genügt der nächste Werktag: jetzt `ja`. |
| Salzburg § 3 Abs 2 (Klasse 2, ändert die Erledigung zu 1.5) | Die versäumte Anzeige ergab ‚Sammlung verboten‘. Der Text macht das Versäumen zur Übertretung, sagt aber nichts über die Sammlung selbst: jetzt `anzeige_versaeumt_offen`. |
| Salzburg § 4 Abs 3 (Klasse 3) | Bereich in der Gemeinde, aber ‚nicht im Bezirk‘ (unmöglich) führte zur Landesregierung: jetzt Bezirksverwaltungsbehörde. |
| Tirol § 6 (Klasse 3) | Was nach § 1 keine Sammlung ist, war in einer Dienststelle `offen`: jetzt `ja`, weil § 6 nur Sammlungen erfasst. |
