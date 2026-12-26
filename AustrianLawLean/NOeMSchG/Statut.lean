import AustrianLawLean.Grundlagen.Fristende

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

Nicht modelliert: Der Inhalt des Statuts (§ 8 Abs 1 Z 1 bis 11) außer der Pflicht, ein Statut zu erlassen, wenn eine Förderung
angesprochen wird; die Aufnahme nach dem Statut (§ 5 Abs 3); §§ 9, 11.

## Geltungsbeginn

§ 5 in der geltenden Fassung seit 1. September 2026 (§ 16 Abs 3 Satz 1), davor die Fassung mit schriftlicher Anmeldung, im RIS mit
Erfassungsstichtag 1. Jänner 2015; davor `none`. § 8 Abs 2 ist seit 2015 gleich (frühere Fassungen nicht geprüft), § 10 Abs 1 auch. Gelesen:
§§ 15 und 16.

## Rechtsprechung

Abfrage im RIS am 23. Dezember 2026 (Justiz, Vwgh, Vfgh, Lvwg; Norm ‚NÖ Musikschulgesetz 2000‘): keine Treffer.

## Befunde

* **Seit 1. September 2026 schreibt das Gesetz keine Schriftform mehr vor; das Statut kann sie verlangen (`seit_september_2026_ohne_statutform`).**
* **Ohne Untersagung gilt das Statut nach dem verschobenen Ende der acht Wochen als genehmigt (`ohne_untersagung_genehmigt`).**
-/

-- Modultabelle: §§ 5, 8 und 10 NÖ MSchG 2000 (Aufnahme, Abmeldung, Statut mit Genehmigungsfiktion, Musikschulplan) | `seit_september_2026_ohne_statutform`, `ohne_untersagung_genehmigt`

namespace AustrianLawLean.NOeMSchG.Statut

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Datum
open AustrianLawLean.Grundlagen.Fristende

/-- Die neue Fassung des § 5 seit 1. September 2026. -/
def neueFassungAm (tag : Datum) : Bool := Datum.le ⟨2026, 9, 1⟩ tag

/-- § 5 Abs 2 und 3: Aufnahme nach freien Plätzen, Eignung (Wertung) und entsprechender Anmeldung. Bis 31. August 2026 war die Anmeldung
    schriftlich nötig; seither bestimmt das Statut die Form (`statutVerlangtSchriftform`). Vor dem 1. Jänner 2015 `none` (nicht geprüft). -/
def aufnahme (tag : Datum) (statutVerlangtSchriftform freierPlatz : Bool) (eignung : Wertung) (angemeldet schriftlich : Bool) :
    Option Wertung :=
  if Datum.le ⟨2015, 1, 1⟩ tag then
    some (if freierPlatz && angemeldet && (schriftlich || (neueFassungAm tag && !statutVerlangtSchriftform)) then eignung else .nein)
  else none

/-- Seit dem 1. September 2026 kommt es auf die Schriftform nicht an, wenn das Statut sie nicht verlangt. -/
theorem seit_september_2026_ohne_statutform (tag : Datum) (h : neueFassungAm tag = true) (p : Bool) (e : Wertung) (a s : Bool) :
    aufnahme tag false p e a s = aufnahme tag false p e a true := by
  unfold aufnahme
  simp [h]

/-- Ohne freien Platz keine Aufnahme (ab 2015). -/
theorem ohne_platz_nein (tag : Datum) (h : Datum.le ⟨2015, 1, 1⟩ tag = true) (s : Bool) (e : Wertung) (a w : Bool) :
    aufnahme tag s false e a w = some .nein := by
  simp [aufnahme, h]

example : aufnahme ⟨2026, 8, 31⟩ false true .ja true false = some .nein ∧ aufnahme ⟨2026, 9, 1⟩ false true .ja true false = some .ja
    ∧ aufnahme ⟨2026, 9, 1⟩ true true .ja true false = some .nein ∧ aufnahme ⟨2014, 12, 31⟩ false true .ja true true = none
    ∧ aufnahme ⟨2015, 1, 1⟩ false true .ja true true = some .ja ∧ aufnahme ⟨2027, 1, 1⟩ false true .offen true false = some .offen
    ∧ aufnahme ⟨2027, 1, 1⟩ false true .ja false true = some .nein := by decide +kernel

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

/-- § 8 Abs 1: Wer eine Förderung nach dem III. Abschnitt anspricht, hat ein Statut zu erlassen (ausgewiesen: Identität). -/
def statutPflicht (foerderungAngesprochen : Bool) : Bool := foerderungAngesprochen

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

/-- § 8 Abs 2: Stand am Tag `tag`. `untersagtAm`: der Tag, an dem die Untersagung zugestellt bzw. erlassen wurde (nicht bloß das
    Datum des Bescheids), `none` ohne Untersagung. Zwischen dem rechnerischen und dem nach
    § 33 Abs 2 AVG verschobenen Ende ist `offen`, ob die Frist der Behörde noch läuft. -/
def genehmigung (oeffentlichkeitsrecht : Bool) (vorlage : Datum) (untersagtAm : Option Datum) (tag : Datum) : Genehmigung :=
  if oeffentlichkeitsrecht then .nurKenntnis
  else
    let ende := achtWochen vorlage
    let spaet := fristendeAvg33 ende
    -- Eine Untersagung, die erst nach dem Betrachtungstag ergeht, ist an diesem Tag noch nicht geschehen.
    match untersagtAm.filter (fun u => Datum.le u tag) with
    | some u =>
      if Datum.le u ende then .untersagt
      else if Datum.lt spaet u then
        if Datum.lt spaet tag then .genehmigt else if Datum.lt ende tag then .offen else .schwebend
      else .offen
    | none =>
      if Datum.lt spaet tag then .genehmigt
      else if Datum.lt ende tag then .offen
      else .schwebend

/-- Ohne Untersagung ist das Statut nach dem verschobenen Ende genehmigt. -/
theorem ohne_untersagung_genehmigt (v t : Datum) (h : Datum.lt (fristendeAvg33 (achtWochen v)) t = true) :
    genehmigung false v none t = .genehmigt := by
  simp [genehmigung, h]

/-- Mit Öffentlichkeitsrecht gibt es keine Genehmigung, nur die Kenntnisnahme (ausgewiesen: Auswertung der Definition). -/
theorem oeffentlichkeitsrecht_nur_kenntnis (v t : Datum) (u : Option Datum) : genehmigung true v u t = .nurKenntnis := rfl

/-- Beispiel: Vorlage Montag, 4. Jänner 2027; die acht Wochen enden Montag, 1. März 2027: am 1. März schwebend, am 2. März genehmigt. -/
example : genehmigung false ⟨2027, 1, 4⟩ none ⟨2027, 3, 1⟩ = .schwebend
    ∧ genehmigung false ⟨2027, 1, 4⟩ none ⟨2027, 3, 2⟩ = .genehmigt := by decide +kernel

/-- Beispiel: Vorlage Samstag, 2. Jänner 2027; das rechnerische Ende Samstag, 27. Februar, verschoben Montag, 1. März: am 28. Februar offen,
    am 1. März offen, am 2. März genehmigt; eine Untersagung am 27. Februar wirkt, eine am 1. März ist offen. -/
example : genehmigung false ⟨2027, 1, 2⟩ none ⟨2027, 2, 27⟩ = .schwebend
    ∧ genehmigung false ⟨2027, 1, 2⟩ none ⟨2027, 2, 28⟩ = .offen
    ∧ genehmigung false ⟨2027, 1, 2⟩ none ⟨2027, 3, 1⟩ = .offen
    ∧ genehmigung false ⟨2027, 1, 2⟩ none ⟨2027, 3, 2⟩ = .genehmigt
    ∧ genehmigung false ⟨2027, 1, 2⟩ (some ⟨2027, 2, 27⟩) ⟨2027, 3, 2⟩ = .untersagt
    ∧ genehmigung false ⟨2027, 1, 2⟩ (some ⟨2027, 3, 1⟩) ⟨2027, 3, 2⟩ = .offen
    ∧ genehmigung false ⟨2027, 1, 2⟩ (some ⟨2027, 3, 2⟩) ⟨2027, 3, 3⟩ = .genehmigt := by decide +kernel

/-! ## Musikschulplan (§ 10) -/

/-- § 10 Abs 1: längstens alle fünf Jahre nach dem Inkrafttreten ist neu zu beraten und zu beschließen. -/
def neubeschlussSpaetestens (inkrafttreten : Datum) : Datum := inkrafttreten.plusJahre 5

example : neubeschlussSpaetestens ⟨2024, 1, 1⟩ = ⟨2029, 1, 1⟩ ∧ neubeschlussSpaetestens ⟨2024, 2, 29⟩ = ⟨2029, 2, 28⟩ := by
  decide +kernel

end AustrianLawLean.NOeMSchG.Statut
