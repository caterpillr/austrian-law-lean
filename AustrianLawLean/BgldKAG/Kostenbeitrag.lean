import AustrianLawLean.Krankenanstalten.Kostenbeitrag
import AustrianLawLean.Krankenanstalten.Anstaltsart

/-!
# Burgenländisches Krankenanstaltengesetz 2000: Kostenbeitrag je Verpflegstag (§ 57 Bgld. KAG 2000)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 31. Dezember 2026 (Gesetzesnummer 20000055): § 57 (`LBG40019640`). Quelle:
Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Ergänzend gelesen, nicht modelliert: §§ 75 und 58 Bgld. KAG 2000 (Geltungsbereich für private Spitäler), § 27a KAKuG.

* **§ 57 Abs 1:** „Von sozialversicherten Patienten der allgemeinen Gebührenklasse, für deren Anstaltspflege als Sachleistung entweder
  LKF-Gebührenersätze oder Pflegegebührenersätze durch den Burgenländischen Gesundheitsfonds oder Gebührenersätze zur Gänze durch einen
  Träger der Sozialversicherung getragen werden, ist durch den Träger der Krankenanstalt ein Kostenbeitrag pro Verpflegstag in der Höhe
  von 5,23 Euro einzuheben. Dieser Beitrag darf pro Patient für höchstens 28 Kalendertage in jedem Kalenderjahr eingehoben werden. Er ist
  auch für den Aufnahme- und Entlassungstag zu leisten. Im Falle einer Transferierung ist der Kostenbeitrag für den Tag der
  Transferierung nur von jener Krankenanstalt einzuheben, in welche der Patient transferiert wird.“
* **§ 57 Abs 2:** „Von der Kostenbeitragspflicht sind jedenfalls ausgenommen: 1. Personen, die selbst oder für die Dritte die
  festgesetzte LKF-Gebühr oder Pflegegebühr bezahlen; 2. Personen, die nach sozialversicherungsrechtlichen Vorschriften einen
  Selbstbehalt zu leisten haben oder von der Entrichtung der Rezeptgebühr befreit sind sowie jene Personen, für die eine besondere
  soziale Schutzbedürftigkeit gegeben ist, wobei die Familien-, Einkommens- und Vermögensverhältnisse sowie Art und Dauer der Erkrankung
  zu berücksichtigen sind; 3. Personen, die Anstaltspflege im Fall der Mutterschaft, im Krankheitsfall im Zusammenhang mit der
  Mutterschaft oder als Folge der Niederkunft in Anspruch nehmen, sowie 4. Personen, die zum Zweck der Organspende stationär
  aufgenommen werden.“
* **§ 57 Abs 3, 6 und 8:** weitere Beiträge von 1,45 und 0,73 Euro, Abs 2 gilt sinngemäß; „Die Kostenbeiträge gemäß Abs. 1, 3 und 6
  sind für Personen, die das 18. Lebensjahr noch nicht vollendet haben, nicht einzuheben.“
* **§ 57 Abs 5:** Der Beitrag nach Abs 1 wird jährlich nach dem Verbraucherpreisindex geändert und im Landesgesetzblatt verlautbart.

**Betrag:** Die 5,23 Euro sind der Ausgangsbetrag. Kundgemacht: LGBl. Nr. 94/2025 (10,60 Euro je Verpflegstag für 2026) und
LGBl. Nr. 83/2026 (11,00 Euro für 2027), beide Kundmachungen der Landesregierung.

**Ausländische Staatsangehörige:** § 60 Abs 1 erlaubt der Landesregierung, durch Verordnung statt der Gebühren und Kostenbeiträge
die tatsächlichen Behandlungskosten vorzusehen. Ob eine Verordnung das für eine Person tut, ist Eingabe
(`behandlungskostenStattBeitrag`).

**Private Spitäler:** § 75 Abs 2 erklärt § 57 für private gemeinnützige Krankenanstalten für anwendbar. Andere private nennt er nicht:
dort gibt `betrag` `offen`.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Grundsatzgesetz:** § 27a Abs 1 KAKuG nimmt Personen aus, für die schon ein Kostenbeitrag nach einem anderen Bundesgesetz
  bezahlt wird. § 57 Abs 2 nennt diese Gruppe nicht (er nennt Personen mit sozialversicherungsrechtlichem Selbstbehalt).
  **Modell:** `offen`, wenn nur dieser Grund vorliegt.
* **Organspende:** Z 4 nennt die Aufnahme ‚zum Zweck‘ der Organspende, § 27a KAKuG die Anstaltspflege ‚im Zusammenhang‘ damit, also
  weiter. Das Modell folgt dem Landesgesetz.

## Geltungsbeginn

Erfasst sind nur Verpflegstage der Jahre 2026 und 2027 (LGBl. Nr. 94/2025 und Nr. 83/2026). § 57 Abs 8 gilt seit 1. Jänner 2017.

## Rechtsprechung

Nicht abgefragt.

## Befunde

* **Höchstens 28 Tage je Jahr (`bgld_hoechstens_2026`):** 2026 also höchstens 296,80 Euro.
* **Aufnahme- und Entlassungstag zählen (ausgewiesen: Definition):** Aufnahme am Abend und Entlassung am nächsten Morgen sind zwei Tage.

## Mutation

`tools/mutiere.py` (31. Dezember 2026): 54 gültige Mutanten, 53 getötet. Der Überlebende vertauscht die Glieder von `Wertung.oder`;
das ist gleichwertig.

## Nicht modelliert

* Die Vorschreibung und Einbringung (außerhalb von § 57) und damit Zahlungsfrist und Rechtsmittel.
* Der Kostenbeitrag nach § 447f Abs 7 ASVG (nur als Eingabe `bundesrecht`).
* §§ 57 Abs 4 und 7: Weiterleitung und Verwendung der Beiträge; der Anspruch auf Entschädigung nach Abs 7 selbst.
* Übrige Bestimmungen des Gesetzes: ohne Wirkung auf den Kostenbeitrag.
-/

-- Modultabelle: § 57 Bgld. KAG 2000 (Kostenbeitrag je Verpflegstag) | `bgld_hoechstens_2026`, `bgld_ohne_grundsatzausnahme`

namespace AustrianLawLean.BgldKAG.Kostenbeitrag

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Krankenanstalten.Kostenbeitrag
open AustrianLawLean.Krankenanstalten

/-- Der kundgemachte Betrag je Verpflegstag in Cent (LGBl. Nr. 94/2025 für 2026, Nr. 83/2026 für 2027).
@key 20000055/p57/abs5/satz4 -/
def satzCent : Nat → Option Nat
  | 2026 => some 1060
  | 2027 => some 1100
  | _ => none

/-- § 57 Abs 1 Satz 2: höchstens 28 Kalendertage je Kalenderjahr.
@key 20000055/p57/abs1/satz2 -/
def hoechstdauer : Nat := 28

/-- Die Voraussetzungen nach § 57 Abs 1 Satz 1. -/
structure Pflicht where
  art : Anstaltsart
  sozialversichert : Bool
  allgemeineKlasse : Bool
  /-- LKF- oder Pflegegebührenersätze durch den Burgenländischen Gesundheitsfonds. -/
  ersaetzeFonds : Bool
  /-- Gebührenersätze zur Gänze durch einen Sozialversicherungsträger. -/
  ersaetzeSVTraeger : Bool
  /-- § 60 Abs 1: statt des Kostenbeitrags sind nach Verordnung die tatsächlichen Behandlungskosten zu zahlen. -/
  behandlungskostenStattBeitrag : Bool

/-- @key 20000055/p57/abs1/satz1 -/
def Pflicht.pflichtig (p : Pflicht) : Bool :=
  p.sozialversichert && p.allgemeineKlasse && (p.ersaetzeFonds || p.ersaetzeSVTraeger)
    && !p.behandlungskostenStattBeitrag

/-- Ausnahmen nach § 57 Abs 2 und nach dem Grundsatzgesetz. -/
structure Ausnahmen where
  /-- Z 1: die Person oder ein Dritter bezahlt die LKF-Gebühr oder Pflegegebühr. -/
  bezahltGebuehrSelbst : Bool
  /-- Z 2: sozialversicherungsrechtlicher Selbstbehalt. -/
  selbstbehalt : Bool
  /-- Z 2: von der Rezeptgebühr befreit. -/
  rezeptgebuehrBefreit : Bool
  /-- Z 2: besondere soziale Schutzbedürftigkeit nach den Verhältnissen (Wertung). -/
  schutzbeduerftig : Wertung
  /-- Z 3: Mutterschaft, damit zusammenhängende Krankheit, Folge der Niederkunft. -/
  mutterschaft : Bool
  /-- Z 4: zum Zweck der Organspende stationär aufgenommen. -/
  organspende : Bool
  /-- Nur § 27a KAKuG: Es wird schon ein Kostenbeitrag nach einem anderen Bundesgesetz bezahlt. -/
  bundesrecht : Bool

/-- Ein Ausnahmegrund liegt vor. Der nur im Grundsatzgesetz genannte Grund macht das Ergebnis offen.
@key 20000055/p57/abs2/satz1
@key 20000055/p57/abs2/z1
@key 20000055/p57/abs2/z2
@key 20000055/p57/abs2/z3
@key 20000055/p57/abs2/z4 -/
def Ausnahmen.befreit (a : Ausnahmen) : Wertung :=
  Wertung.oder
    (Wertung.ofBool (a.bezahltGebuehrSelbst || a.selbstbehalt || a.rezeptgebuehrBefreit || a.mutterschaft
      || a.organspende))
    (Wertung.oder a.schutzbeduerftig (if a.bundesrecht then .offen else .nein))

/-- § 57 Abs 1 Satz 3: Aufnahme- und Entlassungstag zählen beide; `none`, wenn die Entlassung vor der Aufnahme liegt.
@key 20000055/p57/abs1/satz3 -/
def verpflegstage (auf ab : Nat) : Option Nat := if ab < auf then none else some (kalendertage auf ab)

/-- § 57 Abs 1 Satz 4: Bei einer Transferierung am Tag `u` zählt dieser Tag nur im übernehmenden Spital. Die Zahl der Tage
im abgebenden und im übernehmenden Spital; `none` bei unmöglichen Angaben.
@key 20000055/p57/abs1/satz4 -/
def tageBeiTransferierung (auf u ab : Nat) : Option (Nat × Nat) :=
  if auf ≤ u ∧ u ≤ ab then some (u - auf, kalendertage u ab) else none

/-- Mit der Transferierung entsteht kein Tag doppelt und keiner geht verloren. -/
theorem bgld_transferierung_summe (auf u ab a b : Nat) (h : tageBeiTransferierung auf u ab = some (a, b)) :
    a + b = kalendertage auf ab := by
  unfold tageBeiTransferierung at h
  split at h
  · simp only [Option.some.injEq, Prod.mk.injEq] at h
    obtain ⟨ha, hb⟩ := h
    subst ha hb
    unfold kalendertage
    omega
  · cases h

/-- Der Beitrag für die Tage eines Kalenderjahres. § 57 Abs 8: nicht für unter 18-Jährige.
@key 20000055/p57/abs8
@nicht-modelliert 20000055/p57/abs4: Einhebung für den Gesundheitsfonds, ohne Wirkung auf die Höhe.
@nicht-modelliert 20000055/p57/abs5/satz1: Anpassung nach dem Verbraucherpreisindex; der kundgemachte Betrag steht in `satzCent`.
@nicht-modelliert 20000055/p57/abs5/satz2: Indexzahl September, Teil der Berechnung durch die Landesregierung.
@nicht-modelliert 20000055/p57/abs5/satz3: Rundung auf 10 Cent, Teil der Berechnung durch die Landesregierung. -/
def betrag (jahr : Nat) (p : Pflicht) (a : Ausnahmen) (minderjaehrig : Bool) (tage vorher : Nat) : Beitrag :=
  let b := Krankenanstalten.Kostenbeitrag.betrag (satzCent jahr) hoechstdauer
    { tage := tage, vorher := vorher, pflichtig := p.pflichtig, minderjaehrig := minderjaehrig,
      befreit := a.befreit }
  if p.art == .privat && b != .keinBetragErfasst then .offen else b

/-- § 57 Abs 3: der weitere Beitrag von 1,45 Euro je Verpflegstag, mit den Ausnahmen des Abs 2.
@key 20000055/p57/abs3/satz1
@key 20000055/p57/abs3/satz2
@key 20000055/p57/abs3/satz3
@key 20000055/p57/abs3/satz4 -/
def fondsbeitrag (jahr : Nat) (p : Pflicht) (a : Ausnahmen) (minderjaehrig : Bool) (tage vorher : Nat) : Beitrag :=
  let b := Krankenanstalten.Kostenbeitrag.betrag ((satzCent jahr).map fun _ => 145) hoechstdauer
    { tage := tage, vorher := vorher, pflichtig := p.pflichtig, minderjaehrig := minderjaehrig,
      befreit := a.befreit }
  if p.art == .privat && b != .keinBetragErfasst then .offen else b

/-- § 57 Abs 6: der Beitrag von 0,73 Euro, für Sozialversicherte der allgemeinen Klasse und für die Sonderklasse, mit den
Ausnahmen des Abs 2.
@key 20000055/p57/abs6/satz1
@key 20000055/p57/abs6/satz2
@nicht-modelliert 20000055/p57/abs7/satz1: Verwendung für Entschädigungen, ohne Wirkung auf die Höhe.
@nicht-modelliert 20000055/p57/abs7/satz2: Anspruch auf Entschädigung, kein Kostenbeitrag. -/
def entschaedigungsbeitrag (jahr : Nat) (p : Pflicht) (sonderklasse : Bool) (a : Ausnahmen) (minderjaehrig : Bool)
    (tage vorher : Nat) : Beitrag :=
  let b := Krankenanstalten.Kostenbeitrag.betrag ((satzCent jahr).map fun _ => 73) hoechstdauer
    { tage := tage, vorher := vorher,
      pflichtig := (p.sozialversichert && p.allgemeineKlasse || sonderklasse) && !p.behandlungskostenStattBeitrag,
      minderjaehrig := minderjaehrig, befreit := a.befreit }
  if p.art == .privat && b != .keinBetragErfasst then .offen else b

/-- 2026 ergibt kein Aufruf mehr als 296,80 Euro. -/
theorem bgld_hoechstens_2026 (p : Pflicht) (a : Ausnahmen) (m : Bool) (tage vorher c : Nat)
    (h : betrag 2026 p a m tage vorher = .cent c) : c ≤ 29680 := by
  unfold betrag at h
  simp only at h
  split at h
  · cases h
  unfold Krankenanstalten.Kostenbeitrag.betrag at h
  simp only [satzCent] at h
  split at h
  · cases h; omega
  · split at h
    · cases h; omega
    · cases h
    · simp at h
      subst h
      have := zaehltage_le_hoechst hoechstdauer
        { tage := tage, vorher := vorher, pflichtig := p.pflichtig, minderjaehrig := m, befreit := a.befreit }
      simp only [hoechstdauer] at this ⊢
      omega

/-- Musterfälle nur für die Beispiele. -/
def musterPflicht : Pflicht := ⟨.oeffentlich, true, true, true, false, false⟩
def musterAusnahmen : Ausnahmen := ⟨false, false, false, .nein, false, false, false⟩

/-- Wer nur den bundesrechtlichen Grund hat, den das Landesgesetz nicht nennt, erhält `offen`. -/
theorem bgld_ohne_grundsatzausnahme :
    betrag 2027 musterPflicht { musterAusnahmen with bundesrecht := true } false 3 0 = .offen := by decide

example : betrag 2026 musterPflicht musterAusnahmen false 40 0 = .cent 29680 := by decide
/-- Anwendung von `bgld_hoechstens_2026`. -/
example : (29680 : Nat) ≤ 29680 :=
  bgld_hoechstens_2026 musterPflicht musterAusnahmen false 40 0 29680 (by decide)
example : betrag 2027 musterPflicht musterAusnahmen false 40 0 = .cent 30800 := by decide
example : betrag 2025 musterPflicht musterAusnahmen false 3 0 = .keinBetragErfasst := by decide
example : betrag 2028 musterPflicht musterAusnahmen false 3 0 = .keinBetragErfasst := by decide
example : betrag 2026 musterPflicht musterAusnahmen false 1 27 = .cent 1060 := by decide
example : betrag 2026 musterPflicht musterAusnahmen false 1 28 = .cent 0 := by decide
example : betrag 2026 musterPflicht musterAusnahmen true 3 0 = .cent 0 := by decide
example : betrag 2026 { musterPflicht with sozialversichert := false } musterAusnahmen false 3 0 = .cent 0 := by decide
example : betrag 2026 { musterPflicht with allgemeineKlasse := false } musterAusnahmen false 3 0 = .cent 0 := by decide
example : betrag 2026 { musterPflicht with ersaetzeFonds := false } musterAusnahmen false 3 0 = .cent 0 := by decide
example : betrag 2026 { musterPflicht with ersaetzeFonds := false, ersaetzeSVTraeger := true } musterAusnahmen false 3 0
    = .cent 3180 := by decide
example : betrag 2026 { musterPflicht with behandlungskostenStattBeitrag := true } musterAusnahmen false 3 0 = .cent 0 := by
  decide
example : betrag 2026 musterPflicht { musterAusnahmen with bezahltGebuehrSelbst := true } false 3 0 = .cent 0 := by decide
example : betrag 2026 musterPflicht { musterAusnahmen with selbstbehalt := true } false 3 0 = .cent 0 := by decide
example : betrag 2026 musterPflicht { musterAusnahmen with rezeptgebuehrBefreit := true } false 3 0 = .cent 0 := by decide
example : betrag 2026 musterPflicht { musterAusnahmen with mutterschaft := true } false 3 0 = .cent 0 := by decide
example : betrag 2026 musterPflicht { musterAusnahmen with organspende := true } false 3 0 = .cent 0 := by decide
example : betrag 2026 musterPflicht { musterAusnahmen with schutzbeduerftig := .ja } false 3 0 = .cent 0 := by decide
example : betrag 2026 musterPflicht { musterAusnahmen with schutzbeduerftig := .offen } false 3 0 = .offen := by decide
example : betrag 2026 musterPflicht { musterAusnahmen with rezeptgebuehrBefreit := true, bundesrecht := true } false 3 0
    = .cent 0 := by decide
example : betrag 2026 { musterPflicht with art := .privatGemeinnuetzig } musterAusnahmen false 3 0 = .cent 3180 := by decide
example : betrag 2026 { musterPflicht with art := .privat } musterAusnahmen false 3 0 = .offen := by decide
example : betrag 2028 { musterPflicht with art := .privat } musterAusnahmen false 3 0 = .keinBetragErfasst := by decide
example : fondsbeitrag 2026 musterPflicht musterAusnahmen false 40 0 = .cent 4060 := by decide
example : fondsbeitrag 2026 musterPflicht { musterAusnahmen with mutterschaft := true } false 3 0 = .cent 0 := by decide
example : fondsbeitrag 2026 { musterPflicht with art := .privat } musterAusnahmen false 3 0 = .offen := by decide
example : fondsbeitrag 2025 musterPflicht musterAusnahmen false 3 0 = .keinBetragErfasst := by decide
example : entschaedigungsbeitrag 2027 musterPflicht false musterAusnahmen false 40 0 = .cent 2044 := by decide
example : entschaedigungsbeitrag 2027 { musterPflicht with allgemeineKlasse := false } true musterAusnahmen false 3 0
    = .cent 219 := by decide
example : entschaedigungsbeitrag 2027 { musterPflicht with allgemeineKlasse := false } false musterAusnahmen false 3 0
    = .cent 0 := by decide
example : entschaedigungsbeitrag 2027 { musterPflicht with sozialversichert := false } false musterAusnahmen false 3 0
    = .cent 0 := by decide
example : entschaedigungsbeitrag 2027 { musterPflicht with art := .privat } true musterAusnahmen false 3 0 = .offen := by
  decide
example : entschaedigungsbeitrag 2027 musterPflicht false musterAusnahmen true 3 0 = .cent 0 := by decide
example : entschaedigungsbeitrag 2027 { musterPflicht with behandlungskostenStattBeitrag := true } true musterAusnahmen false
    3 0 = .cent 0 := by decide
example : verpflegstage 10 11 = some 2 := by decide
example : verpflegstage 10 10 = some 1 := by decide
example : verpflegstage 10 9 = none := by decide
example : tageBeiTransferierung 10 14 20 = some (4, 7) := by decide
example : tageBeiTransferierung 10 10 10 = some (0, 1) := by decide
example : tageBeiTransferierung 10 9 20 = none := by decide
example : tageBeiTransferierung 10 21 20 = none := by decide
/-- Anwendung von `bgld_transferierung_summe`. -/
example : 4 + 7 = kalendertage 10 20 := bgld_transferierung_summe 10 14 20 4 7 (by decide)

end AustrianLawLean.BgldKAG.Kostenbeitrag
