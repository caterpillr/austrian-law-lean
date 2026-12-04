import AustrianLawLean.UStG.Rechnung
import AustrianLawLean.UStG.Vorsteuer

/-!
# Prüfung 7: Rechnung nach § 11 UStG 1994

Frei erfundene Musterrechnung, geprüft gegen § 11 UStG 1994 in der Fassung vom 4. Dezember 2026
(`UStG.Rechnung.mangel`), samt Gegenbeispielen für jede fehlende Pflichtangabe, der Kleinbetragsrechnung
bis zur Grenze von 400 Euro, dem Reverse Charge und der Folge für den Vorsteuerabzug des Empfängers
(`UStG.Vorsteuer.abzug`).

**Prüfstufen:** (1) Gilt die Kleinbetragsregel des Abs 6 (Gesamtbetrag höchstens 400 Euro oder
Kleinunternehmer, nicht bei Reverse Charge im Gemeinschaftsgebiet)? (2) Sind die Pflichtangaben des
Abs 1 Z 3 lit a bis i bzw. des Abs 6 bzw. des Abs 1a (Reverse Charge) vorhanden? (3) Folge: Mängel
machen die Rechnung zur „formal mangelhaften Rechnung“ (VwGH Ra 2026/13/0071) und nehmen dem Empfänger im
Modell den Vorsteuerabzug.

**Wichtig:** Der Aussteller schuldet eine zu Unrecht ausgewiesene Steuer nach § 11 Abs 12 und 14; der
Empfänger kann sie nicht abziehen. Das ist im Modul `UStG.Rechnung` nur als Rechenfunktion enthalten.

## Geprüftes Musterdokument (Rechnung der Donaustahl Werkzeuge GmbH, frei erfunden)

Rechnung Nr. 2026-0417, Linz, 4. Dezember 2026, an die Alpenbau Hoch- und Tiefbau GmbH, Salzburg.
* **Leistender:** Donaustahl Werkzeuge GmbH, Stahlstraße 1, 4020 Linz, UID ATU12345678 (frei erfunden).
* **Empfänger:** Alpenbau Hoch- und Tiefbau GmbH, Salzburg.
* **Leistung:** 20 Stück Bohrgestelle Typ B, geliefert am 28. November 2026.
* **Entgelt:** 1 000,00 Euro, Steuersatz 20 %, Umsatzsteuer 200,00 Euro, Gesamtbetrag 1 200,00 Euro.

## Verwendete Normen

RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. Der volle Wortlaut steht in `UStG.Rechnung` und
`UStG.Vorsteuer`.

* UStG 1994 § 11 (`NOR40273699`), § 12 (`NOR40263528`), § 19 (`NOR40273700`)
* VwGH Ra 2026/13/0071 (Leistungszeitraum als Rechnungsmerkmal)

## Nicht modelliert

* Ob die Angaben inhaltlich genügen (§ 11 Abs 3), Fremdwährung, Anzahlungen, Endrechnungen,
  Gutschriften, Fahrausweise, die elektronische Rechnung (Echtheit der Herkunft), die Berichtigung der
  Rechnung und ihre Wirkung, Steuerbefreiungs-Hinweise im Einzelnen, Rechnungen an Verbraucher (dort
  gilt nach Abs 1 Z 1 nur das Recht, eine Rechnung auszustellen, außer bei Grundstücksleistungen).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Pruefungen.Rechnung

open UStG.Rechnung UStG.Vorsteuer

/-- Die Umstände der Musterrechnung: Linz, Lieferung an einen Unternehmer, Vorsteuerabzugsrecht. -/
def umstaende : Umstaende where
  leistenderInland := true
  anUnternehmer := true
  vorsteuerabzugsrecht := true

/-- Die Musterrechnung mit allen Pflichtangaben (Nr., beide Anschriften, UID des Leistenden). -/
def muster : Rechnung where
  gesamtbetrag := 120000
  uidLeistender := true

/-- **Frage:** Besteht die Musterrechnung die Prüfung?
    **Antwort:** Ja. Sie enthält alle Angaben des § 11 Abs 1 Z 3 UStG; die UID des Leistungsempfängers
    ist bei 1 200 Euro nicht nötig (erst über 10 000 Euro). -/
theorem muster_ist_ordnungsgemaess : mangel umstaende muster = [] := by decide

/-- Für den Empfänger ist die Vorsteuer von 200 Euro abziehbar. -/
theorem muster_vorsteuer :
    abzug { rechnung := muster, umstaende := umstaende, steuer := 20000 } = .abziehbar 20000 := by decide

/-! ## Gegenbeispiele: eine Pflichtangabe fehlt -/

/-- **Frage:** Gegenbeispiel 1: Auf der Rechnung fehlt der Tag der Lieferung. Was meldet die Prüfung?
    **Antwort:** `.leistungsdatumFehlt` (§ 11 Abs 1 Z 3 lit d). Nach VwGH Ra 2026/13/0071 ist das ein
    Rechnungsmerkmal, dessen Fehlen eine formal mangelhafte Rechnung begründet; der Empfänger kann im
    Modell die Vorsteuer nicht abziehen. -/
theorem gegenbeispiel_leistungsdatum :
    mangel umstaende { muster with leistungsdatum := false } = [.leistungsdatumFehlt] ∧
    abzug { rechnung := { muster with leistungsdatum := false }, umstaende := umstaende, steuer := 20000 } =
      .nichtAbziehbar .rechnungMangelhaft := by decide

/-- **Frage:** Gegenbeispiel 2: Die UID des Leistenden fehlt. Ist das schon ein Mangel?
    **Antwort:** Ja, wenn der Unternehmer im Inland Leistungen erbringt, für die das Recht auf
    Vorsteuerabzug besteht (`.uidLeistenderFehlt`, lit i). -/
theorem gegenbeispiel_uid_leistender :
    mangel umstaende { muster with uidLeistender := false } = [.uidLeistenderFehlt] := by decide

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
    dürfen bei jedem Betrag vereinfacht abrechnen (Abs 6 Satz 1), nur nicht bei Leistungen im übrigen
    Gemeinschaftsgebiet mit Steuerschuld des Empfängers (Abs 6 letzter Satz; dort sind die vollen
    Angaben nötig). -/
theorem kleinunternehmer_vereinfacht :
    mangel { kleinunternehmer := true } { klein with gesamtbetrag := 500000 } = [] ∧
    kleinbetrag { kleinunternehmer := true, reverseChargeEu := true } { klein with gesamtbetrag := 500000 } =
      false := by decide

/-! ## Reverse Charge -/

/-- Eine Bauleistung an einen Bauunternehmer, Steuerschuld beim Empfänger (§ 19 Abs 1a). -/
def reverseUmstaende : Umstaende where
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

/-- Vorsteuerabzug bei Reverse Charge: Der Empfänger zieht die geschuldete Steuer (1 600 Euro auf
    8 000 Euro) ab. -/
theorem reverse_charge_vorsteuer :
    abzug { rechnung := reverseRechnung, umstaende := reverseUmstaende, steuer := 160000 } =
      .abziehbar 160000 := by decide

end AustrianLawLean.Pruefungen.Rechnung
