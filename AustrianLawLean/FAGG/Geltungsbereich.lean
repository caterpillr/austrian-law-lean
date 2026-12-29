/-!
# FAGG: Geltungsbereich (§ 1)

Fassung: RIS, geltende Fassung am 29. Dezember 2026, CC BY 4.0, Fern- und Auswärtsgeschäfte-Gesetz (FAGG, Gesetzesnummer `20008847`) § 1 (`NOR40279239`) und § 1a (`NOR40279247`).

Zitate:
* **§ 1 Abs 1:** „Dieses Bundesgesetz gilt für Fernabsatz- und außerhalb von Geschäftsräumen geschlossene Verträge (Fern- und Auswärtsgeschäfte) zwischen Unternehmern und Verbrauchern (§ 1 KSchG)“,
  nach denen der Verbraucher zu einer Zahlung verpflichtet ist oder digitale Leistungen gegen personenbezogene Daten bereitgestellt werden.
* **§ 1 Abs 2 Z 1:** nicht für Verträge, „die außerhalb von Geschäftsräumen geschlossen werden (§ 3 Z 1) und bei denen das vom Verbraucher zu zahlende Entgelt den Betrag von 50 Euro nicht überschreitet“.
* **§ 1 Abs 2 Z 5:** „über Finanzdienstleistungen, soweit sie nicht unter § 1a fallen“; **§ 1a Abs 1** (`NOR40279247`): für Fernabsatzverträge über Finanzdienstleistungen „sind nur § 1 Abs. 4, die §§ 1a bis 3, § 4a, § 13a, die §§ 18a bis 18d und die §§ 19 bis 21 dieses Bundesgesetzes anzuwenden“.
* **§ 1 Abs 3:** „Für Verträge über die Beförderung von Personen ist nur § 8 anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Nicht abgefragt: Das Modul rechnet den Wortlaut.

## Annahmen

* Ob ein Vertrag unter eine der Ausnahmen des Abs 2 Z 2 bis 14 fällt, ist eine Eingabe (`Ausnahme`). Abs 2 Z 3 nimmt den Fernvertrieb von Arzneimitteln und Medizinprodukten ausdrücklich nicht aus: Das ist dann keine Ausnahme.
* Abs 4 (Widerspruch zu Unionsrecht) wird nicht gerechnet.

## Nicht modelliert

* § 1 Abs 2 Z 1 bei Abs 2 Z 3 und § 8 Abs 4 (Informationspflichten beim Bestellbutton).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 1 FAGG (Geltungsbereich: Zahlung oder Daten, Ausnahmen, 50-Euro-Grenze, Personenbeförderung) | `fagg_bagatellgrenze`, `ausnahme_schliesst_aus`, `finanzdienst_paragraph1a`

set_option autoImplicit false

namespace AustrianLawLean.FAGG.Geltungsbereich

/-- Die Ausnahmen des § 1 Abs 2 Z 2 bis 14 FAGG.
    * @key 20008847/p1/abs2/satz1
    * @key 20008847/p1/abs2/z2
    * @key 20008847/p1/abs2/z3
    * @key 20008847/p1/abs2/z4
    * @key 20008847/p1/abs2/z5
    * @key 20008847/p1/abs2/z6
    * @key 20008847/p1/abs2/z7
    * @key 20008847/p1/abs2/z8
    * @key 20008847/p1/abs2/z9
    * @key 20008847/p1/abs2/z10
    * @key 20008847/p1/abs2/z11
    * @key 20008847/p1/abs2/z12
    * @key 20008847/p1/abs2/z13
    * @key 20008847/p1/abs2/z14
    * @nicht-modelliert 20008847/p1/abs4: Vorrang kollidierenden Unionsrechts. -/
inductive Ausnahme where
  | keine
  | sozialeDienste
  | gesundheitsdienste
  | gluecksspiel
  | finanzdienste
  | liegenschaft
  | bauOderWohnraummiete
  | pauschalreise
  | teilzeitnutzung
  | vorAmtstraeger
  | haeufigeHauslieferung
  | warenautomat
  | telefonzelleOderEinzelverbindung
  | gerichtlicherVerkauf
  deriving DecidableEq, Repr

/-- Was man über den Vertrag weiß. -/
structure Vertrag where
  /-- Zwischen Unternehmer und Verbraucher (§ 1 KSchG). -/
  verbrauchergeschaeft : Bool
  /-- Außerhalb von Geschäftsräumen oder im Fernabsatz (§ 3 Z 1, 2). -/
  fernOderAuswaerts : Bool
  /-- Außerhalb von Geschäftsräumen (für die 50-Euro-Grenze). -/
  auswaerts : Bool
  /-- Der Verbraucher muss zahlen (Abs 1 Z 1). -/
  zahlungspflicht : Bool
  /-- Digitale Leistung nicht auf Datenträger gegen Daten, die nicht nur zur Bereitstellung verarbeitet werden (Abs 1 Z 2). -/
  digitalGegenDaten : Bool
  entgeltCent : Nat
  ausnahme : Ausnahme
  personenbefoerderung : Bool
  deriving DecidableEq, Repr

inductive Anwendung where
  /-- Das ganze Gesetz. -/
  | ganz
  /-- Fernabsatz von Finanzdienstleistungen: nur die in § 1a genannten Bestimmungen (§§ 1a bis 3, 4a, 13a, 18a bis 21). -/
  | nurParagraph1a
  /-- Nur § 8 (Personenbeförderung, Abs 3). -/
  | nurParagraph8
  | nicht
  deriving DecidableEq, Repr

/-- § 1 Abs 1 bis 3: Anwendung des FAGG.
    * @key 20008847/p1/abs1/satz1
    * @key 20008847/p1/abs1/z1
    * @key 20008847/p1/abs1/z2
    * @key 20008847/p1/abs2/z1
    * @key 20008847/p1/abs3
    * @key 20008847/p1a/abs1
    * @nicht-modelliert 20008847/p1a/abs2: Bei einer Grundvereinbarung gelten die Bestimmungen nur für diese; einzelne Vorgänge rechnet das Modell nicht.
    * @nicht-modelliert 20008847/p1a/abs3: Reihe von Vorgängen ohne Grundvereinbarung (§§ 18a, 18d nur beim ersten). -/
def anwendung (v : Vertrag) : Anwendung :=
  if !(v.verbrauchergeschaeft && v.fernOderAuswaerts && (v.zahlungspflicht || v.digitalGegenDaten)) then .nicht
  else if v.ausnahme == .finanzdienste && !v.auswaerts then .nurParagraph1a
  else if v.ausnahme != .keine then .nicht
  else if v.auswaerts && v.zahlungspflicht && decide (v.entgeltCent ≤ 5000) then .nicht
  else if v.personenbefoerderung then .nurParagraph8
  else .ganz

/-- Ein Haustürvertrag über `cent`. -/
def haustuer (cent : Nat) : Vertrag := ⟨true, true, true, true, false, cent, .keine, false⟩

/-- **Befund (Abs 2 Z 1):** Außerhalb von Geschäftsräumen sind 50 € noch ausgenommen, 50,01 € nicht; im Fernabsatz gibt es keine Grenze. -/
theorem fagg_bagatellgrenze :
    anwendung (haustuer 5000) = .nicht ∧ anwendung (haustuer 5001) = .ganz ∧ anwendung { haustuer 100 with auswaerts := false } = .ganz := by
  decide

/-- **Befund (Abs 2):** Jede Ausnahme schließt das Gesetz aus, was sonst im Vertrag steht; nur beim Fernabsatz von Finanzdienstleistungen gelten die Bestimmungen des § 1a. -/
theorem ausnahme_schliesst_aus (v : Vertrag) (h : v.ausnahme ≠ .keine) (hf : v.ausnahme ≠ .finanzdienste ∨ v.auswaerts = true) : anwendung v = .nicht := by
  have h' : (v.ausnahme != .keine) = true := by simpa using h
  have h'' : (v.ausnahme == .finanzdienste && !v.auswaerts) = false := by
    rcases hf with hf | hf
    · simp [hf]
    · simp [hf]
  unfold anwendung
  simp [h', h'']

/-- **Befund (Abs 2 Z 5, § 1a):** Finanzdienstleistung im Fernabsatz: nur § 1a; an der Haustür: nichts. -/
theorem finanzdienst_paragraph1a :
    anwendung { haustuer 9000 with auswaerts := false, ausnahme := .finanzdienste } = .nurParagraph1a ∧
    anwendung { haustuer 9000 with ausnahme := .finanzdienste } = .nicht := by
  decide

/-- **Befund (Abs 1 und 3):** Ohne Zahlung und Daten kein Gesetz; Daten genügen; bei Personenbeförderung nur § 8; ohne Verbrauchergeschäft oder Fern- oder Auswärtsvertrag nichts. -/
theorem fagg_anwendung_beispiele :
    anwendung { haustuer 9000 with zahlungspflicht := false } = .nicht ∧
    anwendung { haustuer 0 with zahlungspflicht := false, digitalGegenDaten := true } = .ganz ∧
    anwendung { haustuer 9000 with personenbefoerderung := true } = .nurParagraph8 ∧
    anwendung { haustuer 9000 with verbrauchergeschaeft := false } = .nicht ∧
    anwendung { haustuer 9000 with fernOderAuswaerts := false } = .nicht := by
  decide

end AustrianLawLean.FAGG.Geltungsbereich
