import AustrianLawLean.OoeProstG.Querschnitt

/-!
# Oö. Sexualdienstleistungsgesetz – Verbote, Bewilligung im Übrigen, Betrieb, Peep-Shows und Strafen

Fassung: RIS, Landesrecht konsolidiert Oberösterreich, „Fassung vom 26.12.2026“; Gesetzesnummer 20000696. Dokumentnummern:
§ 3 LOO40018705, § 4 LOO40012547, § 5 LOO40018706, § 7 LOO40018708, § 8 LOO40018709, § 9 LOO40018710, § 12 LOO40012555,
§ 13 LOO40012556, § 17 LOO40018712. Abgefragt am 26. Dezember 2026.

§ 3 Abs 1 Z 2 bis 4 Oö. SDLG: „bei denen pflegschaftsbehördliche Bedenken bestehen;“ „die kein gültiges Gesundheitsbuch besitzen;“
„bei denen keine Untersuchung gemäß der Oö. Tuberkulose-Reihenuntersuchungsverordnung durchgeführt wurde.“

§ 3 Abs 3 Z 2 Oö. SDLG: „die Ausübung der Sexualdienstleistung außerhalb behördlich bewilligter Bordelle und außerhalb von
Hausbesuchen (§ 13);“

§ 13 Oö. SDLG: „Die Ausübung von Sexualdienstleistungen ist in Wohnungen (Zimmern) von Personen zulässig, welche die
Sexualdienstleistung ausschließlich für sich in Anspruch nehmen, sofern sich in solchen Wohnungen (Zimmern) keine Minderjährigen
aufhalten.“

§ 7 Abs 3 Oö. SDLG: „Die Eigentümerinnen oder Eigentümer jener Grundstücke, deren Grundstücksgrenze vom Bordell höchstens 50 Meter
entfernt ist, sind als Beteiligte zu hören.“

§ 9 Abs 1 Oö. SDLG: „Der Verantwortungsbereich darf sich nicht auf die Bestimmungen des § 8 Abs. 2 Z 1, 6, 8, 9 und 10 erstrecken.“

§ 12 Abs 1 Z 2 Oö. SDLG: „auf Grund der örtlichen oder sachlichen Verhältnisse, wie beispielsweise die Ausstattung der Räumlichkeiten
oder öffentliche Ankündigungen, die Anbahnung oder Ausübung von Sexualdienstleistungen nicht zu erwarten ist, es sei denn, die
Peep-Show wird am Standort eines bewilligten Bordells betrieben.“

§ 17 Abs 2 Oö. SDLG: „Der Versuch ist strafbar.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* VfGH, VwGH, Justiz und LVwG: Suche ‚Sexualdienstleistungsgesetz‘ (Suchstand 26. 12. 2026): VfGH, VwGH und Justiz ohne Treffer, beim
  LVwG Oberösterreich zwei Treffer, keiner zu den hier modellierten Regeln.

## Geltungsbeginn

§§ 3, 5, 7, 8 und 9 stehen im RIS mit Fassungsbeginn 30. März 2018 (LGBl. Nr. 27/2018), §§ 4, 12, 13 seit 29. September 2012.
Frühere Fassungen sind nicht gelesen. Die Funktionen mit Stichtag oder Ereignistag geben für Tage vor dem 30. März 2018 `none` (auch für §§ 4, 12 und 13, deren
Text seit 2012 gilt: die Verweise auf §§ 5 und 6 sind nur in der Fassung 2018 geprüft).

## Befunde

* **Der Abstand zu Schulen und Kindergärten ist keine Voraussetzung einer Peep-Show:** § 12 Abs 1 Z 1 verlangt sinngemäß nur
  § 6 Abs 1 Z 2, 4 und 5 (`peep_ohne_abstand`).
* **Ein Hausbesuch ist nur ein Hausbesuch, wenn keine Minderjährigen da sind:** Sonst ist die Ausübung dort ohne bewilligtes Bordell
  verboten (§ 3 Abs 3 Z 2 mit § 13; `hausbesuch_minderjaehrige`).
* **Die Adressaten unterscheiden sich:** Wer keine verantwortliche Person bestellt (Z 7) oder gegen die Peep-Show-Bewilligung verstößt
  (Z 5), muss Inhaber oder Geschäftsführer sein; bei Z 4 und 6 kann es auch die verantwortliche Person sein (`adressat`).

## Nicht modelliert

* § 3 Abs 3 Z 4 und 5 (Werbung) und Abs 4 (Verordnung der Gemeinde), § 3 Abs 2 (Mitführen des Gesundheitsbuchs).
* § 4 Abs 2 Satz 2 (Befristung, Auflagen), § 5 Abs 4 (Anzeige des Geschäftsführers).
* § 6 Abs 1 Z 2 bis 6 (Wertungen) und Abs 2.
* § 7 Abs 1, Abs 2 außer der Strafregisterbescheinigung, Abs 4; § 8 Abs 2 Z 2 bis 4 und 6 bis 10, Abs 3; § 9 Abs 3 Satz 3
  (Untersagung binnen zwei Monaten) und Abs 4.
* § 12 Abs 2 bis 4, § 14 bis § 16, § 17 Abs 5.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3, 4, 5, 7, 8, 9, 12, 13 und 17 Oö. SDLG (Verbote, Bewilligung, Peep-Show, Strafen) | `peep_ohne_abstand`, `hausbesuch_minderjaehrige`

namespace AustrianLawLean.OoeProstG.Betrieb

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.LandesProstitution.Gemeinsam (zeitfolge unter18)
open AustrianLawLean.OoeProstG.Querschnitt (fassung2018Gilt)

/-! ## Verbote (§ 3 Abs 1 und 3, § 13) -/

/-- Die Tatsachen zu einer ausübenden Person nach § 3 Abs 1. -/
structure Person where
  geburt : Datum
  pflegschaftsbedenken : Bool
  /-- § 2 Z 7: gültiges Gesundheitsbuch vorhanden. -/
  gesundheitsbuch : Bool
  /-- § 3 Abs 1 Z 4: Tuberkulose-Reihenuntersuchung durchgeführt. -/
  tuberkuloseUntersucht : Bool

/-- § 3 Abs 1 Z 1 bis 4: Darf die Person die Sexualdienstleistung anbahnen oder ausüben? `some true` = ein Verbot greift.
`none`: Stichtag vor dem 30. März 2018, oder keines der Verbote Z 2 bis 4 greift und das Geburtsdatum gibt keine Antwort. -/
def personVerboten (stichtag : Datum) (p : Person) : Option Bool :=
  if !fassung2018Gilt stichtag then none
  else if p.pflegschaftsbedenken || !p.gesundheitsbuch || !p.tuberkuloseUntersucht then some true
  else unter18 p.geburt stichtag

/-- Eine erwachsene Person mit allen Nachweisen. -/
def beispielPerson : Person :=
  { geburt := ⟨2000, 1, 1⟩, pflegschaftsbedenken := false, gesundheitsbuch := true, tuberkuloseUntersucht := true }

/-- Am Beispiel: ein fehlendes Gesundheitsbuch oder die fehlende Untersuchung genügen, auch bei Erwachsenen. -/
theorem gesundheitsnachweis_noetig :
    personVerboten ⟨2026, 1, 1⟩ beispielPerson = some false ∧
    personVerboten ⟨2026, 1, 1⟩ { beispielPerson with gesundheitsbuch := false } = some true ∧
    personVerboten ⟨2026, 1, 1⟩ { beispielPerson with tuberkuloseUntersucht := false } = some true ∧
    personVerboten ⟨2026, 1, 1⟩ { beispielPerson with pflegschaftsbedenken := true } = some true ∧
    personVerboten ⟨2026, 1, 1⟩ { beispielPerson with geburt := ⟨2008, 1, 2⟩ } = some true ∧
    personVerboten ⟨2018, 3, 29⟩ beispielPerson = none := by decide +kernel

/-- Ort, an dem die Sexualdienstleistung angebahnt oder ausgeübt wird. -/
inductive Ort where
  | bewilligtesBordell
  /-- § 13: Wohnung oder Zimmer. `nurFuerSich`: die Person dort nimmt die Leistung ausschließlich für sich in Anspruch;
  `minderjaehrige`: Minderjährige halten sich dort auf. -/
  | wohnung (nurFuerSich minderjaehrige : Bool)
  | sonst

/-- § 13: Ist ein Besuch in einer Wohnung ein zulässiger Hausbesuch? -/
def Ort.hausbesuch : Ort → Bool
  | .wohnung n m => n && !m
  | _ => false

/-- § 3 Abs 3 Z 1: Die Anbahnung ist nur in bewilligten Bordellen nicht verboten (Z 1 nennt keinen Hausbesuch). -/
def anbahnungVerboten (stichtag : Datum) (o : Ort) : Option Bool :=
  if fassung2018Gilt stichtag then some (match o with | .bewilligtesBordell => false | _ => true) else none

/-- § 3 Abs 3 Z 2 mit § 13: Die Ausübung ist außerhalb bewilligter Bordelle nur als Hausbesuch nicht verboten. -/
def ausuebungVerboten (stichtag : Datum) (o : Ort) : Option Bool :=
  if fassung2018Gilt stichtag then
    some (match o with | .bewilligtesBordell => false | o => !o.hausbesuch)
  else none

/-- § 3 Abs 3 Z 3: Die entgeltliche oder unentgeltliche Überlassung von Räumen außerhalb bewilligter Bordelle an Personen, die dort
anbahnen oder ausüben, ist verboten. Für die eigene Wohnung beim zulässigen Hausbesuch (§ 13) sagt der Text nicht, ob die Person,
die die Leistung in Anspruch nimmt, damit verboten Räume überlässt: `offen`. -/
def ueberlassungVerboten (stichtag : Datum) (inBewilligtemBordell dortAnbahnungOderAusuebung zulaessigerHausbesuch : Bool) :
    Option Wertung :=
  if fassung2018Gilt stichtag then
    some (if inBewilligtemBordell || !dortAnbahnungOderAusuebung then .nein
      else if zulaessigerHausbesuch then .offen else .ja)
  else none

/-- Ein Hausbesuch mit Minderjährigen ist verboten, ohne sie erlaubt; die Anbahnung außerhalb eines Bordells ist auch dort verboten. -/
theorem hausbesuch_minderjaehrige :
    ausuebungVerboten ⟨2026, 1, 1⟩ (.wohnung true false) = some false ∧
    ausuebungVerboten ⟨2026, 1, 1⟩ (.wohnung true true) = some true ∧
    ausuebungVerboten ⟨2026, 1, 1⟩ (.wohnung false false) = some true ∧
    ausuebungVerboten ⟨2026, 1, 1⟩ .sonst = some true ∧
    anbahnungVerboten ⟨2026, 1, 1⟩ (.wohnung true false) = some true ∧
    anbahnungVerboten ⟨2026, 1, 1⟩ .bewilligtesBordell = some false := by decide

example : ueberlassungVerboten ⟨2026, 1, 1⟩ false true false = some .ja ∧
    ueberlassungVerboten ⟨2026, 1, 1⟩ true true false = some .nein ∧
    ueberlassungVerboten ⟨2026, 1, 1⟩ false false false = some .nein ∧
    ueberlassungVerboten ⟨2026, 1, 1⟩ false true true = some .offen ∧
    ueberlassungVerboten ⟨2018, 1, 1⟩ false true false = none := by decide

/-! ## Persönliche Voraussetzungen (§ 5 Abs 1 und 3) -/

/-- § 5 Abs 1 Z 1 bis 3: eine natürliche Person. `verlaesslich` ist die Wertung nach Abs 2 (siehe `OoeProstG.Querschnitt`). -/
structure Natuerlich where
  eigenberechtigt : Bool
  /-- Z 2: Staatsangehörigkeit oder Aufenthaltstitel im Sinn der Z 2. -/
  staatsangehoerigkeit : Bool
  verlaesslich : Wertung

/-- § 5 Abs 1: Ein fehlendes Merkmal ergibt `nein`, auch wenn die Verlässlichkeit offen ist. -/
def natuerlichGeeignet (p : Natuerlich) : Wertung :=
  Wertung.und (Wertung.ofBool (p.eigenberechtigt && p.staatsangehoerigkeit)) p.verlaesslich

/-- § 5 Abs 3: Eine juristische Person braucht den Sitz im Sinn der Z 1 und vertretungsbefugte Organe und maßgeblich beteiligte
Gesellschafter, die die Voraussetzungen des Abs 1 erfüllen (`organe`, je Person eine Wertung). Ist keine Person angegeben, ist
das Ergebnis `offen` (eine juristische Person hat Organe; die leere Liste ist eine fehlende Angabe). -/
def juristischGeeignet (sitz : Bool) (organe : List Natuerlich) : Wertung :=
  Wertung.und (Wertung.ofBool sitz)
    (match organe with
      | [] => .offen
      | _ => organe.foldl (fun w p => Wertung.und w (natuerlichGeeignet p)) .ja)

/-- Ein Organ, das nicht eigenberechtigt ist, schließt die juristische Person aus. -/
theorem organ_schadet :
    juristischGeeignet true [⟨true, true, .ja⟩, ⟨false, true, .ja⟩] = .nein ∧
    juristischGeeignet true [⟨true, true, .ja⟩] = .ja ∧ juristischGeeignet false [⟨true, true, .ja⟩] = .nein ∧
    juristischGeeignet true [⟨true, true, .offen⟩] = .offen ∧ juristischGeeignet true [] = .offen := by decide

/-! ## Antrag und Verfahren (§ 4 Abs 3, § 7 Abs 2 Z 2 und Abs 3) -/

/-- § 7 Abs 2 Z 2: Ist eine Strafregisterbescheinigung höchstens einen Monat alt? `ausgestellt` höchstens ein Monat vor `antrag`; die
Grenze wird als `Datum.plusMonate ausgestellt 1` gerechnet (Lesart: am Tag, der einen Monat später liegt, ist sie noch nicht
älter als einen Monat). -/
def strafregisterAktuell (ausgestellt antrag : Datum) : Option Bool :=
  if fassung2018Gilt antrag && zeitfolge ausgestellt antrag then some (Datum.le antrag (Datum.plusMonate ausgestellt 1)) else none

/-- Ausgestellt am 2. März 2026: Antrag am 2. April 2026 noch aktuell, am 3. April nicht. -/
theorem strafregister_ein_monat :
    strafregisterAktuell ⟨2026, 3, 2⟩ ⟨2026, 4, 2⟩ = some true ∧
    strafregisterAktuell ⟨2026, 3, 2⟩ ⟨2026, 4, 3⟩ = some false := by decide +kernel

/-- § 7 Abs 2 Z 2 zweiter Halbsatz: Von Personen, die nicht oder noch nicht fünf Jahre in Österreich wohnhaft sind, ist auch eine
Strafregisterbescheinigung ihres Herkunftsstaats beizubringen. `wohnhaftSeit` ist `none` für nicht in Österreich wohnhafte
Personen. Fünf Jahre sind sechzig Monate ab dem Beginn des Wohnsitzes (Lesart). -/
def herkunftsBescheinigungNoetig (antrag : Datum) (wohnhaftSeit : Option Datum) : Option Bool :=
  if !fassung2018Gilt antrag then none
  else match wohnhaftSeit with
    | none => some true
    | some s => if zeitfolge s antrag then some (Datum.lt antrag (Datum.plusMonate s 60)) else none

/-- Seit 2. März 2021 wohnhaft: am 1. März 2026 noch nötig, am 2. März 2026 nicht mehr. -/
theorem herkunft_fuenf_jahre :
    herkunftsBescheinigungNoetig ⟨2026, 3, 1⟩ (some ⟨2021, 3, 2⟩) = some true ∧
    herkunftsBescheinigungNoetig ⟨2026, 3, 2⟩ (some ⟨2021, 3, 2⟩) = some false ∧
    herkunftsBescheinigungNoetig ⟨2026, 3, 2⟩ none = some true := by decide +kernel

/-- § 7 Abs 3 Satz 2: Die Eigentümer eines Grundstücks sind als Beteiligte zu hören, wenn dessen Grundstücksgrenze höchstens 50
Meter vom Bordell entfernt ist. -/
def zuHoeren (stichtag : Datum) (grenzabstandMeter : Nat) : Option Bool :=
  if fassung2018Gilt stichtag then some (decide (grenzabstandMeter ≤ 50)) else none

example : zuHoeren ⟨2026, 1, 1⟩ 50 = some true ∧ zuHoeren ⟨2026, 1, 1⟩ 51 = some false ∧ zuHoeren ⟨2018, 1, 1⟩ 5 = none := by
  decide

/-- § 4 Abs 3: Darf die Behörde nachträglich eine Auflage oder Bedingung vorschreiben? Sie muss zur Beseitigung der Auswirkungen
erforderlich sein. Vermeidet sie eine Gefahr für Leben, Gesundheit oder körperliche Sicherheit, genügt das; sonst darf sie nur
vorgeschrieben werden, wenn sie nicht unverhältnismäßig ist. -/
def auflageZulaessig (stichtag : Datum) (erforderlich gefahrFuerLebenOderGesundheit unverhaeltnismaessig : Wertung) :
    Option Wertung :=
  if fassung2018Gilt stichtag then
    some (Wertung.und erforderlich (Wertung.oder gefahrFuerLebenOderGesundheit (Wertung.nicht unverhaeltnismaessig)))
  else none

/-- Die Unverhältnismäßigkeit hindert eine Auflage zur Gefahrenabwehr nicht. -/
theorem gefahr_vor_verhaeltnismaessigkeit (u : Wertung) :
    auflageZulaessig ⟨2026, 1, 1⟩ .ja .ja u = some .ja := by
  cases u <;> decide

example : auflageZulaessig ⟨2026, 1, 1⟩ .ja .nein .ja = some .nein ∧ auflageZulaessig ⟨2026, 1, 1⟩ .ja .nein .nein = some .ja ∧
    auflageZulaessig ⟨2026, 1, 1⟩ .nein .ja .nein = some .nein ∧ auflageZulaessig ⟨2026, 1, 1⟩ .ja .nein .offen = some .offen := by
  decide

/-! ## Betrieb und verantwortliche Person (§ 8 Abs 2 Z 1 und 5, § 9) -/

/-- § 8 Abs 2 Z 1: Aufnahme, Unterbrechung und Wiederaufnahme sind „im Vorhinein“ anzuzeigen. Am selben Tag wie das Ereignis ist
die Reihenfolge nicht bekannt (`offen`). -/
def vorabAngezeigt (anzeige ereignis : Datum) : Option Wertung :=
  if fassung2018Gilt ereignis && anzeige.gueltig then
    some (if Datum.lt anzeige ereignis then .ja else if anzeige = ereignis then .offen else .nein)
  else none

example : vorabAngezeigt ⟨2026, 3, 1⟩ ⟨2026, 3, 2⟩ = some .ja ∧ vorabAngezeigt ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ = some .offen ∧
    vorabAngezeigt ⟨2026, 3, 3⟩ ⟨2026, 3, 2⟩ = some .nein := by decide

/-- § 9 Abs 1 Satz 2: Die Ziffern des § 8 Abs 2, auf die sich der Verantwortungsbereich nicht erstrecken darf. -/
def nichtUebertragbar : List Nat := [1, 6, 8, 9, 10]

/-- § 9 Abs 1 und 2: Darf eine Person so bestellt werden? Die persönlichen Voraussetzungen des § 5 Abs 1 (Wertung), die Zustimmung
und ein Verantwortungsbereich ohne die nicht übertragbaren Ziffern. -/
def bestellbar (stichtag : Datum) (voraussetzungen : Wertung) (zugestimmt : Bool) (bereichZiffern : List Nat) : Option Wertung :=
  if fassung2018Gilt stichtag then
    some (Wertung.und
      (Wertung.ofBool (zugestimmt && bereichZiffern.all (fun z => !nichtUebertragbar.contains z))) voraussetzungen)
  else none

/-- Die Hausordnung (Z 10) und die Kondome (Z 8) bleiben beim Bewilligungsinhaber. -/
theorem hausordnung_nicht_uebertragbar (w : Wertung) (rest : List Nat) :
    bestellbar ⟨2026, 1, 1⟩ w true (10 :: rest) = some .nein := by
  cases w <;> simp [bestellbar, nichtUebertragbar, fassung2018Gilt] <;> decide

example : bestellbar ⟨2026, 1, 1⟩ .ja true [2, 3, 7] = some .ja ∧ bestellbar ⟨2026, 1, 1⟩ .ja false [2] = some .nein ∧
    bestellbar ⟨2026, 1, 1⟩ .offen true [4] = some .offen ∧ bestellbar ⟨2026, 1, 1⟩ .ja true [8] = some .nein := by decide

/-! ## Peep-Shows (§ 12 Abs 1) -/

/-- Die Voraussetzungen einer Peep-Show-Bewilligung nach § 12 Abs 1. -/
structure PeepShow where
  /-- § 5: persönliche Voraussetzungen (Wertung). -/
  persoenlich : Wertung
  /-- § 6 Abs 1 Z 2: kein Verbot der Gemeinde für den Standort. -/
  keinGemeindeverbot : Bool
  /-- § 6 Abs 1 Z 4: Gebäude dient keinen anderen Zwecken oder eine der Ausnahmen lit a bis c. -/
  gebaeudenutzung : Bool
  /-- § 6 Abs 1 Z 5: Sicherheitsvorkehrungen (Wertung). -/
  sicherheit : Wertung
  /-- § 12 Abs 1 Z 2: Sexualdienstleistungen sind nicht zu erwarten (Wertung). -/
  keineDienstleistungZuErwarten : Wertung
  /-- § 12 Abs 1 Z 2 Ausnahme: am Standort eines bewilligten Bordells. -/
  amStandortEinesBordells : Bool

/-- § 12 Abs 1: Sind die Voraussetzungen erfüllt? Der Abstand des § 6 Abs 1 Z 1 gehört nicht dazu; § 6 Abs 1 Z 1, 3 und 6 sind
nicht genannt. -/
def peepShowZuErteilen (stichtag : Datum) (p : PeepShow) : Option Wertung :=
  if fassung2018Gilt stichtag then
    some (Wertung.und p.persoenlich
      (Wertung.und (Wertung.ofBool (p.keinGemeindeverbot && p.gebaeudenutzung))
        (Wertung.und p.sicherheit
          (Wertung.oder (Wertung.ofBool p.amStandortEinesBordells) p.keineDienstleistungZuErwarten))))
  else none

/-- Eine Peep-Show, die alle Voraussetzungen erfüllt. -/
def beispielPeepShow : PeepShow :=
  { persoenlich := .ja, keinGemeindeverbot := true, gebaeudenutzung := true, sicherheit := .ja,
    keineDienstleistungZuErwarten := .ja, amStandortEinesBordells := false }

/-- § 12 verlangt keinen Abstand: Die Funktion hat keine Abstandseingabe, und eine Peep-Show neben einer Schule (Abstand nach § 6
Abs 1 Z 1 wäre nicht erfüllt) kann bewilligt werden. -/
theorem peep_ohne_abstand :
    peepShowZuErteilen ⟨2026, 1, 1⟩ beispielPeepShow = some .ja ∧
    AustrianLawLean.OoeProstG.Querschnitt.abstandOoe .offen false (some 20) = .nein := by decide

/-- Am Standort eines bewilligten Bordells schadet es nicht, dass Sexualdienstleistungen zu erwarten sind. -/
theorem peep_im_bordell (p : PeepShow) (h : p.amStandortEinesBordells = true) (w : Wertung) :
    peepShowZuErteilen ⟨2026, 1, 1⟩ { p with keineDienstleistungZuErwarten := w } =
      peepShowZuErteilen ⟨2026, 1, 1⟩ p := by
  simp only [peepShowZuErteilen, h]
  cases w <;> cases p.keineDienstleistungZuErwarten <;> rfl

example : peepShowZuErteilen ⟨2026, 1, 1⟩ { beispielPeepShow with keineDienstleistungZuErwarten := .nein } = some .nein ∧
    peepShowZuErteilen ⟨2026, 1, 1⟩
      { beispielPeepShow with keineDienstleistungZuErwarten := .nein, amStandortEinesBordells := true } = some .ja ∧
    peepShowZuErteilen ⟨2026, 1, 1⟩ { beispielPeepShow with keinGemeindeverbot := false, persoenlich := .offen } = some .nein ∧
    peepShowZuErteilen ⟨2018, 1, 1⟩ beispielPeepShow = none := by decide

/-! ## Adressaten und Versuch der Strafen (§ 17) -/

/-- Die Tatbestände des § 17 Abs 1. -/
inductive Tatbestand where
  | z1BordellOhneBewilligung | z2PeepShowOhneBewilligung | z3Verbote | z4Bordellbewilligung | z5PeepShowBewilligung
  | z6Paragraph8 | z7KeineVerantwortliche | z8Zutritt | z9Kunde
  deriving DecidableEq, Repr

/-- Wer handelt. -/
inductive Rolle where
  | inhaberOderGeschaeftsfuehrer | verantwortlichePerson | kunde | jedeAndere
  deriving DecidableEq, Repr

/-- § 17 Abs 1: Kann eine Person in dieser Rolle den Tatbestand begehen? Z 1 bis 3 und 8 nennen „wer“, Z 4 und 6 Inhaber,
Geschäftsführer und verantwortliche Person, Z 5 und 7 nur Inhaber und Geschäftsführer, Z 9 nur den Kunden. -/
def adressat : Tatbestand → Rolle → Bool
  | .z1BordellOhneBewilligung, _ | .z2PeepShowOhneBewilligung, _ | .z3Verbote, _ | .z8Zutritt, _ => true
  | .z4Bordellbewilligung, r | .z6Paragraph8, r => r == .inhaberOderGeschaeftsfuehrer || r == .verantwortlichePerson
  | .z5PeepShowBewilligung, r | .z7KeineVerantwortliche, r => r == .inhaberOderGeschaeftsfuehrer
  | .z9Kunde, r => r == .kunde

/-- § 17 Abs 2: Der Versuch ist strafbar, für jeden Tatbestand des Abs 1, für Personen, die ihn begehen können. -/
def versuchStrafbar (tat : Datum) (t : Tatbestand) (r : Rolle) : Option Bool :=
  if fassung2018Gilt tat then some (adressat t r) else none

/-- Die verantwortliche Person haftet für § 8, aber nicht dafür, dass keine verantwortliche Person bestellt ist. -/
theorem adressaten_unterschiede :
    adressat .z6Paragraph8 .verantwortlichePerson = true ∧ adressat .z7KeineVerantwortliche .verantwortlichePerson = false ∧
    adressat .z5PeepShowBewilligung .verantwortlichePerson = false ∧ adressat .z9Kunde .inhaberOderGeschaeftsfuehrer = false ∧
    adressat .z1BordellOhneBewilligung .jedeAndere = true ∧ adressat .z9Kunde .kunde = true := by decide

example : versuchStrafbar ⟨2026, 1, 1⟩ .z9Kunde .kunde = some true ∧ versuchStrafbar ⟨2018, 1, 1⟩ .z9Kunde .kunde = none := by
  decide

end AustrianLawLean.OoeProstG.Betrieb
