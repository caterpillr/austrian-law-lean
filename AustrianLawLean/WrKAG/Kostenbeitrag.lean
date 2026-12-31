import AustrianLawLean.Krankenanstalten.Kostenbeitrag
import AustrianLawLean.Krankenanstalten.Anstaltsart
import AustrianLawLean.KAKuG.Kostenbeitrag

/-!
# Wiener Krankenanstaltengesetz 1987: Kostenbeiträge (§ 46a Wr. KAG) mit Kostenbeitragsverordnung

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 31. Dezember 2026 (Gesetzesnummer 20000282): § 46a (`LWI40012480`). Kostenbeitragsverordnung
(Gesetzesnummer 20000739): § 1 (`LWI40017893`), § 2 (`LWI40017894`). Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Ergänzend gelesen, nicht modelliert: § 62 Wr. KAG (private Krankenanstalten), § 51, § 27a KAKuG.

* **§ 46a Abs 1:** „Von Patientinnen und Patienten der allgemeinen Gebührenklasse, für deren Anstaltspflege entweder
  LKF-Gebührenersätze durch den Wiener Gesundheitsfonds oder Pflegegebührenersätze zur Gänze (kein Selbstbehalt) durch einen
  Sozialversicherungsträger oder durch eine Krankenfürsorgeeinrichtung (§ 2 Abs. 1 Z 2 B-KUVG) getragen werden, ist durch den
  Rechtsträger der Krankenanstalt ein Kostenbeitrag in der Höhe von 3,63 Euro pro Tag, für den LKF-Gebührenersätze oder
  Pflegegebührenersätze zu entrichten sind, einzuheben. Dieser Betrag darf pro Patientin und pro Patient für höchstens 28 Tage in
  jedem Kalenderjahr eingehoben werden.“
* **§ 46a Abs 2:** „Ausgenommen von der Pflicht zur Leistung des Kostenbeitrages sind Patienten, für die bereits ein Kostenbeitrag
  nach bundesgesetzlichen Regelungen geleistet wird, die zu einer Organspende stationär aufgenommen wurden, sowie solche Patientinnen,
  die Anstaltspflege im Fall der Mutterschaft, im Krankheitsfall im Zusammenhang mit der Mutterschaft oder als Folge der Niederkunft in
  Anspruch nehmen, weiters jene Patienten, für die eine besondere soziale Schutzbedürftigkeit gegeben ist.“
* **§ 46a Abs 2a Satz 1:** „Personen, deren monatliches Nettoeinkommen 853,06 Euro nicht übersteigt und die nicht gemäß Abs. 2 von
  der Leistung des Kostenbeitrages befreit sind, bezahlen den ermäßigten Kostenbeitrag von 6,09 Euro.“ (Satz 2 und 3: Paare 1200 Euro,
  je Angehörigem mit Familienbeihilfe 127 Euro mehr.)
* **§ 46a Abs 2b:** Vom Einkommen abzuziehen sind „Beihilfen nach dem Familienlastenausgleichsgesetz 1967 und den damit verbundenen
  Kinderabsetzbeträgen“ und das „Pflegegeld“.
* **§ 46a Abs 3:** „Der Patient ist zur Leistung des Kostenbeitrages verpflichtet, es sei denn, das Vorliegen einer Befreiung nach den
  Abs. 1 und 2 wird vom Patienten nachgewiesen oder vom zuständigen Sozialversicherungsträger bzw. von der zuständigen
  Krankenfürsorgeeinrichtung bekanntgegeben.“
* **§ 46a Abs 8:** „Die Kostenbeiträge gemäß Abs. 1, 2a, 5 und 6 sind für Personen, die das 18. Lebensjahr noch nicht vollendet
  haben, nicht einzuheben.“

**Betrag:** Die Kostenbeitragsverordnung setzt für 2026 (LGBl. Nr. 71/2025) 13,41 Euro, ermäßigt 9,90 Euro fest und für 2027
(LGBl. Nr. 52/2026, § 3: in Kraft seit 1. Jänner 2027) 13,89 und 10,25 Euro je Pflegetag.

**Private Spitäler:** § 62 lit k wendet § 46a auf gemeinnützige Krankenanstalten an. Für andere private gibt `betrag` `offen`.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Rezeptgebührenbefreiung:** § 46a Abs 2 nennt sie nicht, anders als andere Länder. Ob sie besondere soziale Schutzbedürftigkeit
  bedeutet, ist Wertung (Eingabe `schutzbeduerftig`).
* **Einkommensgrenzen:** Abs 4 valorisiert den Kostenbeitrag, die Verordnung nennt nur Beträge; die Grenzen in Abs 2a sind daher
  die des Gesetzes (853,06, 1200 und 127 Euro). Ob sie mitwachsen, ist nicht entschieden (Lesart: nein).
* **Aufnahme- und Entlassungstag:** § 46a zählt jeden Tag, für den LKF- oder Pflegegebührenersätze zu entrichten sind; die Zahl
  dieser Tage ist hier Eingabe.

## Geltungsbeginn

Erfasst sind nur Tage der Jahre 2026 und 2027 (Verordnungen LGBl. Nr. 71/2025 und Nr. 52/2026).

## Rechtsprechung

Nicht abgefragt.

## Befunde

* **Der Nachweis entscheidet (`wien_ohne_nachweis`):** Eine Befreiung wirkt nach Abs 3 nur, wenn Sie sie nachweisen oder die Kasse sie
  bekanntgibt.

## Mutation

`tools/mutiere.py` (31. Dezember 2026): 62 gültige Mutanten, 50 getötet. Gleichwertig sind: in `fondsbeitrag` und
`entschaedigungsbeitrag` der Tausch des ermäßigten gegen den vollen Satz (er zählt nur, ob das Jahr erfasst ist) und eine offene
Schutzbedürftigkeit ohne Nachweis (Abs 3: nein). Die übrigen neun ändern nur die frei gewählten Zahlen der Musterfälle
`hohesEinkommen` und `geringesEinkommen`, die keine Norm nennen; die Grenzwerte 853,06 und 1200 Euro sind in den Beispielen geprüft.

## Nicht modelliert

* §§ 52 bis 54 Wr. KAG: Vorschreibung, Fälligkeit, Verzinsung und Einbringung (§ 62 lit k verweist für private gemeinnützige auf § 54).
* Die Berechnung des Nettoeinkommens über die zwei Abzüge des Abs 2b hinaus.
* Der Kostenbeitrag nach § 447f Abs 7 ASVG (nur als Eingabe `bundesrecht`).
* § 46a Abs 4 (Valorisierung) und Abs 7 (Verwendung und Anspruch auf Entschädigung).
* Übrige Bestimmungen des Gesetzes: ohne Wirkung auf den Kostenbeitrag.
-/

-- Modultabelle: § 46a Wr. KAG, Kostenbeitragsverordnung (Kostenbeitrag je Tag) | `wien_ohne_nachweis`, `wien_hoechstens_2027`

namespace AustrianLawLean.WrKAG.Kostenbeitrag

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Krankenanstalten.Kostenbeitrag
open AustrianLawLean.Krankenanstalten

/-- Der Kostenbeitrag je Pflegetag in Cent nach § 1 der Verordnung.
@key 20000282/p46a/abs4/satz1 -/
def satzCent : Nat → Option Nat
  | 2026 => some 1341
  | 2027 => some 1389
  | _ => none

/-- Der ermäßigte Kostenbeitrag je Pflegetag in Cent nach § 2 der Verordnung. -/
def satzErmaessigtCent : Nat → Option Nat
  | 2026 => some 990
  | 2027 => some 1025
  | _ => none

/-- § 46a Abs 1 Satz 2: höchstens 28 Tage je Kalenderjahr.
@key 20000282/p46a/abs1/satz2 -/
def hoechstdauer : Nat := 28

/-- Die Voraussetzungen nach § 46a Abs 1 Satz 1. -/
structure Pflicht where
  art : Anstaltsart
  allgemeineKlasse : Bool
  /-- LKF-Gebührenersätze durch den Wiener Gesundheitsfonds. -/
  lkfFonds : Bool
  /-- Pflegegebührenersätze zur Gänze (kein Selbstbehalt) durch Sozialversicherung oder Krankenfürsorge. -/
  gebuehrenZurGaenze : Bool

/-- @key 20000282/p46a/abs1/satz1 -/
def Pflicht.pflichtig (p : Pflicht) : Bool := p.allgemeineKlasse && (p.lkfFonds || p.gebuehrenZurGaenze)

/-- Ausnahmen nach § 46a Abs 2 mit dem Nachweis nach Abs 3. -/
structure Ausnahmen where
  /-- Ein Kostenbeitrag wird schon nach Bundesrecht geleistet. -/
  bundesrecht : Bool
  organspende : Bool
  /-- Mutterschaft, damit zusammenhängende Krankheit, Folge der Niederkunft. -/
  mutterschaft : Bool
  /-- Besondere soziale Schutzbedürftigkeit (Wertung). -/
  schutzbeduerftig : Wertung
  /-- Abs 3: die Befreiung ist vom Patienten nachgewiesen oder von der Kasse bekanntgegeben. -/
  nachgewiesenOderBekanntgegeben : Bool

/-- Eine Befreiung wirkt nur, wenn sie nachgewiesen oder bekanntgegeben ist.
@key 20000282/p46a/abs2
@key 20000282/p46a/abs3 -/
def Ausnahmen.befreit (a : Ausnahmen) : Wertung :=
  if a.nachgewiesenOderBekanntgegeben then
    Wertung.oder (Wertung.ofBool (a.bundesrecht || a.organspende || a.mutterschaft)) a.schutzbeduerftig
  else .nein

/-- § 46a Abs 2b: das monatliche Nettoeinkommen ohne Familienbeihilfen samt Kinderabsetzbeträgen und ohne Pflegegeld.
@key 20000282/p46a/abs2b/satz2
@key 20000282/p46a/abs2b/z1
@key 20000282/p46a/abs2b/z2
@nicht-modelliert 20000282/p46a/abs2b/satz1: alle übrigen geldwerten Leistungen sind Teil der Eingabe. -/
def nettoeinkommen (zuflussCent familienbeihilfeCent pflegegeldCent : Nat) : Nat :=
  zuflussCent - familienbeihilfeCent - pflegegeldCent

/-- Das Einkommen, auf das es für den ermäßigten Beitrag ankommt. -/
structure Einkommen where
  /-- Ehepaar, Lebensgemeinschaft oder eingetragene Partnerschaft (dann gemeinsames Einkommen). -/
  paar : Bool
  nettoCent : Nat
  /-- Unterhaltsberechtigte Angehörige mit Anspruch auf Familienbeihilfe. -/
  angehoerige : Nat

/-- § 46a Abs 2a: ermäßigt ist, wessen Einkommen die Grenze nicht übersteigt. Gerechnet in
`KAKuG.Kostenbeitrag.wienErmaessigtBerechtigt`.
@key 20000282/p46a/abs2a/satz1
@key 20000282/p46a/abs2a/satz2
@key 20000282/p46a/abs2a/satz3 -/
def ermaessigt (e : Einkommen) : Bool :=
  KAKuG.Kostenbeitrag.wienErmaessigtBerechtigt e.paar e.nettoCent e.angehoerige

private def rechne (satz : Option Nat) (p : Pflicht) (befreit : Wertung) (minderjaehrig : Bool) (tage vorher : Nat) : Beitrag :=
  let b := Krankenanstalten.Kostenbeitrag.betrag satz hoechstdauer
    { tage := tage, vorher := vorher, pflichtig := p.pflichtig, minderjaehrig := minderjaehrig, befreit := befreit }
  if p.art == .privat && b != .keinBetragErfasst then .offen else b

/-- Der Kostenbeitrag für die Tage eines Kalenderjahres. § 46a Abs 8: nicht für unter 18-Jährige.
@key 20000282/p46a/abs8
@nicht-modelliert 20000282/p46a/abs1a: Ausgangsbetrag von 7,82 Euro, durch die Verordnung überholt.
@nicht-modelliert 20000282/p46a/abs1/satz3: Transferierung, die Tage sind Eingabe (`Krankenanstalten.Kostenbeitrag.ueberstellung_ohne_doppelzaehlung`).
@nicht-modelliert 20000282/p46a/abs4/satz2: Übergang 2005 und 2006. -/
def betrag (jahr : Nat) (p : Pflicht) (a : Ausnahmen) (e : Einkommen) (minderjaehrig : Bool) (tage vorher : Nat) : Beitrag :=
  rechne (if ermaessigt e then satzErmaessigtCent jahr else satzCent jahr) p a.befreit minderjaehrig tage vorher

/-- § 46a Abs 5: in Fondskrankenanstalten 1,45 Euro für jeden Tag, für den ein Kostenbeitrag nach Abs 1 eingehoben wird,
mit Abs 2 und 3 sinngemäß. Lesart: Auch beim ermäßigten Beitrag (Abs 2a) kommt er dazu.
@key 20000282/p46a/abs5/satz1
@key 20000282/p46a/abs5/satz2
@key 20000282/p46a/abs5/satz3
@nicht-modelliert 20000282/p46a/abs5/satz4: Transferierung, die Tage sind Eingabe. -/
def fondsbeitrag (jahr : Nat) (fondskrankenanstalt : Bool) (p : Pflicht) (a : Ausnahmen) (minderjaehrig : Bool)
    (tage vorher : Nat) : Beitrag :=
  if fondskrankenanstalt then rechne ((satzCent jahr).map fun _ => 145) p a.befreit minderjaehrig tage vorher
  else match satzCent jahr with
    | none => .keinBetragErfasst
    | some _ => .cent 0

/-- § 46a Abs 6: 0,73 Euro von Sozialversicherten der allgemeinen Klasse und von der Sonderklasse, mit Abs 2 und 3 sinngemäß.
@key 20000282/p46a/abs6/satz1
@key 20000282/p46a/abs6/satz2
@key 20000282/p46a/abs6/satz3
@nicht-modelliert 20000282/p46a/abs6/satz4: Transferierung, die Tage sind Eingabe.
@nicht-modelliert 20000282/p46a/abs7/satz1: Verwendung des Beitrags.
@nicht-modelliert 20000282/p46a/abs7/satz2: Anspruch auf Entschädigung, kein Kostenbeitrag. -/
def entschaedigungsbeitrag (jahr : Nat) (sozialversichertAllgemein sonderklasse : Bool) (art : Anstaltsart)
    (a : Ausnahmen) (minderjaehrig : Bool) (tage vorher : Nat) : Beitrag :=
  let b := Krankenanstalten.Kostenbeitrag.betrag ((satzCent jahr).map fun _ => 73) hoechstdauer
    { tage := tage, vorher := vorher, pflichtig := sozialversichertAllgemein || sonderklasse, minderjaehrig := minderjaehrig,
      befreit := a.befreit }
  if art == .privat && b != .keinBetragErfasst then .offen else b

/-- Musterfälle nur für die Beispiele. -/
def musterPflicht : Pflicht := ⟨.oeffentlich, true, true, false⟩
def keineAusnahme : Ausnahmen := ⟨false, false, false, .nein, false⟩
def hohesEinkommen : Einkommen := ⟨false, 200000, 0⟩
def geringesEinkommen : Einkommen := ⟨false, 80000, 0⟩

/-- Ohne Nachweis und Bekanntgabe zahlt auch eine Frau zur Geburt nach Abs 3. -/
theorem wien_ohne_nachweis :
    betrag 2027 musterPflicht { keineAusnahme with mutterschaft := true } hohesEinkommen false 3 0 = .cent 4167 ∧
    betrag 2027 musterPflicht { keineAusnahme with mutterschaft := true, nachgewiesenOderBekanntgegeben := true }
      hohesEinkommen false 3 0 = .cent 0 := by decide

/-- 2027 ergibt kein Aufruf mehr als 388,92 Euro. -/
theorem wien_hoechstens_2027 (p : Pflicht) (a : Ausnahmen) (e : Einkommen) (m : Bool) (tage vorher c : Nat)
    (h : betrag 2027 p a e m tage vorher = .cent c) : c ≤ 38892 := by
  have hs : ∃ s, (if ermaessigt e then satzErmaessigtCent 2027 else satzCent 2027) = some s ∧ s ≤ 1389 := by
    cases ermaessigt e <;> simp [satzCent, satzErmaessigtCent]
  obtain ⟨s, hs, hle⟩ := hs
  have hz := zaehltage_le_hoechst hoechstdauer
    { tage := tage, vorher := vorher, pflichtig := p.pflichtig, minderjaehrig := m, befreit := a.befreit }
  have hb : s * zaehltage hoechstdauer
      { tage := tage, vorher := vorher, pflichtig := p.pflichtig, minderjaehrig := m, befreit := a.befreit } ≤ 38892 :=
    Nat.mul_le_mul hle hz
  unfold betrag rechne at h
  rw [hs] at h
  simp only at h
  split at h
  · cases h
  unfold Krankenanstalten.Kostenbeitrag.betrag at h
  simp only at h
  split at h
  · cases h; omega
  · split at h
    · cases h; omega
    · cases h
    · cases h; exact hb

/-- Die Werte für 2026 sind die, mit denen `KAKuG.Kostenbeitrag` rechnet. -/
theorem wien_2026_wie_kakug :
    satzCent 2026 = some KAKuG.Kostenbeitrag.wien.kostenbeitrag ∧
    satzErmaessigtCent 2026 = some KAKuG.Kostenbeitrag.wienErmaessigt.kostenbeitrag := by decide

example : betrag 2027 musterPflicht keineAusnahme hohesEinkommen false 40 0 = .cent 38892 := by decide
/-- Anwendung von `wien_hoechstens_2027`. -/
example : (38892 : Nat) ≤ 38892 :=
  wien_hoechstens_2027 musterPflicht keineAusnahme hohesEinkommen false 40 0 38892 (by decide)
example : betrag 2026 musterPflicht keineAusnahme hohesEinkommen false 10 0 = .cent 13410 := by decide
example : betrag 2026 musterPflicht keineAusnahme geringesEinkommen false 10 0 = .cent 9900 := by decide
example : betrag 2027 musterPflicht keineAusnahme geringesEinkommen false 10 0 = .cent 10250 := by decide
example : betrag 2027 musterPflicht keineAusnahme ⟨false, 85306, 0⟩ false 1 0 = .cent 1025 := by decide
example : betrag 2027 musterPflicht keineAusnahme ⟨false, 85307, 0⟩ false 1 0 = .cent 1389 := by decide
example : betrag 2025 musterPflicht keineAusnahme hohesEinkommen false 3 0 = .keinBetragErfasst := by decide
example : betrag 2028 musterPflicht keineAusnahme geringesEinkommen false 3 0 = .keinBetragErfasst := by decide
example : betrag 2027 musterPflicht keineAusnahme hohesEinkommen false 1 27 = .cent 1389 := by decide
example : betrag 2027 musterPflicht keineAusnahme hohesEinkommen false 1 28 = .cent 0 := by decide
example : betrag 2027 musterPflicht keineAusnahme hohesEinkommen true 3 0 = .cent 0 := by decide
example : betrag 2027 { musterPflicht with allgemeineKlasse := false } keineAusnahme hohesEinkommen false 3 0 = .cent 0 := by
  decide
example : betrag 2027 { musterPflicht with lkfFonds := false } keineAusnahme hohesEinkommen false 3 0 = .cent 0 := by decide
example : betrag 2027 { musterPflicht with lkfFonds := false, gebuehrenZurGaenze := true } keineAusnahme hohesEinkommen false
    3 0 = .cent 4167 := by decide
example : betrag 2027 musterPflicht { keineAusnahme with bundesrecht := true, nachgewiesenOderBekanntgegeben := true }
    hohesEinkommen false 3 0 = .cent 0 := by decide
example : betrag 2027 musterPflicht { keineAusnahme with organspende := true, nachgewiesenOderBekanntgegeben := true }
    hohesEinkommen false 3 0 = .cent 0 := by decide
example : betrag 2027 musterPflicht { keineAusnahme with schutzbeduerftig := .ja, nachgewiesenOderBekanntgegeben := true }
    hohesEinkommen false 3 0 = .cent 0 := by decide
example : betrag 2027 musterPflicht { keineAusnahme with schutzbeduerftig := .offen, nachgewiesenOderBekanntgegeben := true }
    hohesEinkommen false 3 0 = .offen := by decide
example : betrag 2027 musterPflicht { keineAusnahme with schutzbeduerftig := .offen } hohesEinkommen false 3 0
    = .cent 4167 := by decide
example : betrag 2027 { musterPflicht with art := .privatGemeinnuetzig } keineAusnahme hohesEinkommen false 3 0
    = .cent 4167 := by decide
example : betrag 2027 { musterPflicht with art := .privat } keineAusnahme hohesEinkommen false 3 0 = .offen := by decide
example : betrag 2028 { musterPflicht with art := .privat } keineAusnahme hohesEinkommen false 3 0 = .keinBetragErfasst := by
  decide
example : nettoeinkommen 100000 20000 15000 = 65000 := by decide
example : nettoeinkommen 100000 100000 0 = 0 := by decide
example : fondsbeitrag 2027 true musterPflicht keineAusnahme false 40 0 = .cent 4060 := by decide
example : fondsbeitrag 2027 false musterPflicht keineAusnahme false 3 0 = .cent 0 := by decide
example : fondsbeitrag 2025 false musterPflicht keineAusnahme false 3 0 = .keinBetragErfasst := by decide
example : fondsbeitrag 2025 true musterPflicht keineAusnahme false 3 0 = .keinBetragErfasst := by decide
example : entschaedigungsbeitrag 2027 true false .oeffentlich keineAusnahme false 40 0 = .cent 2044 := by decide
example : entschaedigungsbeitrag 2027 false true .oeffentlich keineAusnahme false 3 0 = .cent 219 := by decide
example : entschaedigungsbeitrag 2027 false false .oeffentlich keineAusnahme false 3 0 = .cent 0 := by decide
example : entschaedigungsbeitrag 2027 true false .oeffentlich keineAusnahme true 3 0 = .cent 0 := by decide
example : entschaedigungsbeitrag 2027 true false .privat keineAusnahme false 3 0 = .offen := by decide
example : entschaedigungsbeitrag 2028 true false .oeffentlich keineAusnahme false 3 0 = .keinBetragErfasst := by decide

end AustrianLawLean.WrKAG.Kostenbeitrag
