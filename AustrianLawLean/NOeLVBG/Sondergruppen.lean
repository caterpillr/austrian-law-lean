import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# NÖ LVBG: Einreihung mit Dienstprüfung und Sonderbestimmungen für Vertragslehrer (§§ 5, 69)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Niederösterreich, Landes-Vertragsbedienstetengesetz, Gesetzesnummer 20000667, abgerufen am 31. Dezember 2026. Quelle aller Zitate:
Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. § 5 (`LNO40029032`, seit 30. Jänner 2018), § 69 (`LNO40006173`, seit 1. Jänner 2015), § 71 Abs 10
(`LNO40085439`).

Zitate:
* **§ 5 Abs 2**: „Für die Erfüllung dieser Verpflichtung ist ihm eine Frist von mindestens 18 Monaten ab Dienstantritt einzuräumen.“
* **§ 5 Abs 3**: „Der Vertragsbedienstete ist bis zu dem der Erfüllung der vorgeschriebenen Aufnahmebedingungen folgenden Monatsersten in die Entlohnungsgruppe e
  einzureihen.“
* **§ 5 Abs 4**: „Für die Erfüllung dieser Verpflichtung ist ihm eine Frist von mindestens zwei Jahren einzuräumen.“
* **§ 5 Abs 6**: „Das Monatsentgelt wird bis zu dem der Erfüllung der vollen Anstellungserfordernisse folgenden Monatsersten um einen Vorrückungsbetrag gekürzt.“
* **§ 69 Abs 2**: „Für Vertragslehrer gelten die Bestimmungen des Hauptstückes I, ausgenommen“ § 1 Abs 2 lit b, §§ 14, 14a bis 14g, 27, 28, 29, 31, 36 Abs 1
  (Mehrdienstleistungsentschädigung), 43 bis 47.
* **§ 69 Abs 4**: „Vertragslehrer sind in das Entlohnungsschema II L einzureihen, wenn sie zur Vertretung oder sonst für eine vorübergehende Verwendung oder auf
  unbestimmte Zeit, jedoch mit nicht mehr als zehn Wochenstunden, aufgenommen werden; sonst sind sie in das Entlohnungsschema I L einzureihen.“
* **§ 69 Abs 5**: „Auf Vertragslehrer des Entlohnungsschemas II L finden unbeschadet des Absatzes 2 keine Anwendung:“ §§ 7, 40, 57, 59, 61 Abs 2 lit f, 62.
* **§ 71 Abs 10**: „Auf Vertragsbedienstete und Vertragslehrer, deren Dienstverhältnis vor dem 1. Jänner 2003 begonnen hat, sind die §§ 64 (Abfertigung) mit Ausnahme
  von Abs. 3 lit.a, 65 (Sterbekostenbeitrag), 68 (Wiederaufnahme eines ehemaligen Vertragsbediensteten) und 69 (Sonderbestimmungen für Vertragslehrer) in der
  Fassung LGBl. 2300–29 weiterhin anzuwenden.“

## Für wen

Das NÖ LVBG betrifft ältere Dienstverhältnisse. Am 1. Juli 2006 trat das NÖ Landes-Bedienstetengesetz in Kraft (§ 218 Abs 1
NÖ LBG, `LNO40084496`), das nach seinem § 1 (`LNO40057911`) auch für privatrechtliche Dienstverhältnisse zum Land gilt; wer am 1. Juli
2006 nach dem NÖ LVBG beschäftigt war, kann in das NÖ LBG wechseln (§ 70a Abs 1 LVBG, `LNO40006175`). Ab welchem Eintrittstag von
vornherein das NÖ LBG gilt, sagt keine der gelesenen Bestimmungen; welches Gesetz für ein Dienstverhältnis gilt, ist im Dienstvertrag nachzusehen. Wer mit einer
übernommenen Krankenanstalt zum Land kommt, wird nach § 219 Abs 1 NÖ LBG (`LNO40008139`) Vertragsbediensteter nach dem NÖ LVBG.
Sonderverträge (§ 3) können abweichen. Das Modell prüft nicht, ob das Gesetz auf eine Person anwendbar ist.

## Geltungsbeginn

Die Funktionen zu § 69 geben für ein Dienstverhältnis, das vor dem 1. Jänner 2003 begonnen hat, `none` (§ 71 Abs 10: Für es gilt die Fassung LGBl. 2300–29,
die das RIS nicht führt) und für einen Stichtag vor dem 1. Jänner 2015. Die Funktionen zu § 5 rechnen mit Daten ab dem 1. Jänner 2015: Die frühere Fassung
(`LNO40006096`, bis 29. Jänner 2018) weicht nur in Abs 1 ab, den das Modell nicht führt. Die Fristen des § 5 sind vertraglich einzuräumende Zeiträume, keine Fristen eines Verfahrens: Die Hemmung im Frühjahr 2020
(COVID-19-Gesetze) ist deshalb nicht gerechnet.

## Rechtsprechung

Abgefragt am 31. Dezember 2026 mit ‚NÖ LVBG §5‘ und ‚NÖ LVBG §69‘ (Justiz und Vwgh): keine Rechtssätze.

## Lesarten

* § 5 Abs 6: ‚bis zu‘ dem Monatsersten wird ausschließend verstanden: An diesem Tag gilt die Einschränkung nicht mehr.
* § 69 Abs 4: Die Grenze von zehn Wochenstunden gilt nur für die Aufnahme auf unbestimmte Zeit; bei Vertretung oder vorübergehender Verwendung ist es II L,
  wie viele Stunden auch immer.
* § 5 Abs 3 und 6: ‚der Erfüllung folgende Monatserste‘: Wird die Bedingung an einem Monatsersten erfüllt, ist offen, ob dieser schon zählt.

## Nicht modelliert

* § 5 betrifft nur das Entlohnungsschema I; ein Sondervertrag (§ 3) kann abweichen.

* § 5 Abs 1 (Dienstzweigeordnung der DPL 1972, Zuordnung der Entlohnungsgruppen zu den Verwendungsgruppen), Abs 5 und 7.
* § 69 Abs 1, 3 (sinngemäß geltende Bestimmungen des VBG 1948), Abs 6 (Lehrverpflichtung), Abs 2 Schlussteil (§ 49 Abs 2 mit der Lehrverpflichtung; § 7
  Abs 3 mit den Ergänzungen des § 38 VBG 1948).
-/

-- Modultabelle: §§ 5, 69 NÖ LVBG (Frist für die Dienstprüfung, Kürzung, Sonderbestimmungen für Vertragslehrer) | `lehrer_ohne_paragraph44`, `schema_zwei_ohne_hoeherversicherung`

namespace AustrianLawLean.NOeLVBG.Sondergruppen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Erster Tag, für den das RIS § 5 führt. -/
def beginn5 : Datum := ⟨2015, 1, 1⟩

/-! ## § 5: Frist für die Dienstprüfung und Kürzung -/

/-- § 5 Abs 2 und 4: Ist die im Vertrag eingeräumte Frist zur Ablegung der Prüfung (bis `fristende`) lang genug? `abs4` heißt: Dienstzweig 18, 19, 29 oder 54
ohne die vorgeschriebene Staatsprüfung oder Ausbildung (mindestens zwei Jahre), sonst gilt Abs 2 (mindestens 18 Monate). `fristbeginn`: Abs 2 zählt ab Dienstantritt; Abs 4 nennt keinen Beginn, ihn gibt der Aufrufer an. -/
def pruefungsfristReicht (abs4 : Bool) (fristbeginn fristende : Datum) : Option Bool :=
  if Datum.lt fristbeginn beginn5 = true then none
  else some (Datum.le (Datum.plusMonate fristbeginn (if abs4 then 24 else 18)) fristende)

/-- Dienstantritt 1. März 2027: Die 18 Monate reichen bis 1. September 2028, ein Tag weniger genügt nicht; nach Abs 4 mit Fristbeginn an diesem Tag erst bis 1. März 2029. -/
theorem pruefungsfrist_grenzen :
    pruefungsfristReicht false ⟨2027, 3, 1⟩ ⟨2028, 9, 1⟩ = some true ∧ pruefungsfristReicht false ⟨2027, 3, 1⟩ ⟨2028, 8, 31⟩ = some false ∧
    pruefungsfristReicht true ⟨2027, 3, 1⟩ ⟨2029, 2, 28⟩ = some false ∧ pruefungsfristReicht true ⟨2027, 3, 1⟩ ⟨2029, 3, 1⟩ = some true ∧
    pruefungsfristReicht false ⟨2014, 12, 31⟩ ⟨2030, 1, 1⟩ = none := by decide

/-- § 5 Abs 3 und 6: Gilt die Einschränkung (Entlohnungsgruppe e bzw. Kürzung um einen Vorrückungsbetrag) am `stichtag` noch? `erfuellt` ist der Tag, an dem die
Bedingungen erfüllt wurden, `none`: noch nicht. Ergebnis `none`: der Tag ist gerade der Monatserste, an dem sie erfüllt wurden, oder der Stichtag liegt vor der gelesenen Fassung. -/
def einschraenkungGilt (erfuellt : Option Datum) (stichtag : Datum) : Option Bool :=
  if Datum.lt stichtag beginn5 = true then none
  else match erfuellt with
  | none => some true
  | some e =>
    if Datum.lt stichtag e = true then some true
    else if e.tag = 1 ∧ Datum.lt stichtag ⟨if e.monat = 12 then e.jahr + 1 else e.jahr, if e.monat = 12 then 1 else e.monat + 1, 1⟩ = true then none
    else some (Datum.lt stichtag ⟨if e.monat = 12 then e.jahr + 1 else e.jahr, if e.monat = 12 then 1 else e.monat + 1, 1⟩)

/-- Erfüllt am 17. März: bis 31. März gilt die Einschränkung, ab 1. April nicht mehr; erfüllt am 1. März bleibt offen, ob der März schon zählt. -/
theorem einschraenkung_grenzen :
    einschraenkungGilt (some ⟨2027, 3, 17⟩) ⟨2027, 3, 31⟩ = some true ∧ einschraenkungGilt (some ⟨2027, 3, 17⟩) ⟨2027, 4, 1⟩ = some false ∧
    einschraenkungGilt (some ⟨2027, 3, 1⟩) ⟨2027, 3, 15⟩ = none ∧ einschraenkungGilt (some ⟨2027, 12, 2⟩) ⟨2028, 1, 1⟩ = some false ∧
    einschraenkungGilt none ⟨2027, 4, 1⟩ = some true ∧ einschraenkungGilt none ⟨2014, 12, 31⟩ = none ∧ einschraenkungGilt (some ⟨2027, 3, 1⟩) ⟨2027, 4, 1⟩ = some false := by decide

/-- Die Dienstzweige, für die Abs 3 die Aufnahme ohne die vorgeschriebenen Bedingungen erlaubt. -/
def zweigeAbs3 : List Nat := [4, 10, 12, 17, 25, 43, 60]

/-- § 5 Abs 3: Ist die Person des Dienstzweigs `dienstzweig` noch in Entlohnungsgruppe e einzureihen? `none` für andere Dienstzweige (Abs 3 sagt zu ihnen
nichts). -/
def gruppeE (dienstzweig : Nat) (erfuellt : Option Datum) (stichtag : Datum) : Option Bool :=
  if dienstzweig ∈ zweigeAbs3 then einschraenkungGilt erfuellt stichtag else none

theorem gruppeE_beispiele :
    gruppeE 4 none ⟨2027, 4, 1⟩ = some true ∧ gruppeE 5 none ⟨2027, 4, 1⟩ = none ∧
    gruppeE 60 (some ⟨2027, 3, 17⟩) ⟨2027, 4, 1⟩ = some false := by decide

/-- § 5 Abs 6 (Dienstzweig 46): Monatsentgelt (in Cent) des Erziehers, der nur die Reifeprüfung nachweist: um `vorrueckung` gekürzt, solange die Einschränkung gilt. -/
def entgeltDz46 (entgelt vorrueckung : Nat) (erfuellt : Option Datum) (stichtag : Datum) : Option Nat :=
  (einschraenkungGilt erfuellt stichtag).map (fun g => if g then entgelt - vorrueckung else entgelt)

theorem entgelt_dz46_beispiel :
    entgeltDz46 250000 4000 none ⟨2027, 4, 1⟩ = some 246000 ∧ entgeltDz46 250000 4000 (some ⟨2027, 3, 17⟩) ⟨2027, 4, 1⟩ = some 250000 := by decide

/-! ## § 69: Vertragslehrer -/

/-- Schemata der Vertragslehrer (§ 69 Abs 4). -/
inductive Schema where
  | einsL
  | zweiL
  deriving DecidableEq, Repr

/-- § 69 Abs 4: `vertretungOderVoruebergehend` und `wochenstunden` bei Aufnahme auf unbestimmte Zeit. -/
def schema (vertretungOderVoruebergehend : Bool) (wochenstunden : Nat) : Schema :=
  if vertretungOderVoruebergehend || decide (wochenstunden ≤ 10) then .zweiL else .einsL

/-- Zehn Stunden auf unbestimmte Zeit: II L; elf: I L; Vertretung mit 20 Stunden: II L. -/
theorem schema_grenzen : schema false 10 = .zweiL ∧ schema false 11 = .einsL ∧ schema true 20 = .zweiL := by decide

/-- Die in § 69 Abs 2 und 5 genannten Bestimmungen. -/
inductive Bestimmung where
  | p1Abs2b | p7 | p14 | p27 | p28 | p29 | p31 | p36Abs1Mehrdienst | p40 | p43 | p44 | p45 | p46 | p47 | p57 | p59 | p61Abs2f | p62
  /-- Alles andere im Hauptstück I. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 69 Abs 2: von der Geltung für alle Vertragslehrer ausgenommen. `p14` steht für die §§ 14 bis 14g. -/
def ausgenommenAbs2 : Bestimmung → Bool
  | .p1Abs2b | .p14 | .p27 | .p28 | .p29 | .p31 | .p36Abs1Mehrdienst | .p43 | .p44 | .p45 | .p46 | .p47 => true
  | _ => false

/-- § 69 Abs 5: zusätzlich ausgenommen für das Schema II L. -/
def ausgenommenAbs5 : Bestimmung → Bool
  | .p7 | .p40 | .p57 | .p59 | .p61Abs2f | .p62 => true
  | _ => false

/-- § 69 Abs 2 und 5: Gilt die Bestimmung am `stichtag` für einen Vertragslehrer? `dienstbeginn` ist der Beginn des Dienstverhältnisses; vor dem 1. Jänner 2003
gilt § 69 in alter Fassung (§ 71 Abs 10): `none`. -/
def giltFuerVertragslehrer (b : Bestimmung) (s : Schema) (dienstbeginn stichtag : Datum) : Option Bool :=
  if Datum.lt dienstbeginn ⟨2003, 1, 1⟩ = true ∨ Datum.lt stichtag ⟨2015, 1, 1⟩ = true then none
  else some (!ausgenommenAbs2 b && !(decide (s = .zweiL) && ausgenommenAbs5 b))

/-- Nur die erste Hälfte ist gerechnet (§ 44 gilt nicht); die sinngemäße Geltung des § 47 VBG nach Abs 3 ist nicht modelliert.
§ 44 (Ausmaß des Erholungsurlaubes) gilt für Vertragslehrer keines Schemas (Dienstverhältnisse ab 2003); für sie gilt nach § 69 Abs 3 sinngemäß § 47 VBG
1948. -/
theorem lehrer_ohne_paragraph44 (s : Schema) (d t : Datum) (h : Datum.lt d ⟨2003, 1, 1⟩ = false) (ht : Datum.lt t ⟨2015, 1, 1⟩ = false) :
    giltFuerVertragslehrer .p44 s d t = some false := by
  simp [giltFuerVertragslehrer, h, ht, ausgenommenAbs2]

example : giltFuerVertragslehrer .p44 .einsL ⟨2027, 1, 1⟩ ⟨2027, 2, 1⟩ = some false := lehrer_ohne_paragraph44 _ _ _ (by decide) (by decide)

/-- Die Höherversicherung und die Kündigungsfristen des § 62 fehlen nur im Schema II L. -/
theorem schema_zwei_ohne_hoeherversicherung :
    giltFuerVertragslehrer .p59 .zweiL ⟨2010, 9, 1⟩ ⟨2027, 1, 1⟩ = some false ∧ giltFuerVertragslehrer .p59 .einsL ⟨2010, 9, 1⟩ ⟨2027, 1, 1⟩ = some true ∧
    giltFuerVertragslehrer .p62 .zweiL ⟨2010, 9, 1⟩ ⟨2027, 1, 1⟩ = some false ∧ giltFuerVertragslehrer .p62 .einsL ⟨2010, 9, 1⟩ ⟨2027, 1, 1⟩ = some true ∧
    giltFuerVertragslehrer .p59 .zweiL ⟨2002, 12, 31⟩ ⟨2027, 1, 1⟩ = none ∧ giltFuerVertragslehrer .sonstige .zweiL ⟨2003, 1, 1⟩ ⟨2027, 1, 1⟩ = some true ∧
    giltFuerVertragslehrer .p59 .einsL ⟨2010, 9, 1⟩ ⟨2014, 12, 31⟩ = none := by decide

end AustrianLawLean.NOeLVBG.Sondergruppen
