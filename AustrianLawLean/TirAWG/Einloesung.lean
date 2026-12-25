import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Tiroler Abfallwirtschaftsgesetz: Bausperre, Einlösung und Stellungnahmefristen (§§ 6, 6a, 7)

Fassung: RIS, Landesrecht Tirol, abgefragt am 25. Dezember 2026, CC BY 4.0. Tiroler Abfallwirtschaftsgesetz (`LTI`, Gesetzesnummer `20000390`).
§ 6: `LTI40049194`, ab 22. April 2023; § 6a: `LTI40030849`, ab 13. April 2011; § 7: `LTI40034811`, ab 1. Jänner 2014 (frühere Fassung `LTI40030850`).

Keine Rechtsauskunft. Siehe README.

## Zitate (wörtlich aus dem RIS)

* **§ 6 Abs 4 Satz 4 Tiroler AWG:** „Die Bausperre tritt mit dem Inkrafttreten des Abfallwirtschaftskonzeptes, jedenfalls aber fünf Jahre nach dem Beginn der Auflegung des Entwurfs, außer Kraft.“
* **§ 6 Abs 6 Tiroler AWG:** „Auf den im Abfallwirtschaftskonzept ausgewiesenen Grundflächen für die Errichtung einer öffentlichen Behandlungsanlage ist nur die Errichtung von solchen baulichen Anlagen, die dem betreffenden Verwendungszweck nicht entgegenstehen, zulässig.“
* **§ 6a Abs 4 lit a Tiroler AWG:** „die Frist für die Abgabe der Stellungnahmen nach § 6 Abs. 2 zweiter Satz und nach § 6 Abs. 3 erster Satz vier Wochen zu betragen hat“
* **§ 7 Tiroler AWG (Satz 1 und 3):** „können nach dem Ablauf von drei Jahren nach dem Inkrafttreten des Abfallwirtschaftskonzeptes vom Land Tirol die Einlösung dieser Grundstücke verlangen.“ „so gilt die Zustimmung des Landes zur Einlösung der Grundstücke als gegeben.“

## Rechtsprechung

Zu §§ 6 und 7 nicht gesondert gesucht; die Suche zum Tiroler Abfallwirtschaftsgesetz vom 24. Dezember 2026 steht im Kopf von `TirAWG.Feststellung`.

## Geltungsbeginn

Die Bausperre nach § 6 rechnet das Modell für eine Auflegung ab dem 22. April 2023, die Einlösung nach § 7 für einen Antrag ab dem 1. Jänner 2014
(davor galt ein anderer Weg: nach sechs Monaten Festsetzung des Einlösungspreises beim Landesgericht Innsbruck). Sonst `none`.

## Befunde

* **Am dritten Jahrestag ist der Anspruch noch nicht entstanden (`einloesung_ab_grenze`):** „nach dem Ablauf von drei Jahren“; der Jahrestag selbst ist als offen ausgewiesen.
* **Die Bausperre endet spätestens fünf Jahre nach Beginn der Auflegung (`bausperre_fuenf_jahre`), auch ohne Konzept.**
* **Die Zustimmung wird fingiert (`zustimmung_fingiert`):** Ein Jahr ohne Vereinbarung genügt, ohne dass das Land etwas erklärt.

**Annahmen (Lesarten):** (1) Zeitablauf: Endet eine Frist, an der keine Handlung hängt, am Wochenende, bleibt der rechnerische Tag (keine Verschiebung). (2) Der Jahrestag nach § 6 Abs 4 und § 7 ist offen.

## Nicht modelliert

Die Umweltprüfung und die Verlautbarung (§ 6 Abs 1 bis 3 außer den Fristlängen), die Ersichtlichmachung im Flächenwidmungsplan (§ 6 Abs 5), die Gründe für eine Änderung und die Überprüfung alle sechs Jahre (§ 6a Abs 1 bis 3 und 5) und die Höhe der Vergütung (§ 7, §§ 65 und 66 Tiroler Straßengesetz).
-/

-- Modultabelle: §§ 6 Abs 4 und 6, 6a Abs 4, 7 Tiroler AWG | `bausperre`, `einloesungAnspruch`, `zustimmungGilt`, `verguetungsAntrag`

namespace AustrianLawLean.TirAWG.Einloesung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Stellungnahmefristen (§ 6 Abs 2 und 3, § 6a Abs 4 lit a) -/

/-- Die Mindestfrist der Stellungnahme in Tagen: acht Wochen bei Erlassung, vier Wochen bei Änderung. -/
def stellungnahmeTage (aenderung : Bool) : Nat :=
  if aenderung then 28 else 56

/-- Die eingeräumte Frist (in Tagen) genügt, wenn sie nicht kürzer ist. -/
def stellungnahmeFristGenuegt (aenderung : Bool) (eingeraeumtTage : Nat) : Bool :=
  decide (stellungnahmeTage aenderung ≤ eingeraeumtTage)

/-! ## Bausperre (§ 6 Abs 4) -/

/-- § 6 Abs 4: Steht die Bausperre am `tag` einer Baubewilligung für ein widersprechendes Bauvorhaben entgegen? `auflegung`: Beginn der Auflegung,
    `inkraft`: Inkrafttreten des Konzepts (wenn bereits). `ja` bis vor dem früheren Ende, am fünften Jahrestag offen. `none` vor dem 22. April 2023. -/
def bausperre (auflegung tag : Datum) (inkraft : Option Datum) : Option Wertung :=
  if !Datum.le ⟨2023, 4, 22⟩ auflegung then none
  else
    some (if Datum.lt tag auflegung then .nein
      else if (match inkraft with | some i => Datum.le i tag | none => false) then .nein
      else if Datum.lt tag (auflegung.plusJahre 5) then .ja
      else if tag == auflegung.plusJahre 5 then .offen
      else .nein)

/-- § 6 Abs 6: Darf eine Anlage auf den ausgewiesenen Grundflächen errichtet werden? (`steht entgegen`: Wertung.) -/
def anlageZulaessig (aufAusgewiesenerFlaeche : Bool) (stehtDemZweckEntgegen : Wertung) : Wertung :=
  if aufAusgewiesenerFlaeche then stehtDemZweckEntgegen.nicht else .ja

/-! ## Einlösung (§ 7) -/

/-- § 7 Satz 1 gilt für Anträge ab dem 1. Jänner 2014. -/
def fassungGilt (antrag : Datum) : Bool :=
  Datum.le ⟨2014, 1, 1⟩ antrag

/-- § 7 Satz 1 und 2: Ist der Anspruch auf Einlösung am Tag des Antrags entstanden? Drei Jahre nach dem Inkrafttreten des Konzepts müssen abgelaufen
    sein; der Antrag ist schriftlich. `none` vor dem 1. Jänner 2014. -/
def einloesungAnspruch (inkraft antrag : Datum) (schriftlich standortAusgewiesen : Bool) : Option Wertung :=
  if !fassungGilt antrag then none
  else some (if !schriftlich || !standortAusgewiesen then .nein
    else if Datum.lt (inkraft.plusJahre 3) antrag then .ja
    else if antrag == inkraft.plusJahre 3 then .offen
    else .nein)

/-- § 7 Satz 3: Gilt die Zustimmung des Landes am `tag` als gegeben? Nach einem Jahr ab Einbringung ohne Vereinbarung über Einlösung oder
    Ersatzgrundstücke. `none` vor dem 1. Jänner 2014. -/
def zustimmungGilt (einbringung tag : Datum) (vereinbart : Bool) : Option Bool :=
  if !fassungGilt einbringung then none
  else some (!vereinbart && Datum.lt (einbringung.plusJahre 1) tag)

/-- § 7 Satz 4: Ab wann kann jede Seite die Festsetzung der Vergütung beantragen? Sechs Monate nach dem Eintritt der Zustimmung ohne Einigung über die
    Vergütung. -/
def verguetungsAntrag (einbringung tag : Datum) (vereinbart einigungUeberVerguetung : Bool) : Option Bool :=
  if !fassungGilt einbringung then none
  else some (!vereinbart && !einigungUeberVerguetung && Datum.lt ((einbringung.plusJahre 1).plusMonate 6) tag)

/-! ## Sätze -/

theorem stellungnahme_grenze :
    stellungnahmeFristGenuegt false 56 = true ∧ stellungnahmeFristGenuegt false 55 = false ∧
      stellungnahmeFristGenuegt true 28 = true ∧ stellungnahmeFristGenuegt true 27 = false := by
  decide

/-- Eine Frist, die bei Erlassung genügt, genügt auch bei einer Änderung. -/
theorem stellungnahme_erlassung_genuegt_auch (n : Nat) (h : stellungnahmeFristGenuegt false n = true) : stellungnahmeFristGenuegt true n = true := by
  simp [stellungnahmeFristGenuegt, stellungnahmeTage] at h ⊢
  omega

example : stellungnahmeFristGenuegt true 60 = true := stellungnahme_erlassung_genuegt_auch 60 (by decide)

theorem bausperre_fuenf_jahre :
    bausperre ⟨2023, 5, 1⟩ ⟨2028, 4, 30⟩ none = some .ja ∧ bausperre ⟨2023, 5, 1⟩ ⟨2028, 5, 1⟩ none = some .offen ∧
      bausperre ⟨2023, 5, 1⟩ ⟨2028, 5, 2⟩ none = some .nein ∧ bausperre ⟨2023, 4, 21⟩ ⟨2024, 1, 1⟩ none = none ∧
      bausperre ⟨2023, 4, 22⟩ ⟨2023, 4, 21⟩ none = some .nein := by
  decide

/-- Das Inkrafttreten des Konzepts beendet die Sperre am selben Tag. -/
theorem bausperre_inkraft :
    bausperre ⟨2024, 1, 1⟩ ⟨2024, 5, 31⟩ (some ⟨2024, 6, 1⟩) = some .ja ∧
      bausperre ⟨2024, 1, 1⟩ ⟨2024, 6, 1⟩ (some ⟨2024, 6, 1⟩) = some .nein := by
  decide

theorem anlage_beispiele :
    anlageZulaessig true .ja = .nein ∧ anlageZulaessig true .nein = .ja ∧ anlageZulaessig true .offen = .offen ∧
      anlageZulaessig false .ja = .ja := by
  decide

theorem einloesung_ab_grenze :
    einloesungAnspruch ⟨2020, 3, 1⟩ ⟨2023, 2, 28⟩ true true = some .nein ∧
      einloesungAnspruch ⟨2020, 3, 1⟩ ⟨2023, 3, 1⟩ true true = some .offen ∧
      einloesungAnspruch ⟨2020, 3, 1⟩ ⟨2023, 3, 2⟩ true true = some .ja ∧
      einloesungAnspruch ⟨2020, 3, 1⟩ ⟨2023, 3, 2⟩ false true = some .nein ∧
      einloesungAnspruch ⟨2020, 3, 1⟩ ⟨2023, 3, 2⟩ true false = some .nein ∧
      einloesungAnspruch ⟨2009, 1, 1⟩ ⟨2013, 12, 31⟩ true true = none := by
  decide

theorem zustimmung_fingiert :
    zustimmungGilt ⟨2025, 3, 1⟩ ⟨2026, 3, 1⟩ false = some false ∧ zustimmungGilt ⟨2025, 3, 1⟩ ⟨2026, 3, 2⟩ false = some true ∧
      zustimmungGilt ⟨2025, 3, 1⟩ ⟨2027, 1, 1⟩ true = some false := by
  decide

theorem verguetung_grenze :
    verguetungsAntrag ⟨2025, 3, 1⟩ ⟨2026, 9, 1⟩ false false = some false ∧
      verguetungsAntrag ⟨2025, 3, 1⟩ ⟨2026, 9, 2⟩ false false = some true ∧
      verguetungsAntrag ⟨2025, 3, 1⟩ ⟨2027, 1, 1⟩ false true = some false := by
  decide

/-- Wo die Vergütung beantragt werden kann, gilt die Zustimmung schon als gegeben. -/
theorem verguetung_setzt_zustimmung (e t : Datum) (v g : Bool) (h : verguetungsAntrag e t v g = some true)
    (hm : Datum.le (e.plusJahre 1) ((e.plusJahre 1).plusMonate 6) = true) : zustimmungGilt e t v = some true := by
  unfold verguetungsAntrag at h
  unfold zustimmungGilt
  split at h
  · cases h
  · rename_i hf
    simp at h hf
    have hlt : Datum.lt (e.plusJahre 1) t = true := by
      have h2 := h.2
      revert hm h2
      generalize (e.plusJahre 1).plusMonate 6 = m
      generalize e.plusJahre 1 = a
      cases a; cases m; cases t
      simp [Datum.le, Datum.lt]
      omega
    simp [hf, h.1.1, hlt]

example : zustimmungGilt ⟨2025, 3, 1⟩ ⟨2026, 9, 2⟩ false = some true :=
  verguetung_setzt_zustimmung _ _ false false (by decide) (by decide)

end AustrianLawLean.TirAWG.Einloesung
