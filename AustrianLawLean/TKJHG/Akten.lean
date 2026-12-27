import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Tiroler Kinder- und Jugendhilfegesetz (TKJHG): Dokumentation und Aufbewahrung (§§ 17 und 45 Abs 8)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 27. Dezember 2026. Gesetzesnummer 20000550. Dokumentnummern: § 17 `LTI40045538` (ab
1. 2. 2021), § 45 `LTI40045551`; frühere Fassung von § 17 zum 1. 1. 2020: `LTI40035481`. Quelle: Rechtsinformationssystem des
Bundes (RIS), CC BY 4.0.

## Wortlaut

§ 17 Abs 4: „Bei einem Wechsel der Zuständigkeit oder bei der Gewährung von Erziehungshilfen bei Gefahr im Verzug im Sinn des
§ 6 Abs. 4 ist die Dokumentation der bisherigen Leistungserbringung an den örtlich zuständigen Kinder- und Jugendhilfeträger zu
übergeben.“

§ 17 Abs 5: „Der Kinder- und Jugendhilfeträger hat Dokumentationen von Pflege- und Adoptivkindern sowie von Minderjährigen und
jungen Erwachsenen, denen volle Erziehung gewährt wurde, 50 Jahre ab dem vollendeten 18. Lebensjahr des Minderjährigen bzw. des
jungen Erwachsenen aufzubewahren. Die Dokumentation über Gefährdungsmeldungen und Gefährdungsabklärungen, über Leistungen des
psychologischen Dienstes sowie über die Gewährung der Leistung der Unterstützung der Erziehung sind vom Kinder- und
Jugendhilfeträger zehn Jahre ab dem vollendeten 18. Lebensjahr des Minderjährigen bzw. des jungen Erwachsenen aufzubewahren.“

§ 17 Abs 6: „Träger einer vom Kinder- und Jugendhilfeträger beauftragten Kinder- und Jugendhilfeeinrichtung oder Facheinrichtung
sowie beauftragte fachlich qualifiziere Personen (§ 4 Abs. 3) haben die Dokumentationen von Minderjährigen und jungen
Erwachsenen, denen a) volle Erziehung gewährt wurde 50 Jahre und b) Unterstützung der Erziehung oder Hilfen eines sozialen
Dienstes gewährt wurde zehn Jahre, jeweils ab dem vollendeten 18. Lebensjahr des Minderjährigen bzw. des jungen Erwachsenen
aufzubewahren.“

§ 45 Abs 8 Satz 1: „Personenbezogene Daten dürfen nur so lange aufbewahrt werden, als es für die Zwecke, für die sie verarbeitet
wurden, erforderlich ist.“

## Rechtsprechung

* Abfragen `TKJHG §17` und `TKJHG §45` (Vwgh, Lvwg): 0 Treffer in den Rechtssätzen (27. 12. 2026).

## Lesarten

* **Mehrere Leistungen.** Fallen mehrere Gründe zusammen, gilt die längste der genannten Fristen.
* **Fristende.** Die Frist läuft ab dem 18. Geburtstag; am Tag, an dem die Jahre ablaufen (derselbe Tag des Jahres), lässt das
  Modell offen, ob die Pflicht noch besteht.
* **Ältere Akten.** § 50 enthält keine Übergangsregel für die 2021 eingefügten Fristen. Das Modell wendet sie auf jede heute
  vorhandene Dokumentation an und gibt für Entscheidungstage vor dem 1. 2. 2021 `none`.
* **Nicht genannte Fälle.** Wo keine Frist angeordnet ist, gibt `jahre…` `none`; das heißt nicht, dass nichts aufzubewahren wäre.
  Für personenbezogene Daten gilt dann § 45 Abs 8 Satz 1 (so lange wie erforderlich).

## Befunde

* Für die beauftragte Einrichtung nennt § 17 Abs 6 weder Pflege- und Adoptivkinder noch Gefährdungsmeldungen, für den
  Kinder- und Jugendhilfeträger nennt § 17 Abs 5 die sozialen Dienste nicht (`abs5_ohne_sozialen_dienst`,
  `abs6_ohne_pflegekind`).
* § 45 Abs 8 nennt für die personenbezogenen Daten die sozialen Dienste ebenfalls nicht.
* Kommt ein Grund hinzu, wird keine Frist kürzer (`jahreDokumentation_monoton`).

## Geltungsbeginn

§ 17 Abs 5 und 6 und § 45 Abs 8 in dieser Fassung seit 1. 2. 2021 (RIS). Die Fassung von § 17 zum 1. 1. 2020 enthielt keine
Aufbewahrungsfristen; für Entscheidungstage vor dem 1. 2. 2021 gibt `pflichtBesteht` `none`. Die Übergabepflicht des § 17 Abs 4
stand schon in `LTI40035481`; `uebergabePflicht` rechnet ab der Stammfassung (20. 12. 2013).

## Nicht modelliert

* § 17 Abs 1 bis 3 (Inhalt der Dokumentation).
* § 45 Abs 1 bis 7 und 9 bis 11, § 46 (Datenarten, Abfragen und deren Protokoll), § 45 Abs 9 (keine zusätzlichen Unterlagen bei
  automatisierter Verarbeitung).
-/

-- Modultabelle: §§ 17, 45 Abs 8 TKJHG | `jahreDokumentation_monoton`, `abs5_ohne_sozialen_dienst`

namespace AustrianLawLean.TKJHG.Akten

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Wer dokumentiert. -/
inductive Stelle where
  /-- Kinder- und Jugendhilfeträger (§ 17 Abs 5). -/
  | traeger
  /-- Träger beauftragter Einrichtungen und beauftragte Fachpersonen (§ 17 Abs 6). -/
  | beauftragte
  deriving DecidableEq, Repr

/-- Was dem Kind oder jungen Erwachsenen gewährt wurde oder geschehen ist. -/
structure Leistungen where
  volleErziehung : Bool
  pflegeOderAdoptivkind : Bool
  gefaehrdungsmeldungOderAbklaerung : Bool
  psychologischerDienst : Bool
  unterstuetzungDerErziehung : Bool
  sozialerDienst : Bool
  deriving DecidableEq, Repr

/-- Die 50-Jahres-Gründe. -/
def lang (s : Stelle) (l : Leistungen) : Bool :=
  match s with
  | .traeger => l.volleErziehung || l.pflegeOderAdoptivkind
  | .beauftragte => l.volleErziehung

/-- Die 10-Jahres-Gründe. -/
def kurz (s : Stelle) (l : Leistungen) : Bool :=
  match s with
  | .traeger => l.gefaehrdungsmeldungOderAbklaerung || l.psychologischerDienst || l.unterstuetzungDerErziehung
  | .beauftragte => l.unterstuetzungDerErziehung || l.sozialerDienst

/-- § 17 Abs 5 und 6: Aufbewahrungsjahre der Dokumentation ab dem 18. Geburtstag. `none`, wo keine Frist genannt ist. -/
def jahreDokumentation (s : Stelle) (l : Leistungen) : Option Nat :=
  if lang s l then some 50 else if kurz s l then some 10 else none

/-- § 45 Abs 8 Satz 2 und 3: Aufbewahrungsjahre der personenbezogenen Daten ab dem 18. Geburtstag. -/
def jahreDaten (l : Leistungen) : Option Nat :=
  if l.volleErziehung || l.pflegeOderAdoptivkind then some 50
  else if l.gefaehrdungsmeldungOderAbklaerung || l.psychologischerDienst || l.unterstuetzungDerErziehung then some 10
  else none

/-- § 45 Abs 8 Satz 2 und 4: Sind die Unterlagen archivwürdig? Ja bei den 50-Jahres-Gründen; bei Unterstützung der Erziehung ist es
im Einzelfall zu prüfen (`offen`). Zu den übrigen Leistungen sagt die Bestimmung nichts (`none`). -/
def archivwuerdig (l : Leistungen) : Option Wertung :=
  if l.volleErziehung || l.pflegeOderAdoptivkind then some .ja
  else if l.unterstuetzungDerErziehung then some .offen
  else none

/-- Besteht die Aufbewahrungspflicht am Tag `stichtag` für eine Person mit Geburtsdatum `geburt` bei `jahre` Jahren? `none` vor
dem 1. 2. 2021. -/
def pflichtBesteht (stichtag geburt : Datum) (jahre : Nat) : Option Wertung :=
  if Datum.lt stichtag ⟨2021, 2, 1⟩ then none
  else
    let ende := Datum.plusJahre geburt (18 + jahre)
    some (if Datum.lt stichtag ende then .ja else if stichtag = ende then .offen else .nein)

/-- § 17 Abs 4: Ist die Dokumentation der bisherigen Leistungen an den zuständigen Träger zu übergeben? -/
def uebergabePflicht (stichtag : Datum) (zustaendigkeitswechsel erziehungshilfeBeiGefahrImVerzug : Bool) : Wertung :=
  if Datum.lt stichtag ⟨2013, 12, 20⟩ then .offen
  else Wertung.ofBool (zustaendigkeitswechsel || erziehungshilfeBeiGefahrImVerzug)

/-! ## Sätze und Beispiele -/

/-- Nur ein sozialer Dienst: Beim Träger ordnet § 17 Abs 5 keine Frist an, bei der beauftragten Einrichtung nach Abs 6 zehn
Jahre. -/
theorem abs5_ohne_sozialen_dienst :
    jahreDokumentation .traeger ⟨false, false, false, false, false, true⟩ = none ∧
    jahreDokumentation .beauftragte ⟨false, false, false, false, false, true⟩ = some 10 ∧
    jahreDaten ⟨false, false, false, false, false, true⟩ = none := by decide

/-- Ein Pflegekind ohne volle Erziehung: Der Träger hat 50 Jahre aufzubewahren, § 17 Abs 6 nennt für die beauftragte
Einrichtung keine Frist. -/
theorem abs6_ohne_pflegekind :
    jahreDokumentation .traeger ⟨false, true, false, false, false, false⟩ = some 50 ∧
    jahreDokumentation .beauftragte ⟨false, true, false, false, false, false⟩ = none := by decide

/-- Ordnung der Fristen: keine Frist vor 10 Jahren vor 50 Jahren. -/
def rang : Option Nat → Nat
  | none => 0
  | some n => n

/-- Kommt ein Grund hinzu (jedes Feld von `falsch` auf `wahr`), wird keine Dokumentationsfrist kürzer. -/
theorem jahreDokumentation_monoton (s : Stelle) (a b : Leistungen)
    (h1 : a.volleErziehung = true → b.volleErziehung = true)
    (h2 : a.pflegeOderAdoptivkind = true → b.pflegeOderAdoptivkind = true)
    (h3 : a.gefaehrdungsmeldungOderAbklaerung = true → b.gefaehrdungsmeldungOderAbklaerung = true)
    (h4 : a.psychologischerDienst = true → b.psychologischerDienst = true)
    (h5 : a.unterstuetzungDerErziehung = true → b.unterstuetzungDerErziehung = true)
    (h6 : a.sozialerDienst = true → b.sozialerDienst = true) :
    rang (jahreDokumentation s a) ≤ rang (jahreDokumentation s b) := by
  have hl : lang s a = true → lang s b = true := by
    intro h
    cases s <;> simp only [lang, Bool.or_eq_true] at h ⊢
    · exact h.imp h1 h2
    · exact h1 h
  have hk : kurz s a = true → kurz s b = true := by
    intro h
    cases s <;> simp only [kurz, Bool.or_eq_true] at h ⊢
    · exact h.imp (Or.imp h3 h4) h5
    · exact h.imp h5 h6
  unfold jahreDokumentation
  cases ha : lang s a
  · cases hb : lang s b
    · cases ka : kurz s a
      · exact Nat.zero_le _
      · simp [hk ka]
    · cases kurz s a <;> simp [rang]
  · simp [hl ha]

/-- Die für personenbezogene Daten angeordnete Frist beträgt, wo eine genannt ist, 10 oder 50 Jahre. Sie ist keine Höchstfrist
(§ 45 Abs 8 Satz 1 und 2). -/
theorem jahreDaten_nur_zehn_oder_fuenfzig (l : Leistungen) : jahreDaten l = none ∨ jahreDaten l = some 10 ∨
    jahreDaten l = some 50 := by
  obtain ⟨a, b, c, d, e, f⟩ := l
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> decide

example :
    jahreDokumentation .traeger ⟨true, false, true, false, false, false⟩ = some 50 ∧
    jahreDokumentation .traeger ⟨false, false, true, false, false, false⟩ = some 10 ∧
    jahreDokumentation .traeger ⟨false, false, false, true, false, false⟩ = some 10 ∧
    jahreDokumentation .traeger ⟨false, false, false, false, true, false⟩ = some 10 ∧
    jahreDokumentation .beauftragte ⟨true, false, false, false, false, false⟩ = some 50 ∧
    jahreDokumentation .beauftragte ⟨false, false, true, true, false, false⟩ = none ∧
    jahreDokumentation .beauftragte ⟨false, false, false, false, true, false⟩ = some 10 ∧
    jahreDaten ⟨false, false, true, false, false, false⟩ = some 10 ∧
    jahreDaten ⟨true, false, false, false, false, false⟩ = some 50 ∧
    jahreDaten ⟨false, true, false, false, false, false⟩ = some 50 ∧
    archivwuerdig ⟨true, false, false, false, false, false⟩ = some .ja ∧
    archivwuerdig ⟨false, false, false, false, true, false⟩ = some .offen ∧
    archivwuerdig ⟨false, false, true, false, false, false⟩ = none := by decide

/-- Grenztage: geboren am 15. 6. 2010. Zehn Jahre ab dem 18. Geburtstag enden am 15. 6. 2038. -/
example :
    pflichtBesteht ⟨2038, 6, 14⟩ ⟨2010, 6, 15⟩ 10 = some .ja ∧ pflichtBesteht ⟨2038, 6, 15⟩ ⟨2010, 6, 15⟩ 10 = some .offen ∧
    pflichtBesteht ⟨2038, 6, 16⟩ ⟨2010, 6, 15⟩ 10 = some .nein ∧
    pflichtBesteht ⟨2078, 6, 14⟩ ⟨2010, 6, 15⟩ 50 = some .ja ∧ pflichtBesteht ⟨2078, 6, 16⟩ ⟨2010, 6, 15⟩ 50 = some .nein ∧
    pflichtBesteht ⟨2036, 2, 28⟩ ⟨2008, 2, 29⟩ 10 = some .ja ∧ pflichtBesteht ⟨2036, 2, 29⟩ ⟨2008, 2, 29⟩ 10 = some .offen ∧
    pflichtBesteht ⟨2021, 1, 31⟩ ⟨2010, 6, 15⟩ 10 = none ∧
    uebergabePflicht ⟨2026, 1, 1⟩ true false = .ja ∧ uebergabePflicht ⟨2026, 1, 1⟩ false true = .ja ∧
    uebergabePflicht ⟨2026, 1, 1⟩ false false = .nein ∧ uebergabePflicht ⟨2013, 12, 19⟩ true true = .offen := by decide +kernel

end AustrianLawLean.TKJHG.Akten
