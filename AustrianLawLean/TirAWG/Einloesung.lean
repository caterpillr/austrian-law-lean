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

* **Die Einlösung braucht den Ablauf von drei Jahren (`einloesung_ab_grenze`):** „nach dem Ablauf von drei Jahren“; ob der Anspruch am dritten Jahrestag schon besteht, ist als offen ausgewiesen.
* **Die Bausperre endet spätestens fünf Jahre nach Beginn der Auflegung (`bausperre_fuenf_jahre`), auch ohne Konzept.**
* **Die Zustimmung wird fingiert (`zustimmung_fingiert`):** Nach einem wirksamen Antrag genügt ein Jahr ohne Vereinbarung, ohne dass das Land etwas erklärt.

**Annahmen (Lesarten):** (1) Zeitablauf: Endet eine Frist, an der keine Handlung hängt, am Wochenende, bleibt der rechnerische Tag (keine Verschiebung). (2) Der fünfte Jahrestag nach § 6 Abs 4 und der dritte nach § 7 Satz 1 sind offen; die Jahres- und die Sechsmonatsfrist nach § 7 Satz 3 und 4 gelten am gleich bezeichneten Tag noch als laufend.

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
    `inkraft`: Inkrafttreten des Konzepts (wenn bereits). Vorausgesetzt ist, dass der Entwurf Festlegungen nach § 5 Abs 4 lit b enthält, das
    Grundstück für die Anlage vorgesehen ist und das Vorhaben ihr widerspricht. `ja` bis vor dem früheren Ende, am fünften Jahrestag offen. `none` vor dem 22. April 2023. -/
def bausperre (auflegung tag : Datum) (inkraft : Option Datum) : Option Wertung :=
  if !Datum.le ⟨2023, 4, 22⟩ auflegung then none
  else
    some (if Datum.lt tag auflegung then .nein
      else if (match inkraft with | some i => Datum.le i tag | none => false) then .nein
      else if Datum.lt tag (auflegung.plusJahre 5) then .ja
      else if tag == auflegung.plusJahre 5 then .offen
      else .nein)

/-- § 6 Abs 6: Darf eine Anlage auf den ausgewiesenen Grundflächen errichtet werden? (`steht entgegen`: Wertung.) Zu anderen Flächen sagt Abs 6
    nichts: `none`. -/
def anlageZulaessig (aufAusgewiesenerFlaeche : Bool) (stehtDemZweckEntgegen : Wertung) : Option Wertung :=
  if aufAusgewiesenerFlaeche then some stehtDemZweckEntgegen.nicht else none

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

/-- § 7 Satz 3: Gilt die Zustimmung des Landes am `tag` als gegeben? Ein Jahr nach Einbringung eines wirksamen Antrags (`einloesungAnspruch`) ohne
    Vereinbarung über Einlösung oder Ersatzgrundstücke; `vereinbart`: eine solche Vereinbarung kam innerhalb des Jahres zustande. Offen, wo der
    Antrag am dritten Jahrestag eingebracht wurde. `none` vor dem 1. Jänner 2014. -/
def zustimmungGilt (inkraft einbringung tag : Datum) (schriftlich standortAusgewiesen vereinbart : Bool) : Option Wertung :=
  (einloesungAnspruch inkraft einbringung schriftlich standortAusgewiesen).map fun a =>
    if vereinbart || !Datum.lt (einbringung.plusJahre 1) tag then .nein else a

/-- § 7 Satz 4: Kann eine Seite am `tag` die Festsetzung der Vergütung beantragen? Sechs Monate nach dem Eintritt der Zustimmung ohne Einigung über
    die Vergütung. Ist die Einlösung selbst vereinbart, die Vergütung aber nicht, regelt § 7 das nicht ausdrücklich (offen). -/
def verguetungsAntrag (inkraft einbringung tag : Datum) (schriftlich standortAusgewiesen vereinbart einigungUeberVerguetung : Bool) :
    Option Wertung :=
  (einloesungAnspruch inkraft einbringung schriftlich standortAusgewiesen).map fun a =>
    if einigungUeberVerguetung || !Datum.lt ((einbringung.plusJahre 1).plusMonate 6) tag then .nein
    else if vereinbart then .offen
    else a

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

theorem tir_anlage_beispiele :
    anlageZulaessig true .ja = some .nein ∧ anlageZulaessig true .nein = some .ja ∧ anlageZulaessig true .offen = some .offen ∧
      anlageZulaessig false .ja = none := by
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
    zustimmungGilt ⟨2020, 1, 1⟩ ⟨2025, 3, 1⟩ ⟨2026, 3, 1⟩ true true false = some .nein ∧
      zustimmungGilt ⟨2020, 1, 1⟩ ⟨2025, 3, 1⟩ ⟨2026, 3, 2⟩ true true false = some .ja ∧
      zustimmungGilt ⟨2020, 1, 1⟩ ⟨2025, 3, 1⟩ ⟨2027, 1, 1⟩ true true true = some .nein ∧
      zustimmungGilt ⟨2023, 1, 1⟩ ⟨2025, 3, 1⟩ ⟨2027, 1, 1⟩ true true false = some .nein ∧
      zustimmungGilt ⟨2020, 1, 1⟩ ⟨2025, 3, 1⟩ ⟨2027, 1, 1⟩ false true false = some .nein ∧
      zustimmungGilt ⟨2022, 3, 1⟩ ⟨2025, 3, 1⟩ ⟨2027, 1, 1⟩ true true false = some .offen := by
  decide

theorem verguetung_grenze :
    verguetungsAntrag ⟨2020, 1, 1⟩ ⟨2025, 3, 1⟩ ⟨2026, 9, 1⟩ true true false false = some .nein ∧
      verguetungsAntrag ⟨2020, 1, 1⟩ ⟨2025, 3, 1⟩ ⟨2026, 9, 2⟩ true true false false = some .ja ∧
      verguetungsAntrag ⟨2020, 1, 1⟩ ⟨2025, 3, 1⟩ ⟨2027, 1, 1⟩ true true false true = some .nein ∧
      verguetungsAntrag ⟨2020, 1, 1⟩ ⟨2025, 3, 1⟩ ⟨2027, 1, 1⟩ true true true false = some .offen := by
  decide

/-- Wo die Vergütung beantragt werden kann, gilt die Zustimmung schon als gegeben. -/
theorem verguetung_setzt_zustimmung (i e t : Datum) (s a v g : Bool) (h : verguetungsAntrag i e t s a v g = some .ja)
    (hm : Datum.le (e.plusJahre 1) ((e.plusJahre 1).plusMonate 6) = true) : zustimmungGilt i e t s a v = some .ja := by
  unfold verguetungsAntrag at h
  unfold zustimmungGilt
  cases hx : einloesungAnspruch i e s a with
  | none => rw [hx] at h; simp at h
  | some w =>
    rw [hx] at h
    simp only [Option.map_some, Option.some.injEq] at h ⊢
    split at h
    · cases h
    · rename_i h1
      split at h
      · cases h
      · rename_i hv
        simp at h1
        have hlt : Datum.lt (e.plusJahre 1) t = true := by
          have h2 := h1.2
          revert hm h2
          generalize (e.plusJahre 1).plusMonate 6 = m
          generalize e.plusJahre 1 = b
          cases b; cases m; cases t
          simp [Datum.le, Datum.lt]
          omega
        simp [hv, hlt, h]

example : zustimmungGilt ⟨2020, 1, 1⟩ ⟨2025, 3, 1⟩ ⟨2026, 9, 2⟩ true true false = some .ja :=
  verguetung_setzt_zustimmung _ _ _ _ _ _ false (by decide) (by decide)

end AustrianLawLean.TirAWG.Einloesung
