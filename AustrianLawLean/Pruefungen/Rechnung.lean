import AustrianLawLean.UStG.Rechnung
import AustrianLawLean.UStG.Vorsteuer
import AustrianLawLean.UGB.Geschaeftsbriefe

/-!
# Prüfung 7: Rechnung nach § 11 UStG 1994 und § 14 UGB

Frei erfundene Musterrechnung, geprüft gegen § 11 UStG 1994 in der Fassung vom 4. Dezember 2026
(`UStG.Rechnung.mangel`), samt Gegenbeispielen für jede einzelne Pflichtangabe, der Kleinbetragsrechnung
bis zur Grenze von 400 Euro, dem Reverse Charge und der Folge für den Vorsteuerabzug des Empfängers
(`UStG.Vorsteuer.abzug`). Daneben die Angaben auf Geschäftsbriefen nach § 14 UGB
(`UGB.Geschaeftsbriefe.pruefe`, Fassung vom 15. Dezember 2026, `NOR40263725`): Firma, Rechtsform, Sitz,
Firmenbuchnummer und Firmenbuchgericht.

**Prüfstufen:** (1) Gilt die Kleinbetragsregel des Abs 6 (Gesamtbetrag höchstens 400 Euro oder
Kleinunternehmer, nicht bei Reverse Charge im Gemeinschaftsgebiet)? (2) Sind die Pflichtangaben des
Abs 1 Z 3 lit a bis i bzw. des Abs 6 bzw. des Abs 1a (Reverse Charge) vorhanden? (3) Folge: Mängel
machen die Rechnung zur „formal mangelhaften Rechnung“ (VwGH Ra 2026/13/0071) und nehmen dem Empfänger im
Modell den Vorsteuerabzug. (4) Unabhängig davon die Angaben nach § 14 UGB, mit anderer Folge.

**Zwei Vorschriften, zwei Folgen:** Fehlt eine Angabe des § 11 UStG, verliert der Empfänger im Modell den
Vorsteuerabzug. Fehlt eine Angabe nach § 14 UGB (etwa die Firmenbuchnummer), nennt der Text des § 14 Abs 5
eine andere Folge: Das Firmenbuchgericht hat den Unternehmer durch eine Zwangsstrafe anzuhalten, bei einer
Gesellschaft richtet sie sich gegen die Mitglieder des vertretungsbefugten Organs. Der Vorsteuerabzug hängt
im Modell nur von § 11 UStG ab (`gegenbeispiel_firmenbuchnummer`, `gegenbeispiel_nur_ustg`).

## Die Checkliste: alle Pflichtangaben

Jede Zeile ist im Modell nachgerechnet (`checkliste_stimmt`): Die Rechnung mit allen Angaben hat keinen
Mangel, ohne die Angabe genau den genannten Mangel, und als Kleinbetragsrechnung über 300 Euro hat sie ihn
genau dann, wenn die Spalte „Kleinbetrag“ „ja“ sagt. Jede Art von Mangel kommt vor
(`checkliste_deckt_alle_maengel`). Der Text steht auf der Seite „Ausprobieren“ als erster Prüfbericht
(`checklisteText`).

| Norm | Angabe | Pflicht, wenn | Kleinbetrag (Abs 6) | `Mangel` | Gegenbeispiel |
|---|---|---|---|---|---|
| § 11 Abs 1 Z 3 lit a | Name und Anschrift des Leistenden | immer | ja (Z 1) | `leistenderFehlt` | `gegenbeispiel_leistender` |
| lit b Satz 1 | Name und Anschrift des Empfängers | immer | nein | `empfaengerFehlt` | `gegenbeispiel_empfaenger` |
| lit b Satz 2 | UID des Empfängers | Gesamtbetrag über 10 000 Euro, Leistender im Inland, an einen Unternehmer | nein | `uidEmpfaengerFehlt` | `gegenbeispiel_uid_empfaenger` |
| lit c | Menge und Bezeichnung bzw. Art und Umfang der Leistung | immer | ja (Z 2) | `leistungsbeschreibungFehlt` | `gegenbeispiel_leistungsbeschreibung` |
| lit d | Tag der Lieferung bzw. Leistungszeitraum | immer | ja (Z 3) | `leistungsdatumFehlt` | `gegenbeispiel_leistungsdatum` |
| lit e | Entgelt | immer | ja (Z 4, mit Steuer in einer Summe) | `entgeltFehlt` | `gegenbeispiel_entgelt` |
| lit e | Steuersatz oder Hinweis auf Befreiung | immer | ja (Z 5) | `steuersatzFehlt` | `gegenbeispiel_steuersatz` |
| lit f | Steuerbetrag | nicht bei Steuerschuld des Empfängers, innergemeinschaftlicher Lieferung, neuem Fahrzeug, Dreiecksgeschäft | nein | `steuerbetragFehlt` | `gegenbeispiel_steuerbetrag` |
| lit g | Ausstellungsdatum | immer | ja | `ausstellungsdatumFehlt` | `gegenbeispiel_ausstellungsdatum` |
| lit h | fortlaufende Nummer | immer | nein | `nummerFehlt` | `gegenbeispiel_nummer` |
| lit i | UID des Leistenden | Leistender erbringt im Inland Umsätze mit Vorsteuerabzugsrecht; ebenso innergemeinschaftliche Lieferung (ohne neues Fahrzeug) und Dreiecksgeschäft | nein | `uidLeistenderFehlt` | `gegenbeispiel_uid_leistender` |
| Abs 1a Satz 1 | UID des Empfängers bei Reverse Charge | Empfänger schuldet die Steuer, ohne Betragsgrenze; ebenso innergemeinschaftliche Lieferung (ohne neues Fahrzeug) und Dreiecksgeschäft | ja (Lesart) | `uidEmpfaengerFehlt` | `gegenbeispiel_reverse_uid` |
| Abs 1a Satz 1 | Hinweis auf die Steuerschuldnerschaft | Empfänger schuldet die Steuer; ebenso beim Dreiecksgeschäft | ja (Lesart) | `hinweisSteuerschuldnerschaftFehlt` | `gegenbeispiel_reverse_hinweis` |
| Abs 1a Satz 2 | kein gesonderter Steuerausweis | Empfänger schuldet die Steuer | ja (Lesart) | `steuerAusgewiesenTrotzReverseCharge` | `gegenbeispiel_reverse_steuerausweis` |

Die Spalte „Kleinbetrag“: „ja“ heißt, die Angabe bleibt bei einer Rechnung bis 400 Euro Pflicht (Abs 6 Z 1 bis 5
und das Ausstellungsdatum); „ja (Lesart)“ bei Reverse Charge ist die Lesart des Moduls `UStG.Rechnung` (Abs 6
nimmt Abs 1a nicht aus; Rechtsprechung dazu nicht abgefragt).

**Grenze zu Abs 6 letzter Satz:** Das Modul `UStG.Rechnung` schließt die Kleinbetragsrechnung bei Leistungen im
übrigen Gemeinschaftsgebiet (`reverseChargeEu`) und in den Sonderfällen aus (`Umstaende.sonderfall`: § 19 Abs 1
zweiter Satz und Abs 1c, § 11 Abs 1 Z 2a, Art 11 Abs 5 des Anhangs). Die Checkliste und die Berichte rechnen keinen
Sonderfall durch; die besonderen Angaben der innergemeinschaftlichen Lieferung und des Dreiecksgeschäfts
(Art 11 und 25 des Anhangs) stehen nicht in der Checkliste.

**Lesart zu Abs 1a Satz 2:** Er sagt, die Vorschrift über den gesonderten Steuerausweis sei „nicht anzuwenden“. Das
Modell macht daraus die Pflichtangabe kein gesonderter Steuerausweis (`steuerAusgewiesenTrotzReverseCharge`); die
Folge eines trotzdem ausgewiesenen Betrags (§ 11 Abs 12) steht nur als Rechenfunktion in `UStG.Rechnung`.

## Die Angaben nach § 14 UGB (Geschäftsbriefe und Bestellscheine)

| Angabe (§ 14 UGB) | Pflicht, wenn | `Fehlt` |
|---|---|---|
| Firma, Rechtsform, Sitz, Firmenbuchnummer, Firmenbuchgericht (Abs 1 Satz 1) | Unternehmer im Firmenbuch eingetragen, Geschäftsbrief an einen bestimmten Empfänger | `Fehlt.firma`, `Fehlt.rechtsform`, `Fehlt.sitz`, `Fehlt.firmenbuchnummer`, `Fehlt.firmenbuchgericht` |
| Hinweis auf die Liquidation (Abs 1) | gegebenenfalls: Unternehmer in Liquidation | `Fehlt.liquidationshinweis` |
| dieselben Angaben über die Vollhafter (Abs 1 Satz 2) | OG oder KG, kein Vollhafter eine natürliche Person | `Fehlt.vollhafter` |
| Name (Abs 1 Satz 3) | Einzelunternehmer, Name weicht von der Firma ab | `Fehlt.name` |
| Grund- bzw. Stammkapital, ausstehende Einlagen (Abs 2) | AG oder GmbH, nur wenn Kapitalangaben gemacht werden (Einlagen: nur wenn offen); bei anderen Rechtsformen mit Kapitalangaben ist das Ergebnis offen | `Fehlt.kapital`, `Fehlt.ausstehendeEinlagen` |
| Firma, Firmenbuchnummer, Firmenbuchgericht der Zweigniederlassung (Abs 3) | inländische Zweigniederlassung eines ausländischen Unternehmers (zusätzlich zu den Angaben nach Abs 1 und 2; Zwangsstrafe gegen die für sie vertretungsbefugten Personen) | `Fehlt.zweigFirma`, `Fehlt.zweigFirmenbuchnummer`, `Fehlt.zweigFirmenbuchgericht` |

Ausnahme: Vordruck-Mitteilungen im Rahmen einer Geschäftsverbindung (Abs 4), aber nie bei Bestellscheinen (und im
Modell nicht bei Webseiten); die Angaben der Zweigniederlassung (Abs 3) nimmt das Modell nicht aus (Lesart).
Ob eine Rechnung ein „Geschäftsbrief“ ist und ob ein Rechnungsformular ein „Vordruck“ ist, sagt der Text nicht;
beides sind Wertungen (`ja`, `nein`, `offen`). Die Musterrechnung entscheidet sie ausdrücklich: Geschäftsbrief an
einen bestimmten Empfänger, kein Vordruck (**Lesart**; Rechtsprechung dazu gesucht, keine gefunden; siehe
`UGB.Geschaeftsbriefe`). Das steht auch in der Überschrift von Teil B jedes Berichts.

**Wichtig:** Der Aussteller schuldet eine zu Unrecht ausgewiesene Steuer nach § 11 Abs 12 und 14; der
Empfänger kann sie nicht abziehen. Das ist im Modul `UStG.Rechnung` nur als Rechenfunktion enthalten.

## Geprüftes Musterdokument (Rechnung der Donaustahl Werkzeuge GmbH, frei erfunden)

Der Wert (`Rechnung`) erfasst nur, ob eine Angabe vorhanden ist (Name, Anschrift, Bezeichnung, Datum), nicht ihren
Inhalt; der erzeugte Dokumenttext (`formularText`) nennt deshalb keine Namen, Anschriften oder Produkte. Gedacht ist
das folgende Dokument:

Rechnung Nr. 2026-0417, Linz, 4. Dezember 2026, an die Alpenbau Hoch- und Tiefbau GmbH, Salzburg.
* **Leistender:** Donaustahl Werkzeuge GmbH, Stahlstraße 1, 4020 Linz, UID ATU12345678 (frei erfunden).
* **Firmenbuch (§ 14 UGB):** Sitz Linz, FN 123456 a, Landesgericht Linz (frei erfunden).
* **Empfänger:** Alpenbau Hoch- und Tiefbau GmbH, Salzburg.
* **Leistung:** 20 Stück Bohrgestelle Typ B, geliefert am 28. November 2026.
* **Entgelt:** 1 000,00 Euro, Steuersatz 20 %, Umsatzsteuer 200,00 Euro, Gesamtbetrag 1 200,00 Euro.

## Verwendete Normen

RIS, geltende Fassung am 4. Dezember 2026 (UGB: 15. Dezember 2026), CC BY 4.0. Der volle Wortlaut steht in
`UStG.Rechnung`, `UStG.Vorsteuer` und `UGB.Geschaeftsbriefe`.

* UStG 1994 § 11 (`NOR40273699`), § 12 (`NOR40263528`), § 19 (`NOR40273700`)
* UGB § 14 (`NOR40263725`)
* VwGH Ra 2026/13/0071 (Leistungszeitraum als Rechnungsmerkmal)

## Nicht modelliert

* Ob die Angaben inhaltlich genügen (§ 11 Abs 3), Fremdwährung, Anzahlungen, Endrechnungen,
  Gutschriften, Fahrausweise, die elektronische Rechnung (Echtheit der Herkunft), die Berichtigung der
  Rechnung und ihre Wirkung, Steuerbefreiungs-Hinweise im Einzelnen, Rechnungen an Verbraucher (dort
  gilt nach Abs 1 Z 1 nur das Recht, eine Rechnung auszustellen, außer bei Grundstücksleistungen).
* Die Zwangsstrafe nach § 14 Abs 5 UGB selbst (Höhe, Verfahren, § 24 FBG), ob eine Rechnung ein
  Geschäftsbrief ist, weitere Pflichtangaben auf Geschäftspapieren (§ 63 GewO, § 5 ECG).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Prüfung 7: Rechnung nach § 11 UStG (Checkliste aller Pflichtangaben) und § 14 UGB | `muster_ist_ordnungsgemaess`, `checkliste_stimmt`, `checkliste_deckt_alle_maengel`, `gegenbeispiel_leistender`, `gegenbeispiel_leistungsbeschreibung`, `gegenbeispiel_leistungsdatum`, `gegenbeispiel_ausstellungsdatum`, `gegenbeispiel_firmenbuchnummer`, `kleinbetrag_genuegt`, `reverse_charge_rechnung`

namespace AustrianLawLean.Pruefungen.Rechnung

open UStG.Rechnung UStG.Vorsteuer

/-- Die Umstände der Musterrechnung: Linz, Lieferung an einen Unternehmer, Vorsteuerabzugsrecht. -/
def umstaende : Umstaende where
  sonderfall := .keiner
  leistenderInland := true
  anUnternehmer := true
  vorsteuerabzugsrecht := true

/-- Die Musterrechnung mit allen Pflichtangaben (Nr., beide Anschriften, UID des Leistenden). -/
def muster : Rechnung where
  gesamtbetrag := 120000
  uidLeistender := true

/-- Der Bezug der Rechnung beim Empfänger: 200 Euro Umsatzsteuer, sonst die Voreinstellungen. -/
def bezug (u : Umstaende) (r : Rechnung) (steuer : Nat := 20000) : Bezug :=
  { rechnung := r, umstaende := u, steuer := steuer }

/-- **Frage:** Besteht die Musterrechnung die Prüfung?
    **Antwort:** Ja. Sie enthält alle Angaben des § 11 Abs 1 Z 3 UStG; die UID des Leistungsempfängers
    ist bei 1 200 Euro nicht nötig (erst über 10 000 Euro). -/
theorem muster_ist_ordnungsgemaess : mangel umstaende muster = [] := by decide

/-- Für den Empfänger ist die Vorsteuer von 200 Euro abziehbar. -/
theorem muster_vorsteuer : abzug (bezug umstaende muster) = .abziehbar 20000 := by decide

/-! ## Gegenbeispiele: je Pflichtangabe eine fehlt

Jedes Gegenbeispiel hat zwei Teile: die Prüfung nach § 11 UStG meldet genau den einen Mangel, und der
Empfänger kann im Modell die Vorsteuer nicht abziehen (`Grund.rechnungMangelhaft`). -/

/-- **Frage:** Gegenbeispiel (lit a): Name und Anschrift des leistenden Unternehmers fehlen. Folge?
    **Antwort:** `.leistenderFehlt`; das gilt auch bei der Kleinbetragsrechnung (Abs 6 Z 1). Kein
    Vorsteuerabzug im Modell. -/
theorem gegenbeispiel_leistender :
    mangel umstaende { muster with leistender := false } = [.leistenderFehlt] ∧
    abzug (bezug umstaende { muster with leistender := false }) = .nichtAbziehbar .rechnungMangelhaft := by
  decide

/-- **Frage:** Gegenbeispiel (lit b Satz 1): Die Rechnung nennt den Empfänger nicht. Folge?
    **Antwort:** `.empfaengerFehlt`; bei einer Kleinbetragsrechnung bis 400 Euro wäre das kein Mangel. Kein
    Vorsteuerabzug im Modell. -/
theorem gegenbeispiel_empfaenger :
    mangel umstaende { muster with empfaenger := false } = [.empfaengerFehlt] ∧
    abzug (bezug umstaende { muster with empfaenger := false }) = .nichtAbziehbar .rechnungMangelhaft := by
  decide

/-- **Frage:** Gegenbeispiel (lit c): Die Rechnung nennt nicht, was geliefert wurde (Menge und Bezeichnung
    bzw. Art und Umfang der Leistung). Folge?
    **Antwort:** `.leistungsbeschreibungFehlt`; auch bei der Kleinbetragsrechnung (Abs 6 Z 2). Kein
    Vorsteuerabzug im Modell. -/
theorem gegenbeispiel_leistungsbeschreibung :
    mangel umstaende { muster with leistungsbeschreibung := false } = [.leistungsbeschreibungFehlt] ∧
    abzug (bezug umstaende { muster with leistungsbeschreibung := false }) =
      .nichtAbziehbar .rechnungMangelhaft := by
  decide

/-- **Frage:** Gegenbeispiel (lit d): Auf der Rechnung fehlt der Tag der Lieferung. Was meldet die Prüfung?
    **Antwort:** `.leistungsdatumFehlt` (§ 11 Abs 1 Z 3 lit d). Nach VwGH Ra 2026/13/0071 ist das ein
    Rechnungsmerkmal, dessen Fehlen eine formal mangelhafte Rechnung begründet; der Empfänger kann im
    Modell die Vorsteuer nicht abziehen. -/
theorem gegenbeispiel_leistungsdatum :
    mangel umstaende { muster with leistungsdatum := false } = [.leistungsdatumFehlt] ∧
    abzug (bezug umstaende { muster with leistungsdatum := false }) =
      .nichtAbziehbar .rechnungMangelhaft := by decide

/-- **Frage:** Gegenbeispiel (lit e): Die Rechnung weist das Entgelt nicht aus (nur den Gesamtbetrag).
    Folge?
    **Antwort:** `.entgeltFehlt`; bei der Kleinbetragsrechnung genügt das Entgelt samt Steuer in einer
    Summe (Abs 6 Z 4). Kein Vorsteuerabzug im Modell. -/
theorem gegenbeispiel_entgelt :
    mangel umstaende { muster with entgelt := false } = [.entgeltFehlt] ∧
    abzug (bezug umstaende { muster with entgelt := false }) = .nichtAbziehbar .rechnungMangelhaft := by
  decide

/-- **Frage:** Gegenbeispiel (lit e): Die Rechnung nennt weder den Steuersatz noch einen Hinweis auf eine
    Steuerbefreiung. Folge?
    **Antwort:** `.steuersatzFehlt`; auch bei der Kleinbetragsrechnung (Abs 6 Z 5). Kein Vorsteuerabzug im
    Modell. -/
theorem gegenbeispiel_steuersatz :
    mangel umstaende { muster with steuersatz := false } = [.steuersatzFehlt] ∧
    abzug (bezug umstaende { muster with steuersatz := false }) = .nichtAbziehbar .rechnungMangelhaft := by
  decide

/-- **Frage:** Gegenbeispiel (lit f): Die Rechnung nennt den Steuersatz, aber nicht den Steuerbetrag.
    Folge?
    **Antwort:** `.steuerbetragFehlt` (nur dieser, der Steuersatz ist ja da); bei der Kleinbetragsrechnung
    genügen Entgelt und Steuer in einer Summe. Kein Vorsteuerabzug im Modell. -/
theorem gegenbeispiel_steuerbetrag :
    mangel umstaende { muster with steuerbetrag := false } = [.steuerbetragFehlt] ∧
    abzug (bezug umstaende { muster with steuerbetrag := false }) = .nichtAbziehbar .rechnungMangelhaft := by
  decide

/-- **Frage:** Gegenbeispiel (lit g): Die Rechnung trägt kein Ausstellungsdatum. Folge?
    **Antwort:** `.ausstellungsdatumFehlt`; das Ausstellungsdatum verlangt auch die Kleinbetragsrechnung
    (Abs 6 einleitender Satz). Kein Vorsteuerabzug im Modell. -/
theorem gegenbeispiel_ausstellungsdatum :
    mangel umstaende { muster with ausstellungsdatum := false } = [.ausstellungsdatumFehlt] ∧
    abzug (bezug umstaende { muster with ausstellungsdatum := false }) =
      .nichtAbziehbar .rechnungMangelhaft := by decide

/-- **Frage:** Gegenbeispiel (lit h): Die Rechnung hat keine fortlaufende Nummer. Folge?
    **Antwort:** `.nummerFehlt`; bei der Kleinbetragsrechnung nicht verlangt. Kein Vorsteuerabzug im
    Modell. -/
theorem gegenbeispiel_nummer :
    mangel umstaende { muster with nummer := false } = [.nummerFehlt] ∧
    abzug (bezug umstaende { muster with nummer := false }) = .nichtAbziehbar .rechnungMangelhaft := by
  decide

/-- **Frage:** Gegenbeispiel 2 (lit i): Die UID des Leistenden fehlt. Ist das schon ein Mangel?
    **Antwort:** Ja, wenn der Unternehmer im Inland Leistungen erbringt, für die das Recht auf
    Vorsteuerabzug besteht (`.uidLeistenderFehlt`, lit i). Kein Vorsteuerabzug im Modell. -/
theorem gegenbeispiel_uid_leistender :
    mangel umstaende { muster with uidLeistender := false } = [.uidLeistenderFehlt] ∧
    abzug (bezug umstaende { muster with uidLeistender := false }) = .nichtAbziehbar .rechnungMangelhaft := by
  decide

/-- **Frage:** Gegenbeispiel 3: Die Rechnung hat keine fortlaufende Nummer und keine Anschrift des
    Empfängers. Was meldet die Prüfung?
    **Antwort:** `.empfaengerFehlt` und `.nummerFehlt` (lit b und h), in der Reihenfolge des Gesetzes. -/
theorem gegenbeispiel_nummer_empfaenger :
    mangel umstaende { muster with nummer := false, empfaenger := false } =
      [.empfaengerFehlt, .nummerFehlt] := by decide

/-- **Frage:** Gegenbeispiel 4: Es fehlen Entgelt, Steuersatz und Steuerbetrag. Was meldet die Prüfung?
    **Antwort:** Drei Mängel: `.entgeltFehlt`, `.steuersatzFehlt`, `.steuerbetragFehlt` (lit e und f). -/
theorem gegenbeispiel_betraege :
    mangel umstaende { muster with entgelt := false, steuersatz := false, steuerbetrag := false } =
      [.entgeltFehlt, .steuersatzFehlt, .steuerbetragFehlt] := by decide

/-- **Frage:** Gegenbeispiel 5: Ab welchem Betrag muss die UID des Empfängers auf der Rechnung stehen?
    **Antwort:** Ab einem Gesamtbetrag über 10 000 Euro (lit b Satz 2), wenn der Leistende im Inland
    sitzt und an einen Unternehmer für dessen Unternehmen liefert: 10 000 Euro genügen ohne, 10 000,01
    Euro nicht. -/
theorem gegenbeispiel_uid_empfaenger :
    mangel umstaende { muster with gesamtbetrag := 1000000 } = [] ∧
    mangel umstaende { muster with gesamtbetrag := 1000001 } = [.uidEmpfaengerFehlt] ∧
    mangel umstaende { muster with gesamtbetrag := 1000001, uidEmpfaenger := true } = [] := by decide

/-! ## Kleinbetragsrechnung -/

/-- Die vereinfachte Rechnung über 300 Euro: nur die Angaben des Abs 6 (ohne Nummer, Empfänger, UID). -/
def klein : Rechnung where
  gesamtbetrag := 30000
  empfaenger := false
  nummer := false
  steuerbetrag := false
  uidLeistender := false

/-- **Frage:** Reicht für eine Rechnung über 300 Euro eine Quittung mit Leistender, Leistung, Datum,
    Betrag samt Steuer und Steuersatz?
    **Antwort:** Ja (§ 11 Abs 6). Bis einschließlich 400 Euro; 400,01 Euro verlangen die vollen Angaben
    und derselbe Beleg ist dann mangelhaft (Empfänger, Steuerbetrag, Nummer und UID des Leistenden fehlen). -/
theorem kleinbetrag_genuegt :
    mangel umstaende klein = [] ∧
    mangel umstaende { klein with gesamtbetrag := 40000 } = [] ∧
    mangel umstaende { klein with gesamtbetrag := 40001 } =
      [.empfaengerFehlt, .steuerbetragFehlt, .nummerFehlt, .uidLeistenderFehlt] := by decide

/-- **Frage:** Ein Kleinunternehmer stellt eine Rechnung über 5 000 Euro mit nur den Angaben des
    Abs 6 aus. Genügt das?
    **Antwort:** Ja. Unternehmer, die die Steuerbefreiung des § 6 Abs 1 Z 27 in Anspruch nehmen,
    dürfen bei jedem Betrag vereinfacht abrechnen (Abs 6 Satz 1), außer bei Leistungen im übrigen
    Gemeinschaftsgebiet mit Steuerschuld des Empfängers und in den Sonderfällen (§ 19 Abs 1 zweiter Satz und
    Abs 1c, § 11 Abs 1 Z 2a, Art 11 Abs 5 des Anhangs); dort sind die vollen Angaben nötig. -/
theorem kleinunternehmer_vereinfacht :
    mangel { sonderfall := .keiner, kleinunternehmer := true } { klein with gesamtbetrag := 500000 } = [] ∧
    kleinbetrag { sonderfall := .keiner, kleinunternehmer := true, reverseChargeEu := true } { klein with gesamtbetrag := 500000 } =
      false := by decide

/-! ## Reverse Charge -/

/-- Eine Bauleistung an einen Bauunternehmer, Steuerschuld beim Empfänger (§ 19 Abs 1a). -/
def reverseUmstaende : Umstaende where
  sonderfall := .keiner
  anUnternehmer := true
  reverseCharge := true

/-- Die Rechnung dazu: UID des Empfängers, Hinweis auf die Steuerschuldnerschaft, kein Steuerbetrag. -/
def reverseRechnung : Rechnung where
  gesamtbetrag := 800000
  uidEmpfaenger := true
  hinweisSteuerschuldnerschaft := true
  steuerbetrag := false

/-- **Frage:** Wie sieht die Rechnung bei Steuerschuld des Empfängers aus (Bauleistung an einen
    Bauunternehmer), und was passiert, wenn trotzdem Umsatzsteuer ausgewiesen wird?
    **Antwort:** Sie nennt die UID des Empfängers und weist auf seine Steuerschuldnerschaft hin, ohne
    gesonderten Steuerausweis (§ 11 Abs 1a); die Prüfung ist bestanden. Weist sie dennoch Steuer aus, ist
    das ein Mangel; fehlt der Hinweis, ebenso. -/
theorem reverse_charge_rechnung :
    steuerschuldner { bauleistung := true, empfaengerUeblichBau := true } = .empfaenger ∧
    mangel reverseUmstaende reverseRechnung = [] ∧
    mangel reverseUmstaende { reverseRechnung with steuerbetrag := true } =
      [.steuerAusgewiesenTrotzReverseCharge] ∧
    mangel reverseUmstaende { reverseRechnung with hinweisSteuerschuldnerschaft := false } =
      [.hinweisSteuerschuldnerschaftFehlt] := by decide

/-- **Frage:** Gegenbeispiel Reverse Charge: Die Rechnung über die Bauleistung nennt die UID des
    Empfängers nicht. Folge?
    **Antwort:** `.uidEmpfaengerFehlt` (Abs 1a Satz 1), schon bei 8 000 Euro, nicht erst über 10 000 Euro.
    Im Modell bleibt der Vorsteuerabzug aus der geschuldeten Steuer trotzdem möglich: bei Reverse Charge
    verlangt `UStG.Vorsteuer.abzug` keine ordnungsgemäße Rechnung (§ 12 Abs 1 Z 3, im Modul
    `UStG.Vorsteuer` zitiert). -/
theorem gegenbeispiel_reverse_uid :
    mangel reverseUmstaende { reverseRechnung with uidEmpfaenger := false } = [.uidEmpfaengerFehlt] ∧
    abzug (bezug reverseUmstaende { reverseRechnung with uidEmpfaenger := false } 160000) =
      .abziehbar 160000 := by decide

/-- **Frage:** Gegenbeispiel Reverse Charge: Der Hinweis auf die Steuerschuldnerschaft fehlt. Folge?
    **Antwort:** `.hinweisSteuerschuldnerschaftFehlt` (Abs 1a Satz 1); wie oben bleibt der Abzug im Modell
    möglich. -/
theorem gegenbeispiel_reverse_hinweis :
    mangel reverseUmstaende { reverseRechnung with hinweisSteuerschuldnerschaft := false } =
      [.hinweisSteuerschuldnerschaftFehlt] ∧
    abzug (bezug reverseUmstaende { reverseRechnung with hinweisSteuerschuldnerschaft := false } 160000) =
      .abziehbar 160000 := by decide

/-- **Frage:** Gegenbeispiel Reverse Charge: Die Rechnung weist trotzdem Umsatzsteuer gesondert aus.
    Folge?
    **Antwort:** `.steuerAusgewiesenTrotzReverseCharge` (Abs 1a Satz 2: der gesonderte Steuerausweis ist
    nicht anzuwenden). Der Abzug im Modell bleibt möglich; ob der Aussteller die ausgewiesene Steuer
    zusätzlich schuldet (Abs 12), steht nur als Rechenfunktion in `UStG.Rechnung`. -/
theorem gegenbeispiel_reverse_steuerausweis :
    mangel reverseUmstaende { reverseRechnung with steuerbetrag := true } =
      [.steuerAusgewiesenTrotzReverseCharge] ∧
    abzug (bezug reverseUmstaende { reverseRechnung with steuerbetrag := true } 160000) =
      .abziehbar 160000 := by decide

/-- Vorsteuerabzug bei Reverse Charge: Der Empfänger zieht die geschuldete Steuer (1 600 Euro auf
    8 000 Euro) ab. -/
theorem reverse_charge_vorsteuer :
    abzug (bezug reverseUmstaende reverseRechnung 160000) = .abziehbar 160000 := by decide

/-! ## Die Checkliste: alle Pflichtangaben auf einen Blick -/

/-- Eine Zeile der Checkliste: die Pflichtangabe, ihre Norm und Bedingung, ob die Kleinbetragsrechnung sie
    auch verlangt, der zugehörige `Mangel` und das Gegenbeispiel als Satzname. `umst`, `voll` und `ohne`
    sind die Daten, an denen der Satz `checkliste_stimmt` jede Zeile gegen den Prüfer nachrechnet. -/
structure Pflicht where
  /-- Fundstelle in § 11 UStG 1994. -/
  norm : String
  /-- Die Angabe in Worten. -/
  angabe : String
  /-- Wann sie Pflicht ist (Schwelle, Voraussetzung). -/
  bedingung : String
  /-- Ob die Kleinbetragsrechnung (Abs 6) die Angabe auch verlangt, und wo es steht. -/
  kleinbetrag : Option String
  /-- Der Mangel, den die Prüfung meldet. -/
  art : Mangel
  /-- Name des Satzes mit dem Gegenbeispiel in diesem Modul. -/
  satz : String
  /-- Die Umstände, unter denen die Angabe Pflicht ist. -/
  umst : Umstaende
  /-- Eine Rechnung mit allen Angaben unter diesen Umständen. -/
  voll : Rechnung
  /-- Dieselbe Rechnung ohne die Angabe. -/
  ohne : Rechnung
  /-- Gegenprobe zur Bedingung: Umstände und Rechnung, unter denen die Angabe nicht Pflicht ist; die Prüfung
      meldet dann keinen Mangel. `none` bei Angaben, die immer Pflicht sind. -/
  gegenprobe : Option (Umstaende × Rechnung)

/-- Alle Pflichtangaben einer Rechnung nach § 11 Abs 1 Z 3 und Abs 1a UStG 1994, in der Reihenfolge des
    Gesetzes. Die Kleinbetragsrechnung nach Abs 6 verlangt nur die Zeilen mit `kleinbetrag = some _`. -/
def checkliste : List Pflicht :=
  [ { norm := "§ 11 Abs 1 Z 3 lit a", angabe := "Name und Anschrift des leistenden Unternehmers"
      bedingung := "immer", kleinbetrag := some "Abs 6 Z 1", art := .leistenderFehlt
      satz := "gegenbeispiel_leistender", umst := umstaende, voll := muster
      ohne := { muster with leistender := false }
      gegenprobe := none },
    { norm := "§ 11 Abs 1 Z 3 lit b Satz 1", angabe := "Name und Anschrift des Abnehmers bzw. Empfängers"
      bedingung := "immer (außer bei der Kleinbetragsrechnung, Abs 6)"
      kleinbetrag := none, art := .empfaengerFehlt
      satz := "gegenbeispiel_empfaenger", umst := umstaende, voll := muster
      ohne := { muster with empfaenger := false }
      gegenprobe := none },
    { norm := "§ 11 Abs 1 Z 3 lit b Satz 2", angabe := "UID des Leistungsempfängers"
      bedingung := "Gesamtbetrag über 10 000 Euro, Leistender mit Sitz im Inland, Umsatz an einen Unternehmer für dessen Unternehmen"
      kleinbetrag := none, art := .uidEmpfaengerFehlt
      satz := "gegenbeispiel_uid_empfaenger", umst := umstaende
      voll := { muster with gesamtbetrag := 1000001, uidEmpfaenger := true }
      ohne := { muster with gesamtbetrag := 1000001 }
      gegenprobe := some ({ umstaende with leistenderInland := false }, { muster with gesamtbetrag := 1000001 }) },
    { norm := "§ 11 Abs 1 Z 3 lit c", angabe := "Menge und handelsübliche Bezeichnung bzw. Art und Umfang der Leistung"
      bedingung := "immer", kleinbetrag := some "Abs 6 Z 2", art := .leistungsbeschreibungFehlt
      satz := "gegenbeispiel_leistungsbeschreibung", umst := umstaende, voll := muster
      ohne := { muster with leistungsbeschreibung := false }
      gegenprobe := none },
    { norm := "§ 11 Abs 1 Z 3 lit d", angabe := "Tag der Lieferung oder Leistung bzw. Leistungszeitraum"
      bedingung := "immer (VwGH Ra 2026/13/0071)", kleinbetrag := some "Abs 6 Z 3"
      art := .leistungsdatumFehlt
      satz := "gegenbeispiel_leistungsdatum", umst := umstaende, voll := muster
      ohne := { muster with leistungsdatum := false }
      gegenprobe := none },
    { norm := "§ 11 Abs 1 Z 3 lit e", angabe := "Entgelt für die Lieferung oder Leistung"
      bedingung := "immer", kleinbetrag := some "Abs 6 Z 4: Entgelt und Steuer in einer Summe"
      art := .entgeltFehlt
      satz := "gegenbeispiel_entgelt", umst := umstaende, voll := muster
      ohne := { muster with entgelt := false }
      gegenprobe := none },
    { norm := "§ 11 Abs 1 Z 3 lit e", angabe := "anzuwendender Steuersatz (bei Steuerbefreiung: Hinweis darauf)"
      bedingung := "immer", kleinbetrag := some "Abs 6 Z 5", art := .steuersatzFehlt
      satz := "gegenbeispiel_steuersatz", umst := umstaende, voll := muster
      ohne := { muster with steuersatz := false }
      gegenprobe := none },
    { norm := "§ 11 Abs 1 Z 3 lit f", angabe := "auf das Entgelt entfallender Steuerbetrag"
      bedingung := "nicht bei Steuerschuld des Empfängers (Abs 1a Satz 2), innergemeinschaftlicher Lieferung, neuem Fahrzeug oder Dreiecksgeschäft (Lesart)", kleinbetrag := none
      art := .steuerbetragFehlt
      satz := "gegenbeispiel_steuerbetrag", umst := umstaende, voll := muster
      ohne := { muster with steuerbetrag := false }
      gegenprobe := some (reverseUmstaende, reverseRechnung) },
    { norm := "§ 11 Abs 1 Z 3 lit g", angabe := "Ausstellungsdatum"
      bedingung := "immer", kleinbetrag := some "Abs 6 einleitender Satz"
      art := .ausstellungsdatumFehlt
      satz := "gegenbeispiel_ausstellungsdatum", umst := umstaende, voll := muster
      ohne := { muster with ausstellungsdatum := false }
      gegenprobe := none },
    { norm := "§ 11 Abs 1 Z 3 lit h", angabe := "fortlaufende Nummer, einmalig vergeben"
      bedingung := "immer", kleinbetrag := none, art := .nummerFehlt
      satz := "gegenbeispiel_nummer", umst := umstaende, voll := muster
      ohne := { muster with nummer := false }
      gegenprobe := none },
    { norm := "§ 11 Abs 1 Z 3 lit i", angabe := "UID des leistenden Unternehmers"
      bedingung := "Leistender erbringt im Inland Umsätze mit Recht auf Vorsteuerabzug; ebenso innergemeinschaftliche Lieferung (ohne neues Fahrzeug) und Dreiecksgeschäft", kleinbetrag := none
      art := .uidLeistenderFehlt
      satz := "gegenbeispiel_uid_leistender", umst := umstaende, voll := muster
      ohne := { muster with uidLeistender := false }
      gegenprobe := some ({ umstaende with vorsteuerabzugsrecht := false }, { muster with uidLeistender := false }) },
    { norm := "§ 11 Abs 1a Satz 1", angabe := "UID des Leistungsempfängers bei Reverse Charge"
      bedingung := "Leistungsempfänger schuldet die Steuer (§ 19 Abs 1 zweiter Satz, 1a bis 1e); ohne Betragsgrenze; ebenso innergemeinschaftliche Lieferung (ohne neues Fahrzeug) und Dreiecksgeschäft"
      kleinbetrag := some "Abs 1a; Lesart des Modells: Abs 6 nimmt Abs 1a nicht aus"
      art := .uidEmpfaengerFehlt
      satz := "gegenbeispiel_reverse_uid", umst := reverseUmstaende, voll := reverseRechnung
      ohne := { reverseRechnung with uidEmpfaenger := false }
      gegenprobe := some ({ sonderfall := .keiner, anUnternehmer := true }, { reverseRechnung with uidEmpfaenger := false, steuerbetrag := true }) },
    { norm := "§ 11 Abs 1a Satz 1", angabe := "Hinweis auf die Steuerschuldnerschaft des Leistungsempfängers"
      bedingung := "Leistungsempfänger schuldet die Steuer; ebenso beim Dreiecksgeschäft", kleinbetrag := some "Abs 1a; Lesart wie oben"
      art := .hinweisSteuerschuldnerschaftFehlt
      satz := "gegenbeispiel_reverse_hinweis", umst := reverseUmstaende, voll := reverseRechnung
      ohne := { reverseRechnung with hinweisSteuerschuldnerschaft := false }
      gegenprobe := some ({ sonderfall := .keiner, anUnternehmer := true }, { reverseRechnung with hinweisSteuerschuldnerschaft := false, steuerbetrag := true }) },
    { norm := "§ 11 Abs 1a Satz 2", angabe := "kein gesonderter Steuerausweis"
      bedingung := "Leistungsempfänger schuldet die Steuer", kleinbetrag := some "Abs 1a; Lesart wie oben"
      art := .steuerAusgewiesenTrotzReverseCharge
      satz := "gegenbeispiel_reverse_steuerausweis", umst := reverseUmstaende, voll := reverseRechnung
      ohne := { reverseRechnung with steuerbetrag := true }
      gegenprobe := some ({ sonderfall := .keiner, anUnternehmer := true }, { reverseRechnung with steuerbetrag := true }) } ]

/-- Die Rechnung `r` als Kleinbetragsrechnung über 300 Euro (statt ihres Gesamtbetrags). -/
def alsKlein (r : Rechnung) : Rechnung := { r with gesamtbetrag := 30000 }

/-- Eine Zeile der Checkliste stimmt mit dem Prüfer überein: Die Rechnung mit allen Angaben hat keinen
    Mangel, dieselbe Rechnung ohne die Angabe genau den Mangel der Zeile, und als Kleinbetragsrechnung
    über 300 Euro hat sie diesen Mangel genau dann, wenn die Zeile `kleinbetrag = some _` hat. -/
def Pflicht.stimmt (e : Pflicht) : Bool :=
  !UStG.Rechnung.kleinbetrag e.umst e.voll && !UStG.Rechnung.kleinbetrag e.umst e.ohne &&
    decide (mangel e.umst e.voll = []) && decide (mangel e.umst e.ohne = [e.art]) &&
    decide (mangel e.umst (alsKlein e.ohne) = if e.kleinbetrag.isSome then [e.art] else []) &&
    (match e.gegenprobe with
      | some (u, r) => decide (mangel u r = [])
      | none => true)

/-- Jede Zeile der Checkliste stimmt mit dem Prüfer `mangel` überein: Mangel, Gegenbeispiel-Daten, die Spalte
    „Kleinbetrag“ und die Gegenprobe zur Bedingung (ohne die Bedingung kein Mangel) sind nachgerechnet.
    Das ist eine Übereinstimmung mit dem Modell, nicht mit dem Gesetz; die Textspalten (`norm`, `bedingung`
    und die Fundstellen in `kleinbetrag`) prüft kein Satz. -/
theorem checkliste_stimmt : checkliste.all Pflicht.stimmt = true := by decide

/-- Die Nachrechnung ist kein Freifahrtschein: Jede Zeile mit falschem Mangel, falscher Spalte
    „Kleinbetrag“ oder falscher Gegenprobe besteht sie nicht. -/
theorem checkliste_prueft_wirklich :
    ∀ e ∈ checkliste,
      Pflicht.stimmt { e with art := if e.art == .nummerFehlt then .entgeltFehlt else .nummerFehlt } = false ∧
      Pflicht.stimmt { e with kleinbetrag := if e.kleinbetrag.isSome then none else some "" } = false ∧
      Pflicht.stimmt { e with gegenprobe := some (e.umst, e.ohne) } = false := by decide

/-- Bedingte Pflichten haben eine Gegenprobe, unbedingte keine: UID des Empfängers (lit b Satz 2), Steuerbetrag
    (lit f), UID des Leistenden (lit i) und die drei Zeilen zu Abs 1a. -/
theorem checkliste_gegenproben :
    checkliste.map (fun e => e.gegenprobe.isSome) =
      [false, false, true, false, false, false, false, true, false, false, true, true, true, true] := by decide

/-- Die Checkliste enthält jeden Mangel mindestens einmal, es gibt also zu jeder Art von Mangel eine
    Zeile mit Gegenbeispiel. -/
theorem checkliste_deckt_alle_maengel :
    ∀ m : Mangel, m ∈ checkliste.map (·.art) := by
  intro m
  cases m <;> decide

/-- Die Checkliste hat vierzehn Zeilen: elf Pflichtangaben des Abs 1 Z 3 und drei Anforderungen des
    Abs 1a. -/
theorem checkliste_laenge : checkliste.length = 14 := by decide

/-! ## Der Bericht -/

/-- Betrag in Cent als „1200,00 Euro“. -/
def euro (c : Nat) : String :=
  s!"{c / 100},{if c % 100 < 10 then "0" else ""}{c % 100} Euro"

/-- Beträge werden mit zwei Nachkommastellen geschrieben (200,05 Euro, nicht 200,5 Euro). -/
theorem euro_beispiele :
    euro 20005 = "200,05 Euro" ∧ euro 20050 = "200,50 Euro" ∧ euro 20000 = "200,00 Euro" := by decide

/-- Der Mangel in Worten. -/
def mangelText : Mangel → String
  | .leistenderFehlt => "Name und Anschrift des leistenden Unternehmers fehlen."
  | .empfaengerFehlt => "Name und Anschrift des Empfängers fehlen."
  | .uidEmpfaengerFehlt => "Die UID des Leistungsempfängers fehlt."
  | .leistungsbeschreibungFehlt => "Menge und Bezeichnung bzw. Art und Umfang der Leistung fehlen."
  | .leistungsdatumFehlt => "Der Tag der Lieferung oder der Leistungszeitraum fehlt."
  | .entgeltFehlt => "Das Entgelt fehlt."
  | .steuersatzFehlt => "Der Steuersatz (oder der Hinweis auf die Steuerbefreiung) fehlt."
  | .steuerbetragFehlt => "Der Steuerbetrag fehlt."
  | .ausstellungsdatumFehlt => "Das Ausstellungsdatum fehlt."
  | .nummerFehlt => "Die fortlaufende Nummer fehlt."
  | .uidLeistenderFehlt => "Die UID des leistenden Unternehmers fehlt."
  | .hinweisSteuerschuldnerschaftFehlt => "Der Hinweis auf die Steuerschuldnerschaft des Empfängers fehlt."
  | .steuerAusgewiesenTrotzReverseCharge => "Die Steuer ist gesondert ausgewiesen, obwohl der Empfänger sie schuldet."

/-- Die Norm des Mangels. -/
def mangelNorm : Mangel → String
  | .leistenderFehlt => "§ 11 Abs 1 Z 3 lit a UStG"
  | .empfaengerFehlt => "§ 11 Abs 1 Z 3 lit b UStG"
  | .uidEmpfaengerFehlt => "§ 11 Abs 1 Z 3 lit b Satz 2 bzw. Abs 1a UStG"
  | .leistungsbeschreibungFehlt => "§ 11 Abs 1 Z 3 lit c UStG"
  | .leistungsdatumFehlt => "§ 11 Abs 1 Z 3 lit d UStG (VwGH Ra 2026/13/0071)"
  | .entgeltFehlt => "§ 11 Abs 1 Z 3 lit e UStG"
  | .steuersatzFehlt => "§ 11 Abs 1 Z 3 lit e UStG"
  | .steuerbetragFehlt => "§ 11 Abs 1 Z 3 lit f UStG"
  | .ausstellungsdatumFehlt => "§ 11 Abs 1 Z 3 lit g UStG"
  | .nummerFehlt => "§ 11 Abs 1 Z 3 lit h UStG"
  | .uidLeistenderFehlt => "§ 11 Abs 1 Z 3 lit i UStG"
  | .hinweisSteuerschuldnerschaftFehlt => "§ 11 Abs 1a Satz 1 UStG"
  | .steuerAusgewiesenTrotzReverseCharge => "§ 11 Abs 1a Satz 2 UStG"

/-- Der Grund, aus dem der Vorsteuerabzug entfällt, in Worten. -/
def grundText : Grund → String
  | .nichtImInland => "Leistung nicht im Inland"
  | .nurAufGrundRechnung => "Steuer wird nur auf Grund der Rechnung geschuldet"
  | .nichtFuerUnternehmen => "unter 10 % unternehmerisch"
  | .keineAbzugsfaehigenAusgaben => "keine abzugsfähigen Ausgaben"
  | .personenkraftwagen => "Personenkraftwagen"
  | .rechnungMangelhaft => "die Rechnung ist formal mangelhaft"
  | .zahlungFehlt => "Zahlung fehlt"

/-- Die Spalte „Kleinbetrag“ in Worten. -/
def kleinText : Option String → String
  | some n => s!"verlangt ({n})"
  | none => "nicht verlangt (Abs 6)"

/-- Die Checkliste als Text: je Pflichtangabe Norm, Bedingung, Kleinbetrag, Mangel und Gegenbeispiel. -/
def checklisteText : String :=
  let zeile (i : Nat) (e : Pflicht) : String :=
    String.intercalate "\n"
      [s!"[{i + 1}] {e.angabe}",
       s!"    Norm:           {e.norm}",
       s!"    Pflicht, wenn:  {e.bedingung}",
       s!"    Kleinbetrag:    {kleinText e.kleinbetrag}",
       s!"    Mangel:         {((repr e.art).pretty).replace "AustrianLawLean.UStG.Rechnung." ""}",
       s!"    Gegenbeispiel:  {e.satz}"]
  String.intercalate "\n\n" (checkliste.zipIdx.map fun (e, i) => zeile i e)

/-- Der UStG-Teil des Berichts: Prüfstufe, Mängel und die Folge für den Vorsteuerabzug des Empfängers. -/
def ustgTeil (b : Bezug) : List String :=
  let ms := mangel b.umstaende b.rechnung
  let stufe := if kleinbetrag b.umstaende b.rechnung then "Kleinbetragsrechnung (Abs 6)" else "volle Rechnung (Abs 1 Z 3, Abs 1a)"
  let folge := match abzug b with
    | .abziehbar x => s!"Der Empfänger kann {euro x} Vorsteuer abziehen."
    | .nichtAbziehbar g => s!"Der Empfänger kann keine Vorsteuer abziehen: {grundText g}."
    | .nichtModelliert => "Aus dieser Rechnung ohne gesondert ausgewiesene Steuer prüft das Modell keinen Vorsteuerabzug."
    | .eingabeWiderspruechlich => "Die Angaben zum Umsatz schließen einander aus; über den Vorsteuerabzug sagt das Modell nichts."
  ["A. UStG 1994 § 11 (Folge: Vorsteuerabzug des Empfängers, § 12)",
   s!"   Prüfstufe: {stufe}.",
   s!"   Mängel: {if ms.isEmpty then "keine" else toString ms.length}."] ++
  (ms.zipIdx.map fun (m, i) => s!"   [{i + 1}] {mangelText m} ({mangelNorm m})") ++
  [s!"   Folge: {folge}"]

/-- Die Firmenbuch- und Schriftstückdaten der Rechnung für § 14 UGB. -/
structure UgbDaten where
  unternehmer : UGB.Geschaeftsbriefe.Unternehmer
  schriftstueck : UGB.Geschaeftsbriefe.Schriftstueck
  angaben : UGB.Geschaeftsbriefe.Angaben

/-- Die Angabe, die nach § 14 UGB fehlt, in Worten. -/
def fehltText : UGB.Geschaeftsbriefe.Fehlt → String
  | .firma => "die Firma"
  | .rechtsform => "die Rechtsform"
  | .sitz => "der Sitz"
  | .firmenbuchnummer => "die Firmenbuchnummer"
  | .firmenbuchgericht => "das Firmenbuchgericht"
  | .liquidationshinweis => "der Hinweis auf die Liquidation"
  | .vollhafter => "die Angaben über die unbeschränkt haftenden Gesellschafter"
  | .name => "der Name des Einzelunternehmers"
  | .kapital => "das Grund- bzw. Stammkapital"
  | .ausstehendeEinlagen => "der Gesamtbetrag der ausstehenden Einlagen"
  | .zweigFirma => "die Firma der Zweigniederlassung"
  | .zweigFirmenbuchnummer => "die Firmenbuchnummer der Zweigniederlassung"
  | .zweigFirmenbuchgericht => "das Firmenbuchgericht der Zweigniederlassung"

/-- Der UGB-Teil des Berichts: Ergebnis nach § 14 UGB und seine Folge, getrennt vom UStG. -/
def ugbTeil (d : UgbDaten) : List String :=
  let kopf := "B. UGB § 14 (Lesart: Rechnung als Geschäftsbrief an einen bestimmten Empfänger, kein Vordruck; Folge: Zwangsstrafe des Firmenbuchgerichts, Abs 5; nicht der Vorsteuerabzug)"
  match UGB.Geschaeftsbriefe.pruefe d.unternehmer d.schriftstueck d.angaben with
  | .nichtErfasst => [kopf, "   Ergebnis: von § 14 Abs 1 UGB nicht erfasst (der Text sagt hier nichts weiter)."]
  | .ausgenommen => [kopf, "   Ergebnis: ausgenommen (§ 14 Abs 4 UGB: Vordruck-Mitteilung)."]
  | .vollstaendig => [kopf, "   Ergebnis: alle verlangten Angaben stehen auf der Rechnung."]
  | .offen _ => [kopf, "   Ergebnis: offen (eine Wertung ist nicht entschieden oder die Rechtsform ist nicht modelliert)."]
  | .mangelhaft f fo =>
    [kopf, s!"   Ergebnis: {f.length} {if f.length == 1 then "Angabe fehlt" else "Angaben fehlen"}."] ++
    (f.zipIdx.map fun (x, i) => s!"   [{i + 1}] Es fehlt {fehltText x} (§ 14 Abs 1 bis 3 UGB, NOR40263725).") ++
    [match fo with
     | .zwangsstrafeGegenUnternehmer => "   Folge: Das Firmenbuchgericht hat den Unternehmer durch eine Zwangsstrafe anzuhalten (§ 14 Abs 5 UGB)."
     | .zwangsstrafeGegenOrgan => "   Folge: Das Firmenbuchgericht hat die Mitglieder des vertretungsbefugten Organs durch eine Zwangsstrafe anzuhalten (§ 14 Abs 5 UGB)."
     | .zwangsstrafeGegenVertreterZweigniederlassung => "   Folge: Das Firmenbuchgericht hat die für die Zweigniederlassung vertretungsbefugten Personen durch eine Zwangsstrafe anzuhalten (§ 14 Abs 5 UGB)."]

/-- Die Zeilen des Berichts über eine Rechnung: zuerst das UStG (Folge Vorsteuerabzug), dann das UGB (andere
    Folge). -/
def berichtZeilen (titel : String) (b : Bezug) (d : UgbDaten) : List String :=
  [s!"PRÜFBERICHT: {titel}", s!"Gesamtbetrag: {euro b.rechnung.gesamtbetrag}, ausgewiesene Steuer: {euro b.steuer}.", ""] ++
    ustgTeil b ++ [""] ++ ugbTeil d ++
    ["", "Keine Rechtsauskunft. Die Prüfung nennt fehlende Angaben; sie sagt nicht, wie ein Gericht oder das Finanzamt entscheidet."]

/-- Der Bericht über eine Rechnung als Text. -/
def bericht (titel : String) (b : Bezug) (d : UgbDaten) : String :=
  String.intercalate "\n" (berichtZeilen titel b d)

/-! ## § 14 UGB: Firmenbuchangaben der Musterrechnung -/

/-- Der Aussteller: eine GmbH mit Eintragung im Firmenbuch (Abs 1), ohne Liquidation und ohne ausstehende
    Einlagen. -/
def musterUnternehmer : UGB.Geschaeftsbriefe.Unternehmer := UGB.Geschaeftsbriefe.unternehmerVon .gmbh

/-- Die Musterrechnung als Geschäftsbrief an einen bestimmten Empfänger (Lesart; keine Rechtsprechung
    gefunden), kein Vordruck, keine Kapitalangaben. -/
def musterSchriftstueck : UGB.Geschaeftsbriefe.Schriftstueck := UGB.Geschaeftsbriefe.brief

/-- Die Firmenbuchangaben auf der Musterrechnung: Firma, Rechtsform, Sitz, Firmenbuchnummer und
    Firmenbuchgericht (Abs 1). -/
def musterAngaben : UGB.Geschaeftsbriefe.Angaben := UGB.Geschaeftsbriefe.alleAngaben

/-- Die Muster-Rechnung samt Firmenbuchangaben für den Bericht. -/
def musterUgb : UgbDaten where
  unternehmer := musterUnternehmer
  schriftstueck := musterSchriftstueck
  angaben := musterAngaben

/-- Der UGB-Teil des Berichts hat je Ergebnis die Überschrift und die erwartete Zahl von Zeilen:
    nicht erfasst, ausgenommen und vollständig je zwei, mangelhaft mit n Angaben n + 3. -/
theorem ugbTeil_zeilen :
    (ugbTeil { unternehmer := { musterUnternehmer with eingetragen := false },
               schriftstueck := musterSchriftstueck, angaben := musterAngaben }).length = 2 ∧
    (ugbTeil { unternehmer := musterUnternehmer, schriftstueck := { musterSchriftstueck with vordruck := .ja },
               angaben := { musterAngaben with firma := false } }).length = 2 ∧
    (ugbTeil musterUgb).length = 2 ∧
    (ugbTeil { musterUgb with angaben := { musterAngaben with firma := false } }).length = 4 ∧
    (ugbTeil { musterUgb with angaben := { musterAngaben with firma := false, sitz := false } }).length = 5 ∧
    (ugbTeil musterUgb).head? =
      some "B. UGB § 14 (Lesart: Rechnung als Geschäftsbrief an einen bestimmten Empfänger, kein Vordruck; Folge: Zwangsstrafe des Firmenbuchgerichts, Abs 5; nicht der Vorsteuerabzug)" := by
  decide

/-- Der Bericht beginnt mit der Zeile „PRÜFBERICHT“ (daran trennt die Webseite die Berichte), nennt dann den
    Gesamtbetrag, zeigt Teil A und Teil B und endet mit dem Hinweis „Keine Rechtsauskunft“. Die Musterrechnung
    hat 3 Kopfzeilen, 4 Zeilen für das UStG, 1 Leerzeile, 2 Zeilen für das UGB und 2 Schlusszeilen. -/
theorem bericht_rahmen :
    (berichtZeilen "T" (bezug umstaende muster) musterUgb).length = 3 + 4 + 1 + 2 + 2 ∧
    (berichtZeilen "T" (bezug umstaende muster) musterUgb).head? = some "PRÜFBERICHT: T" ∧
    (berichtZeilen "T" (bezug umstaende muster) musterUgb).getLast? =
      some "Keine Rechtsauskunft. Die Prüfung nennt fehlende Angaben; sie sagt nicht, wie ein Gericht oder das Finanzamt entscheidet." ∧
    (berichtZeilen "T" (bezug umstaende muster) musterUgb)[2]? = some "" ∧
    (berichtZeilen "T" (bezug umstaende muster) musterUgb)[7]? = some "" := by
  decide

/-- **Frage:** Besteht die Musterrechnung (eine GmbH) auch die Prüfung nach § 14 UGB?
    **Antwort:** Ja. Sie nennt Firma, Rechtsform, Sitz, Firmenbuchnummer und Firmenbuchgericht (Abs 1);
    Kapitalangaben macht sie nicht, daher sind auch keine nach Abs 2 nötig. -/
theorem muster_ugb_vollstaendig :
    UGB.Geschaeftsbriefe.pruefe musterUnternehmer musterSchriftstueck musterAngaben = .vollstaendig := by
  decide

/-- **Frage:** Gegenbeispiel: Auf der Musterrechnung fehlt die Firmenbuchnummer. Was folgt daraus, und
    ändert sich etwas am Vorsteuerabzug des Empfängers?
    **Antwort:** Nach § 14 Abs 1 UGB fehlt eine Pflichtangabe; die Folge steht in Abs 5: Das
    Firmenbuchgericht hat die Mitglieder des vertretungsbefugten Organs durch eine Zwangsstrafe
    anzuhalten. An § 11 UStG ändert das im Modell nichts: Die Rechnung bleibt ordnungsgemäß, der
    Vorsteuerabzug von 200 Euro bleibt. Die beiden Vorschriften haben verschiedene Folgen. -/
theorem gegenbeispiel_firmenbuchnummer :
    UGB.Geschaeftsbriefe.pruefe musterUnternehmer musterSchriftstueck
        { musterAngaben with firmenbuchnummer := false } =
      .mangelhaft [.firmenbuchnummer] .zwangsstrafeGegenOrgan ∧
    mangel umstaende muster = [] ∧
    abzug (bezug umstaende muster) = .abziehbar 20000 := by decide

/-- Umgekehrt: Fehlt der Rechnung eine UStG-Angabe, aber nicht die Firmenbuchangabe, ist § 14 UGB
    erfüllt, und der Vorsteuerabzug fällt trotzdem weg. -/
theorem gegenbeispiel_nur_ustg :
    UGB.Geschaeftsbriefe.pruefe musterUnternehmer musterSchriftstueck musterAngaben = .vollstaendig ∧
    abzug (bezug umstaende { muster with leistungsdatum := false }) =
      .nichtAbziehbar .rechnungMangelhaft := by decide

/-! ## Formular und Berichte der Webseite -/

/-- Hilfsfunktion: Wertung als Text (`ja`, `nein`, `offen`). -/
def wertungText : Grundlagen.Wertung.Wertung → String
  | .ja => "ja"
  | .nein => "nein"
  | .offen => "offen"

/-- Die Rechtsform nach § 14 UGB als Text. -/
def rechtsformText : UGB.Geschaeftsbriefe.Rechtsform → String
  | .einzelunternehmer => "Einzelunternehmer"
  | .offeneGesellschaft => "Offene Gesellschaft (OG)"
  | .kommanditgesellschaft => "Kommanditgesellschaft (KG)"
  | .gmbh => "GmbH"
  | .aktiengesellschaft => "AG"
  | .sonstige => "sonstige Rechtsform"

/-- Die Schriftstückart nach § 14 UGB als Text. -/
def schriftstueckArtText : UGB.Geschaeftsbriefe.Art → String
  | .geschaeftsbrief => "Geschäftsbrief"
  | .bestellschein => "Bestellschein"
  | .webseite => "Webseite"

/-- Der Sonderfall des Ausschlusses der vereinfachten Rechnung im Text der Rechnung. -/
def sonderfallText : Sonderfall → String
  | .keiner => "keiner"
  | .paragraf19Abs1Satz2 => "Leistung nach § 19 Abs 1 zweiter Satz"
  | .paragraf19Abs1c => "Lieferung nach § 19 Abs 1c"
  | .innergemeinschaftlicheLieferung => "innergemeinschaftliche Lieferung"
  | .neuesFahrzeug => "innergemeinschaftliche Lieferung eines neuen Fahrzeugs"
  | .versandhandel => "innergemeinschaftlicher Versandhandel"
  | .dreiecksgeschaeft => "Dreiecksgeschäft"
  | .einfuhrVersandhandelLitA auch =>
    "Einfuhr-Versandhandel lit a, Schlussteil " ++ (if auch then "angewendet" else "nicht angewendet")
  | .einfuhrVersandhandelLitB => "Einfuhr-Versandhandel lit b"

/-- Die Prüfstufe der Rechnung im Text, abgeleitet mit derselben Funktion `kleinbetrag` wie in `ustgTeil`. -/
def stufenText (u : Umstaende) (r : Rechnung) : String :=
  if kleinbetrag u r then "Kleinbetragsrechnung (Abs 6)" else "volle Rechnung (Abs 1 Z 3, Abs 1a)"

/-- **Abgleich mit dem Prüfer:** Die Prüfstufenzeile des Berichts (zweite Zeile von `ustgTeil`) nennt für jeden Bezug
    genau die Stufe, die `stufenText` im Dokumenttext nennt, und „Kleinbetragsrechnung“ steht genau dann in beiden,
    wenn `kleinbetrag` gilt. -/
theorem stufenText_kleinbetrag (b : Bezug) :
    (ustgTeil b)[1]? = some s!"   Prüfstufe: {stufenText b.umstaende b.rechnung}." ∧
    (stufenText b.umstaende b.rechnung == "Kleinbetragsrechnung (Abs 6)") = kleinbetrag b.umstaende b.rechnung := by
  unfold ustgTeil stufenText
  cases kleinbetrag b.umstaende b.rechnung <;> simp

/-- Ein Fahrzeug im Zusammenhang mit dem Bezug in Worten (§ 12 Abs 2 Z 2 lit b, Z 2a UStG). -/
def fahrzeugText : UStG.Vorsteuer.Fahrzeug → String
  | .keines => "kein Pkw, Kombi oder Kraftrad"
  | .pkw => "Pkw, Kombi oder Kraftrad"
  | .pkwAusnahme => "Pkw mit Ausnahme (Z 2 lit b)"
  | .nullEmission => "Pkw ohne CO2-Ausstoß (Z 2a)"

/-- Die Rechtsform ist OG oder KG (nur dort sind die Vollhafter-Angaben erheblich, `UGB.Geschaeftsbriefe.fehlend`). -/
private def istPersonengesellschaft (r : UGB.Geschaeftsbriefe.Rechtsform) : Bool :=
  r == .offeneGesellschaft || r == .kommanditgesellschaft

/-- Hilfsfunktion: vorhanden oder fehlt. -/
private def vorh (b : Bool) (ja nein : String) : String := if b then ja else nein

/-- Die Rechnung als Text, erzeugt direkt aus `Bezug` (Umstände, UStG-Rechnungsangaben, Steuer) und `UgbDaten`
    (Unternehmer, Schriftstück samt Wertungen, § 14-UGB-Angaben; Issue #903). Jedes Feld, das `ustgTeil` oder
    `ugbTeil` liest, kommt im Text vor. -/
def formularText (titel : String) (b : Bezug) (d : UgbDaten) : String :=
  let r := b.rechnung
  let u := b.umstaende
  let un := d.unternehmer
  let sc := d.schriftstueck
  let ag := d.angaben
  let ugbPflicht :=
    String.intercalate ", "
      [vorh ag.firma "Firma: genannt" "Firma: fehlt",
       vorh ag.rechtsform "Rechtsform: genannt" "Rechtsform: fehlt",
       vorh ag.sitz "Sitz: genannt" "Sitz: fehlt",
       vorh ag.firmenbuchnummer "Firmenbuchnummer: genannt" "Firmenbuchnummer: fehlt",
       vorh ag.firmenbuchgericht "Firmenbuchgericht: genannt" "Firmenbuchgericht: fehlt"]
  let ugbZusatz :=
    String.intercalate ", "
      [vorh ag.liquidationshinweis "Liquidationshinweis: vorhanden" "Liquidationshinweis: keiner",
       vorh ag.vollhafter "Vollhafter-Angaben: vorhanden" "Vollhafter-Angaben: keine",
       vorh ag.name "Name Einzelunternehmer: genannt" "Name Einzelunternehmer: keiner",
       vorh ag.kapital "Kapital: genannt" "Kapital: keines",
       vorh ag.ausstehendeEinlagen "ausstehende Einlagen: genannt" "ausstehende Einlagen: keine",
       vorh ag.zweigFirma "Zweigniederlassung Firma: genannt" "Zweigniederlassung Firma: keine",
       vorh ag.zweigFirmenbuchnummer "Zweigniederlassung FN: genannt" "Zweigniederlassung FN: keine",
       vorh ag.zweigFirmenbuchgericht "Zweigniederlassung Gericht: genannt" "Zweigniederlassung Gericht: keines"]
  let nichtErheblich := "bei dieser Rechtsform nicht erheblich"
  let vollhafterText :=
    if istPersonengesellschaft un.rechtsform then s!"Vollhafter natürliche Person ({vorh un.vollhafterNatuerlichePerson "ja" "nein"})"
    else s!"Vollhafter natürliche Person: {nichtErheblich}"
  let nameText :=
    if un.rechtsform == .einzelunternehmer then s!"Name ≠ Firma ({vorh un.nameUnterscheidetSichVonFirma "ja" "nein"})"
    else s!"Name ≠ Firma: {nichtErheblich}"
  let einlagenText :=
    if un.rechtsform == .gmbh || un.rechtsform == .aktiengesellschaft then s!"Einlagen ausstehend ({vorh un.einlagenAusstehend "ja" "nein"})"
    else s!"Einlagen ausstehend: {nichtErheblich}"
  String.intercalate "\n"
    [s!"RECHNUNG ({titel})",
     s!"Prüfstufe (§ 11 UStG): {stufenText u r}.",
     s!"Aussteller (§ 11 Abs 1 Z 3 lit a, i): {vorh r.leistender "Name und Anschrift vorhanden" "Name und Anschrift fehlen"}; {vorh r.uidLeistender "UID des Leistenden vorhanden" "UID des Leistenden fehlt"}.",
     s!"Empfänger (§ 11 Abs 1 Z 3 lit b): {vorh r.empfaenger "Name und Anschrift vorhanden" "Name und Anschrift fehlen"}; {vorh r.uidEmpfaenger "UID des Empfängers vorhanden" "UID des Empfängers fehlt"}.",
     s!"Belegdaten (§ 11 Abs 1 Z 3 lit g, h): {vorh r.nummer "fortlaufende Nummer vorhanden" "fortlaufende Nummer fehlt"}; {vorh r.ausstellungsdatum "Ausstellungsdatum vorhanden" "Ausstellungsdatum fehlt"}.",
     s!"Leistung (§ 11 Abs 1 Z 3 lit c, d): {vorh r.leistungsbeschreibung "Menge und Bezeichnung vorhanden" "Leistungsbeschreibung fehlt"}; {vorh r.leistungsdatum "Leistungsdatum vorhanden" "Leistungsdatum fehlt"}.",
     s!"Beträge (§ 11 Abs 1 Z 3 lit e, f): Gesamtbetrag {euro r.gesamtbetrag}, Steuer (für den Vorsteuerabzug) {euro b.steuer}; {vorh r.entgelt "Entgelt ausgewiesen" "Entgelt fehlt"}; {vorh r.steuersatz "Steuersatz ausgewiesen" "Steuersatz fehlt"}; {vorh r.steuerbetrag "Steuerbetrag gesondert ausgewiesen" "kein gesonderter Steuerbetrag"}; {vorh r.hinweisSteuerschuldnerschaft "Hinweis auf Steuerschuldnerschaft des Empfängers vorhanden" "kein Hinweis auf Steuerschuldnerschaft des Empfängers"}.",
     s!"Umstände: Leistender im Inland ({vorh u.leistenderInland "ja" "nein"}), an Unternehmer ({vorh u.anUnternehmer "ja" "nein"}), Vorsteuerabzugsrecht des Leistenden ({vorh u.vorsteuerabzugsrecht "ja" "nein"}), Kleinunternehmer ({vorh u.kleinunternehmer "ja" "nein"}), Reverse Charge ({vorh u.reverseCharge "ja" "nein"}), Reverse Charge EU ({vorh u.reverseChargeEu "ja" "nein"}), Sonderfall nach § 11 Abs 6 ({sonderfallText u.sonderfall}).",
     s!"Vorsteuer (§ 12 UStG): Leistung im Inland ({vorh b.imInland "ja" "nein"}), Steuer nach dem UStG tatsächlich geschuldet ({vorh b.steuerTatsaechlichGeschuldet "ja" "nein"}), Anteil der unternehmerischen Zwecke {b.unternehmerAnteil} %, überwiegend nicht abzugsfähige Ausgaben ({vorh b.ausgabenNichtAbzugsfaehig "ja" "nein"}), Fahrzeug: {fahrzeugText b.fahrzeug}, Istbesteuerung ({vorh b.istbesteuerer "ja" "nein"}), Zahlung geleistet ({vorh b.gezahlt "ja" "nein"}), Überrechnung nach § 215 Abs 4 BAO ({vorh b.ueberrechnung "ja" "nein"}), Vorjahresumsätze {euro b.vorjahresumsatz}.",
     s!"Unternehmer (§ 14 UGB): {rechtsformText un.rechtsform}, im Firmenbuch eingetragen ({vorh un.eingetragen "ja" "nein"}), in Liquidation ({vorh un.inLiquidation "ja" "nein"}), {vollhafterText}, {nameText}, ausländische Zweigniederlassung ({vorh un.zweigniederlassungAuslaendisch "ja" "nein"}), {einlagenText}.",
     s!"Schriftstück (§ 14 UGB): {schriftstueckArtText sc.art}, an bestimmten Empfänger ({wertungText sc.anBestimmtenEmpfaenger}), Vordruck ({wertungText sc.vordruck}), Kapitalangaben ({vorh sc.kapitalAngegeben "ja" "nein"}).",
     s!"Firmenbuchangaben (§ 14 Abs 1 UGB): {ugbPflicht}.",
     s!"Sonderangaben (§ 14 Abs 1–3 UGB): {ugbZusatz}."]

/-- Ein Dokumenttext mit Überschrift für die Ausgabe, die nur der Schnappschuss prüft (nicht die Webseite). -/
def zusatzText (titel : String) (b : Bezug) (d : UgbDaten) : String :=
  s!"ZUSATZ-SCHNAPPSCHUSS: {titel}\n{formularText titel b d}"

#eval IO.println (formularText "erfundene Musterrechnung" (bezug umstaende muster) musterUgb)
#eval IO.println ("PRÜFBERICHT: Die Checkliste: alle Pflichtangaben auf einen Blick\n\n" ++ checklisteText)
#eval IO.println (bericht "Die Musterrechnung" (bezug umstaende muster) musterUgb)
#eval IO.println (bericht "Ohne Leistenden, Leistungsbeschreibung und Ausstellungsdatum"
  (bezug umstaende { muster with leistender := false, leistungsbeschreibung := false, ausstellungsdatum := false })
  musterUgb)
#eval IO.println (bericht "Ohne Firmenbuchnummer: § 14 UGB statt Vorsteuerabzug"
  (bezug umstaende muster) { musterUgb with angaben := { musterAngaben with firmenbuchnummer := false } })
#eval IO.println (bericht "Kleinbetragsrechnung über 300 Euro" (bezug umstaende klein 5000) musterUgb)
#eval IO.println (bericht "Reverse Charge: UID des Empfängers fehlt"
  (bezug reverseUmstaende { reverseRechnung with uidEmpfaenger := false } 160000) musterUgb)

-- NUR SCHNAPPSCHUSS: Ab hier steht die Ausgabe nicht auf der Webseite (site/build.py schneidet sie ab), sie hält nur
-- die Zweige von `formularText` im Schnappschuss fest.
#eval IO.println (zusatzText "Kleinbetragsrechnung über 300 Euro" (bezug umstaende klein 5000) musterUgb)
#eval IO.println (zusatzText "Reverse Charge ohne UID des Empfängers, Offene Gesellschaft ohne natürliche Person als Vollhafter"
  (bezug reverseUmstaende { reverseRechnung with uidEmpfaenger := false } 160000)
  { musterUgb with
      unternehmer := { musterUnternehmer with rechtsform := .offeneGesellschaft, vollhafterNatuerlichePerson := false } })
#eval IO.println (zusatzText "Offene Vordruck-Wertung, fehlende Firmenbuchnummer und Liquidation"
  (bezug umstaende { muster with leistender := false, leistungsbeschreibung := false, ausstellungsdatum := false })
  { unternehmer := { musterUnternehmer with inLiquidation := true, einlagenAusstehend := true }
    schriftstueck := { musterSchriftstueck with vordruck := .offen, kapitalAngegeben := true }
    angaben := { musterAngaben with firmenbuchnummer := false } })
#eval IO.println (zusatzText "Einzelunternehmer mit abweichendem Namen, Pkw, Istbesteuerung, Teilabzug"
  { bezug umstaende muster with
      imInland := false, steuerTatsaechlichGeschuldet := false, unternehmerAnteil := 60,
      ausgabenNichtAbzugsfaehig := true, fahrzeug := .pkwAusnahme, istbesteuerer := true, gezahlt := true,
      ueberrechnung := true, vorjahresumsatz := 250000000 }
  { musterUgb with
      unternehmer := { musterUnternehmer with rechtsform := .einzelunternehmer, nameUnterscheidetSichVonFirma := true } })

end AustrianLawLean.Pruefungen.Rechnung
