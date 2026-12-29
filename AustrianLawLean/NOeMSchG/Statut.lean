import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# NÖ Musikschulgesetz 2000: Aufnahme und Abmeldung, Musikschulstatut mit Genehmigungsfiktion, Musikschulplan (§§ 5, 8, 10 NÖ MSchG 2000)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht konsolidiert Niederösterreich (Gesetzesnummer `20000771`), Stand 26. Dezember 2026: § 5 (`LNO40070535`, seit
1. September 2026; bis 31. August 2026 `LNO40007244`), § 8 (`LNO40070538`, seit 1. September 2026; bis dahin `LNO40007247`; Abs 2 gleich),
§ 10 (`LNO40070540`). Quelle: Rechtsinformationssystem des Bundes (RIS), abgerufen am 26. Dezember 2026, CC BY 4.0.

Zitate:
* **§ 5 Abs 2 NÖ MSchG 2000:** „Die Aufnahme einer Schülerin bzw. eines Schülers erfolgt nach Maßgabe der vorhandenen freien Unterrichtsplätze und der Eignung für das betreffende Fach sowie entsprechender Anmeldung.“ Der Satz danach: „Eine Abmeldung während des Schuljahres ist nur bei schwerer Krankheit, Wohnsitzwechsel oder ähnlich schwerwiegenden Gründen zulässig.“
* **§ 5 Abs 2 NÖ MSchG 2000, Fassung bis 31. August 2026:** „Die Anmeldung zur Musikschule erfolgt schriftlich.“
* **§ 8 Abs 2 Satz 1 und 2 NÖ MSchG 2000:** „Das Musikschulstatut ist der Landesregierung zur Genehmigung vorzulegen. Es gilt als genehmigt, wenn von der Landesregierung innerhalb von acht Wochen keine Untersagung erfolgt.“
* **§ 8 Abs 2 Satz 3 NÖ MSchG 2000:** „Musikschulen, welchen das Öffentlichkeitsrecht gemäß §§ 13 ff des Privatschulgesetzes, BGBl.Nr. 244/1962, in der Fassung BGBl. I Nr. 75/2001, verliehen wurde, haben ihr Organisationsstatut der Landesregierung zur Kenntnis zu bringen.“
* **§ 10 Abs 1 NÖ MSchG 2000:** „Der NÖ Musikschulplan ist Grundlage für die Fördermittelvergabe und ist längstens alle fünf Jahre nach seinem jeweiligen Inkrafttreten einer neuerlichen Beratung und Beschlussfassung zu unterziehen.“

Lesarten (der Wortlaut entscheidet sie nicht):
* **Ende der acht Wochen:** 56 Tage nach der Vorlage. Fällt dieser Tag auf ein Wochenende oder einen Feiertag, ist offen, ob sich die
  Frist der Behörde verschiebt (§ 33 Abs 2 AVG) oder nicht: Zwischen dem rechnerischen und dem verschobenen Tag gibt das Modell `offen`.
* **Abmeldegründe:** ‚schwere Krankheit, Wohnsitzwechsel oder ähnlich schwerwiegende Gründe‘; ob ein anderer Grund ähnlich schwer
  wiegt, ist eine Wertung.

Nicht modelliert: Der Inhalt des Statuts und die Pflicht, eines zu erlassen, wenn eine Förderung angesprochen wird (§ 8 Abs 1;
die Pflicht knüpft nur an das Ansprechen an); die Aufnahme nach dem Statut (§ 5 Abs 3); §§ 9, 11.

## Geltungsbeginn

§ 5 in der geltenden Fassung seit 1. September 2026 (§ 16 Abs 3 Satz 1), davor die Fassung mit schriftlicher Anmeldung, im RIS mit
Erfassungsstichtag 1. Jänner 2015; davor `none`. § 8 Abs 2 ist seit 2015 gleich (frühere Fassungen nicht geprüft), § 10 Abs 1 auch;
`genehmigung` gibt für eine Vorlage davor `none`. Gelesen: §§ 15 und 16.

**Frühjahr 2020** (COVID-19-VwBG, BGBl. I Nr. 16/2020, `NOR40222502`, `NOR40222503`): Ob die acht Wochen der Behörde eine
Entscheidungsfrist sind (§ 2 Abs 1 Z 2: 22. März bis 30. April nicht eingerechnet, dazu sechs Wochen) oder eine Frist in einem anhängigen Verfahren (§ 1 Abs 1: am
1. Mai 2020 neu), ist offen: Berührt die Frist den 22. März bis 30. April 2020, gibt das Modell nach dem rechnerischen Ende bis zum
spätesten so verlängerten Ende `offen`.

## Rechtsprechung

Abfrage im RIS am 23. Dezember 2026 (Justiz, Vwgh, Vfgh, Lvwg; Norm ‚NÖ Musikschulgesetz 2000‘): keine Treffer.

## Befunde

* **Seit 1. September 2026 schreibt das Gesetz keine Schriftform mehr vor; das Statut kann sie verlangen (`seit_september_2026_ohne_statutform`).**
* **Ohne Untersagung gilt das Statut nach dem verschobenen Ende der acht Wochen als genehmigt (`ohne_untersagung_genehmigt`); im
  Frühjahr 2020 später (`genehmigung_2020`).**
-/

-- Modultabelle: §§ 5, 8 und 10 NÖ MSchG 2000 (Aufnahme, Abmeldung, Statut mit Genehmigungsfiktion, Musikschulplan) | `seit_september_2026_ohne_statutform`, `ohne_untersagung_genehmigt`, `genehmigung_2020`

namespace AustrianLawLean.NOeMSchG.Statut

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Datum
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.Grundlagen.GrundverkehrFrist (leistungsfristAnhaengig covidNeubeginn)

/-- Die neue Fassung des § 5 seit 1. September 2026. -/
def neueFassungAm (tag : Datum) : Bool := Datum.le ⟨2026, 9, 1⟩ tag

/-- Was § 5 Abs 2 über eine Aufnahme ergibt. Die Bestimmung nennt Voraussetzungen („nach Maßgabe“) und gibt keinen Anspruch;
    Näheres regelt das Statut (§ 5 Abs 3). Daher gibt es nur ‚ausgeschlossen‘, ‚nicht ausgeschlossen‘ und ‚offen‘. -/
inductive Aufnahme where
  | ausgeschlossen
  | nichtAusgeschlossen
  | offen
  deriving DecidableEq, Repr

/-- § 5 Abs 2 und 3: Aufnahme nach freien Plätzen, Eignung (Wertung) und entsprechender Anmeldung. Bis 31. August 2026 war die Anmeldung
    schriftlich nötig; seither bestimmt das Statut die Form (`statutVerlangtSchriftform`). Vor dem 1. Jänner 2015 `none` (nicht geprüft). -/
def aufnahme (tag : Datum) (statutVerlangtSchriftform freierPlatz : Bool) (eignung : Wertung) (angemeldet schriftlich : Bool) :
    Option Aufnahme :=
  if Datum.le ⟨2015, 1, 1⟩ tag then
    some (if freierPlatz && angemeldet && (schriftlich || (neueFassungAm tag && !statutVerlangtSchriftform)) then
        (match eignung with
          | .ja => .nichtAusgeschlossen
          | .nein => .ausgeschlossen
          | .offen => .offen)
      else .ausgeschlossen)
  else none

/-- Seit dem 1. September 2026 kommt es auf die Schriftform nicht an, wenn das Statut sie nicht verlangt. -/
theorem seit_september_2026_ohne_statutform (tag : Datum) (h : neueFassungAm tag = true) (p : Bool) (e : Wertung) (a s : Bool) :
    aufnahme tag false p e a s = aufnahme tag false p e a true := by
  unfold aufnahme
  simp [h]

/-- Ohne freien Platz ist die Aufnahme ausgeschlossen (ab 2015). -/
theorem ohne_platz_nein (tag : Datum) (h : Datum.le ⟨2015, 1, 1⟩ tag = true) (s : Bool) (e : Wertung) (a w : Bool) :
    aufnahme tag s false e a w = some .ausgeschlossen := by
  simp [aufnahme, h]

example : aufnahme ⟨2026, 8, 31⟩ false true .ja true false = some .ausgeschlossen
    ∧ aufnahme ⟨2026, 9, 1⟩ false true .ja true false = some .nichtAusgeschlossen
    ∧ aufnahme ⟨2026, 9, 1⟩ true true .ja true false = some .ausgeschlossen ∧ aufnahme ⟨2014, 12, 31⟩ false true .ja true true = none
    ∧ aufnahme ⟨2015, 1, 1⟩ false true .ja true true = some .nichtAusgeschlossen
    ∧ aufnahme ⟨2027, 1, 1⟩ false true .offen true false = some .offen
    ∧ aufnahme ⟨2027, 1, 1⟩ false true .nein true false = some .ausgeschlossen
    ∧ aufnahme ⟨2027, 1, 1⟩ false true .ja false true = some .ausgeschlossen := by decide +kernel

/-- § 5 Abs 2: Abmeldung während des Schuljahres. Schwere Krankheit und Wohnsitzwechsel genügen; sonst zählt die Wertung, ob der Grund ähnlich
    schwer wiegt. Außerhalb des Schuljahres regelt der Satz nichts (`nichtGeregelt`). -/
inductive Abmeldung where
  | zulaessig
  | unzulaessig
  | offen
  | nichtGeregelt
  deriving DecidableEq, Repr

def abmeldungImSchuljahr (waehrendSchuljahr schwereKrankheit wohnsitzwechsel : Bool) (aehnlichSchwer : Wertung) : Abmeldung :=
  if waehrendSchuljahr = false then .nichtGeregelt
  else if schwereKrankheit || wohnsitzwechsel then .zulaessig
  else match aehnlichSchwer with
    | .ja => .zulaessig
    | .nein => .unzulaessig
    | .offen => .offen

/-- Krankheit oder Wohnsitzwechsel genügen ohne weitere Wertung. -/
theorem krankheit_genuegt (w : Bool) (g : Wertung) : abmeldungImSchuljahr true true w g = .zulaessig := by
  simp [abmeldungImSchuljahr]

/-- Feststehend schlägt offen: ohne die beiden Gründe und ohne ähnlich schweren Grund ist die Abmeldung unzulässig. -/
theorem noe_abmeldung_ohne_grund : abmeldungImSchuljahr true false false .nein = .unzulaessig := rfl

example : abmeldungImSchuljahr true false true .nein = .zulaessig ∧ abmeldungImSchuljahr true false false .offen = .offen
    ∧ abmeldungImSchuljahr true false false .ja = .zulaessig ∧ abmeldungImSchuljahr false false false .nein = .nichtGeregelt := by decide

/-! ## Musikschulstatut (§ 8) -/

/-- § 8 Abs 2: Der rechnerische letzte Tag der acht Wochen. -/
def achtWochen (vorlage : Datum) : Datum := vorlage.plusTage 56

/-- Ausgang des Genehmigungsverfahrens nach § 8 Abs 2. -/
inductive Genehmigung where
  /-- Das Organisationsstatut einer Schule mit Öffentlichkeitsrecht ist nur zur Kenntnis zu bringen. -/
  | nurKenntnis
  | genehmigt
  | untersagt
  | schwebend
  | offen
  deriving DecidableEq, Repr

/-- § 8 Abs 2: Läuft die Untersagungsfrist der Landesregierung am `tag` noch (`ja`), ist sie abgelaufen (`nein`) oder offen? Die
    Verschiebung eines Endes am freien Tag ist offen; im Frühjahr 2020 kommt die Verlängerung oder Unterbrechung nach dem
    COVID-19-VwBG dazu (siehe Modulkopf). -/
def fristLaeuft (vorlage tag : Datum) : Wertung :=
  leistungsfristAnhaengig vorlage (achtWochen vorlage) (covidNeubeginn.plusTage 56) tag

/-- § 8 Abs 2: Stand am Tag `tag`. `untersagtAm`: der Tag, an dem die Untersagung zugestellt bzw. erlassen wurde (nicht bloß das
    Datum des Bescheids), `none` ohne Untersagung. `none` für eine Vorlage vor 2015, für einen Tag vor der Vorlage und für eine
    Untersagung vor der Vorlage. -/
def genehmigung (oeffentlichkeitsrecht : Bool) (vorlage : Datum) (untersagtAm : Option Datum) (tag : Datum) :
    Option Genehmigung :=
  if Datum.lt vorlage ⟨2015, 1, 1⟩ || Datum.lt tag vorlage || untersagtAm.any (fun u => Datum.lt u vorlage) then none
  else if oeffentlichkeitsrecht then some .nurKenntnis
  else
    -- Eine Untersagung, die erst nach dem Betrachtungstag ergeht, ist an diesem Tag noch nicht geschehen.
    let ohne : Genehmigung := match fristLaeuft vorlage tag with
      | .ja => .schwebend
      | .offen => .offen
      | .nein => .genehmigt
    some (match untersagtAm.filter (fun u => Datum.le u tag) with
      | none => ohne
      | some u => match fristLaeuft vorlage u with
        | .ja => .untersagt
        | .offen => .offen
        | .nein => ohne)

/-- Ohne Untersagung ist das Statut nach dem abgelaufenen Zeitraum genehmigt. -/
theorem ohne_untersagung_genehmigt (v t : Datum) (hv : Datum.lt v ⟨2015, 1, 1⟩ = false) (ht : Datum.lt t v = false)
    (h : fristLaeuft v t = .nein) : genehmigung false v none t = some .genehmigt := by
  simp [genehmigung, hv, ht, h]

/-- Mit Öffentlichkeitsrecht gibt es keine Genehmigung, nur die Kenntnisnahme (ausgewiesen: Auswertung der Definition). -/
theorem oeffentlichkeitsrecht_nur_kenntnis (v t : Datum) (hv : Datum.lt v ⟨2015, 1, 1⟩ = false) (ht : Datum.lt t v = false) :
    genehmigung true v none t = some .nurKenntnis := by
  simp [genehmigung, hv, ht]

/-- Beispiel: Vorlage Montag, 4. Jänner 2027; die acht Wochen enden Montag, 1. März 2027: am 1. März schwebend, am 2. März genehmigt.
    Vor 2015, vor der Vorlage und bei einer Untersagung davor keine Antwort. -/
example : genehmigung false ⟨2027, 1, 4⟩ none ⟨2027, 3, 1⟩ = some .schwebend
    ∧ genehmigung false ⟨2027, 1, 4⟩ none ⟨2027, 3, 2⟩ = some .genehmigt
    ∧ genehmigung false ⟨2014, 12, 31⟩ none ⟨2027, 3, 2⟩ = none
    ∧ genehmigung false ⟨2027, 1, 4⟩ none ⟨2027, 1, 3⟩ = none
    ∧ genehmigung false ⟨2027, 1, 4⟩ (some ⟨2027, 1, 3⟩) ⟨2027, 3, 2⟩ = none := by decide +kernel

/-- Beispiel: Vorlage Samstag, 2. Jänner 2027; das rechnerische Ende Samstag, 27. Februar, verschoben Montag, 1. März: am 28. Februar offen,
    am 1. März offen, am 2. März genehmigt; eine Untersagung am 27. Februar wirkt, eine am 1. März ist offen. -/
example : genehmigung false ⟨2027, 1, 2⟩ none ⟨2027, 2, 27⟩ = some .schwebend
    ∧ genehmigung false ⟨2027, 1, 2⟩ none ⟨2027, 2, 28⟩ = some .offen
    ∧ genehmigung false ⟨2027, 1, 2⟩ none ⟨2027, 3, 1⟩ = some .offen
    ∧ genehmigung false ⟨2027, 1, 2⟩ none ⟨2027, 3, 2⟩ = some .genehmigt
    ∧ genehmigung false ⟨2027, 1, 2⟩ (some ⟨2027, 2, 27⟩) ⟨2027, 3, 2⟩ = some .untersagt
    ∧ genehmigung false ⟨2027, 1, 2⟩ (some ⟨2027, 3, 1⟩) ⟨2027, 3, 2⟩ = some .offen
    ∧ genehmigung false ⟨2027, 1, 2⟩ (some ⟨2027, 3, 2⟩) ⟨2027, 3, 3⟩ = some .genehmigt := by decide +kernel

/-- Frühjahr 2020: Vorlage am 2. März 2020, rechnerisches Ende 27. April. Bis zum spätesten verlängerten Ende (20. Juli, nach § 2 Abs 1
    Z 2) ist offen, danach genehmigt; vor dem Ende schwebend. -/
theorem genehmigung_2020 :
    genehmigung false ⟨2020, 3, 2⟩ none ⟨2020, 4, 27⟩ = some .schwebend ∧
    genehmigung false ⟨2020, 3, 2⟩ none ⟨2020, 4, 28⟩ = some .offen ∧
    genehmigung false ⟨2020, 3, 2⟩ none ⟨2020, 7, 20⟩ = some .offen ∧
    genehmigung false ⟨2020, 3, 2⟩ none ⟨2020, 7, 21⟩ = some .genehmigt := by decide +kernel

/-! ## Musikschulplan (§ 10) -/

/-- § 10 Abs 1: längstens alle fünf Jahre nach dem Inkrafttreten ist neu zu beraten und zu beschließen. -/
def neubeschlussSpaetestens (inkrafttreten : Datum) : Datum := inkrafttreten.plusJahre 5

example : neubeschlussSpaetestens ⟨2024, 1, 1⟩ = ⟨2029, 1, 1⟩ ∧ neubeschlussSpaetestens ⟨2024, 2, 29⟩ = ⟨2029, 2, 28⟩ := by
  decide +kernel

end AustrianLawLean.NOeMSchG.Statut
