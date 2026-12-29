import AustrianLawLean.KtnStrG.Erhaltungspflicht

/-!
# Kärntner Straßengesetz 2017: Straßenkreuzungen (§§ 29, 30, 31)

Fassung: RIS, Landesrecht Kärnten, Stichtag 29. Dezember 2026 (CC BY 4.0), Gesetzesnummer 20000303. § 29 `LKT40011361`, § 31
`LKT40011365` (ab 10. 3. 2017), § 30 `LKT40019957` (ab 1. 1. 2025). Frühere Fassungen des § 30: `LKT40018186` (1. 7. 2023 bis 31. 12. 2024),
`LKT40015078` (5. 11. 2020 bis 30. 6. 2023), `LKT40011670` (1. 6. 2018 bis 4. 11. 2020); die Fassung vor dem 1. 6. 2018 wurde nicht gelesen.
Zitate (RIS, Landesrecht Kärnten):
* **§ 29 Abs 2:** „gilt als kreuzende Straße die niedriger gereihte, als gekreuzte Straße die höher gereihte (§ 3), dabei reiht jede öffentliche Straße vor eine nicht öffentliche Straße.“
* **§ 30 Abs 1 Satz 1:** „haben sie die Erhaltungspflichtigen der gekreuzten Straßen herzustellen; die Kosten sind von den Erhaltungspflichtigen beider Straßen zu gleichen Teilen zu tragen.“
* **§ 30 Abs 2:** „Die Erhaltung der Straßenüberbrückungen obliegt den Erhaltungspflichtigen der Straße, in deren Zuge sie liegen.“
* **§ 30 Abs 4 Satz 3:** „Kommt über die Kostenteilung keine Einigung zwischen dem Land und der Gemeinde zustande, haben das Land und die Gemeinde die Kosten jeweils zur Hälfte zu tragen.“
* **§ 30 Abs 4 der Fassung bis 30. 6. 2023** (`LKT40015078`): „sind vom Land zu erhalten.“
* **§ 31 Abs 1:** „Die Herstellung neuer Kreuzungen an öffentlichen Straßen durch nicht öffentliche Straßen bedarf einer Bewilligung der Straßenbehörde.“

Keine Rechtsauskunft. Siehe README.

## Rechtsprechung

VwGH-Rechtssätze, RIS-Normsuche vom 29. 12. 2026: `K-StrG 2017` und `StrG Krnt 2017` je 0 Treffer, beim VfGH `K-StrG 2017` 0 Treffer. Zum Vorgänger
(`LStG Krnt 1991`) 92 Treffer beim VwGH, keine beim VfGH und OGH (Justiz); gelesen wurde je der erste Rechtssatz der zehn neuesten
Geschäftszahlen, die nicht schon in anderen Modulen stehen, davon betrifft keiner §§ 29 bis 31. Die übrigen 82, die Entscheidungstexte und eine Volltextsuche nicht.

## Geltungsbeginn

Die Funktionen, die nach dem Tag fragen (`stichtag`), sagen vor dem maßgeblichen Stand `none`; die übrigen (etwa die Reihung oder die
Fälligkeit) gelten ab dem 10. März 2017.

## Befunde

* **Bei der Verbesserung einer bestehenden Kreuzung baut der Erhalter der höher gereihten Straße, die Kosten werden zwischen
  öffentlichen Straßen verschiedener Gruppen ohne abweichenden Schlüssel bei unverhältnismäßig teuren Brücken je zur Hälfte geteilt
  (`verbesserung_halbe_halbe`, bewiesen für Gemeinde- und Landesstraße).**
* **Die Brücke erhält, wer die Straße erhält, die darüber führt, auch wenn das die niedriger gereihte ist (`bruecke_folgt_der_strasse_oben`).**
* **Die Erhaltung alter Bundesstraßen-Kreuzungsbauwerke hat zweimal gewechselt: bis 30. 6. 2023 beim Land (nur an Landesstraßen B), dann
  ohne Sonderregel, seit 1. 1. 2025 bei den Gemeinden (`altbauwerk_dreimal`).**
* **Für Kreuzungen von Straßen derselben Gruppe sagt § 30 Abs 1 nichts (`gleiche_gruppe_ungeregelt`).**

## Nicht modelliert

* § 29 Abs 1: Anforderungen an die Herstellung und Erhaltung von Kreuzungen, ohne eigene Rechnung.
* § 30 vor dem 1. 6. 2018 (Fassung nicht gelesen).
* § 5 Abs 3: Brücken können zu Straßen einer höheren Gruppe erklärt werden; die Gruppe ist Eingabe.
* § 55 Abs 4: Auf Landesstraßen B außerhalb des Ortsgebiets sind zusätzliche Anschlüsse nicht öffentlicher Straßen grundsätzlich
  unzulässig; die Bewilligung nach § 31 Abs 1 ersetzt die Prüfung nicht.
* Die bis 30. 6. 2023 genannten Bezirksstraßen kommen in `Strasse` nicht vor.
* § 31 Abs 2: die Vorbehalte zugunsten der §§ 11 und 55 Abs 2.

Zuordnung der übrigen Stellen:
* @nicht-modelliert 20000303/p29/abs1: technische Anforderungen ohne eigene Rechnung
-/

-- Modultabelle: §§ 29, 30, 31 Kärntner Straßengesetz 2017 (Straßenkreuzungen: Rang, Verbesserung, Erhaltung, neue Kreuzungen) | `verbesserung_halbe_halbe`, `bruecke_folgt_der_strasse_oben`

namespace AustrianLawLean.KtnStrG.Kreuzungen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.KtnStrG.Erhaltungspflicht (Strassenart ab2017 abJuli2023)

/-- Erster gelesener Stand des § 30. -/
def ab2018 : Datum := ⟨2018, 6, 1⟩
/-- Inkrafttreten des heutigen § 30 Abs 4. -/
def ab2025 : Datum := ⟨2025, 1, 1⟩

/-- Die Straße einer Kreuzung: öffentlich in einer Gruppe des § 3, oder nicht öffentlich. -/
inductive Strasse where
  | oeffentlich (art : Strassenart)
  | nichtOeffentlich
  deriving DecidableEq, Repr

/-- Die Reihung des § 3 Abs 1 (kleiner ist höher); ‚jede öffentliche Straße vor eine nicht öffentliche Straße‘ (§ 29 Abs 2). -/
def rang : Strasse → Nat
  | .oeffentlich .landesstrasse => 1
  | .oeffentlich .radverkehrsweg => 2
  | .oeffentlich .eisenbahnzufahrt => 4
  | .oeffentlich .gemeindestrasse => 5
  | .oeffentlich .verbindungsstrasse => 6
  | .nichtOeffentlich => 7

/-- Welche Straße kreuzt, welche gekreuzt wird. -/
structure Rollen where
  kreuzend : Strasse
  gekreuzt : Strasse
  deriving DecidableEq, Repr

/-- **§ 29 Abs 2:** Bei Straßen verschiedener Gruppen (oder öffentlich und nicht öffentlich) kreuzt die niedriger gereihte, gekreuzt wird die
    höher gereihte. Bei gleichem Rang sagt Abs 2 nichts (`none`).
    @key 20000303/p29/abs2 -/
def rollen (stichtag : Datum) (a b : Strasse) : Option Rollen :=
  if Datum.lt stichtag ab2017 || rang a == rang b then none
  else some (if rang a < rang b then ⟨b, a⟩ else ⟨a, b⟩)

example : rollen ⟨2026, 12, 29⟩ (.oeffentlich .gemeindestrasse) (.oeffentlich .landesstrasse)
      = some ⟨.oeffentlich .gemeindestrasse, .oeffentlich .landesstrasse⟩ ∧
    rollen ⟨2026, 12, 29⟩ (.oeffentlich .verbindungsstrasse) .nichtOeffentlich
      = some ⟨.nichtOeffentlich, .oeffentlich .verbindungsstrasse⟩ ∧
    rollen ⟨2026, 12, 29⟩ .nichtOeffentlich .nichtOeffentlich = none ∧
    rollen ⟨2017, 3, 9⟩ .nichtOeffentlich (.oeffentlich .landesstrasse) = none := by decide

/-- Wer die notwendig gewordene Verbesserung ausführt. -/
inductive Ausfuehrer where
  | erhalterDerGekreuzten
  /-- Ist die kreuzende Straße nicht öffentlich: die Berechtigten an ihr. -/
  | berechtigteDerKreuzenden
  deriving DecidableEq, Repr

/-- Ergebnis nach § 30 Abs 1: wer ausführt, und der Anteil des Erhalters der gekreuzten Straße an den Kosten (`none`: nicht geregelt). -/
structure Verbesserung where
  ausfuehrer : Ausfuehrer
  anteilGekreuzte : Option Rat
  deriving DecidableEq, Repr

/-- **§ 30 Abs 1:** Verbesserungen an bestehenden Kreuzungen. Zwischen öffentlichen Straßen verschiedener Gruppen führt der Erhalter der
    gekreuzten aus, die Kosten tragen beide zu gleichen Teilen. Bei Brücken mit unverhältnismäßig hohen Kosten kann ein anderer Schlüssel
    vereinbart werden (`vereinbart`, Anteil der gekreuzten). Eine abweichende Vereinbarung außerhalb dieses Falls regelt der Text nicht: Dann
    nennt das Modell keinen Anteil (`none`), ebenso solange offen ist, ob der Brückenfall vorliegt. Ist die kreuzende Straße nicht
    öffentlich, führen die Berechtigten aus; wer zahlt, sagt der dritte Satz nicht (`none`). Steht die Notwendigkeit nicht fest, greift Abs 1
    nicht (`none`). Sonst (gleiche Gruppe, keine öffentliche gekreuzte Straße) sagt Abs 1 nichts.
    @key 20000303/p30/abs1 -/
def verbesserung (stichtag : Datum) (notwendig : Wertung) (a b : Strasse) (bruckeUnverhaeltnismaessig : Wertung)
    (vereinbart : Option Rat) : Option Verbesserung :=
  if Datum.lt stichtag ab2018 then none
  else match notwendig, rollen stichtag a b with
  | .ja, some ⟨.nichtOeffentlich, .oeffentlich _⟩ => some ⟨.berechtigteDerKreuzenden, none⟩
  | .ja, some ⟨.oeffentlich _, .oeffentlich _⟩ =>
    some ⟨.erhalterDerGekreuzten,
      match vereinbart with
      | none => some (1 / 2)
      | some anteil => (match bruckeUnverhaeltnismaessig with | .ja => some anteil | _ => none)⟩
  | _, _ => none

/-- Zwischen öffentlichen Straßen verschiedener Gruppen ohne abweichende Vereinbarung: die Hälfte für jeden, auch bei Brücken. -/
theorem verbesserung_halbe_halbe (bruecke : Wertung) :
    verbesserung ⟨2026, 12, 29⟩ .ja (.oeffentlich .gemeindestrasse) (.oeffentlich .landesstrasse) bruecke none
      = some ⟨.erhalterDerGekreuzten, some (1 / 2)⟩ := rfl

example : verbesserung ⟨2026, 12, 29⟩ .ja (.oeffentlich .gemeindestrasse) (.oeffentlich .landesstrasse) .offen none
    = some ⟨.erhalterDerGekreuzten, some (1 / 2)⟩ := verbesserung_halbe_halbe _

/-- Die Vereinbarung gilt bei Brücken mit unverhältnismäßig hohen Kosten; ohne diese Feststellung nennt das Modell keinen Anteil. -/
theorem vereinbarung_nur_bei_bruecken_entschieden :
    (verbesserung ⟨2026, 12, 29⟩ .ja (.oeffentlich .landesstrasse) (.oeffentlich .gemeindestrasse) .ja (some (3 / 4)))
      = some ⟨.erhalterDerGekreuzten, some (3 / 4)⟩ ∧
    verbesserung ⟨2026, 12, 29⟩ .ja (.oeffentlich .landesstrasse) (.oeffentlich .gemeindestrasse) .nein (some (3 / 4))
      = some ⟨.erhalterDerGekreuzten, none⟩ ∧
    verbesserung ⟨2026, 12, 29⟩ .ja (.oeffentlich .landesstrasse) (.oeffentlich .gemeindestrasse) .offen (some (3 / 4))
      = some ⟨.erhalterDerGekreuzten, none⟩ := by decide +kernel

theorem gleiche_gruppe_ungeregelt (s : Datum) (n : Wertung) (x : Strasse) (b : Wertung) (v : Option Rat) :
    verbesserung s n x x b v = none := by
  cases n <;> simp [verbesserung, rollen]

example : verbesserung ⟨2026, 12, 29⟩ .ja (.oeffentlich .gemeindestrasse) (.oeffentlich .gemeindestrasse) .nein none = none :=
  gleiche_gruppe_ungeregelt _ _ _ _ _
example : verbesserung ⟨2026, 12, 29⟩ .ja .nichtOeffentlich (.oeffentlich .gemeindestrasse) .nein none
      = some ⟨.berechtigteDerKreuzenden, none⟩ ∧
    verbesserung ⟨2026, 12, 29⟩ .offen .nichtOeffentlich (.oeffentlich .gemeindestrasse) .nein none = none ∧
    verbesserung ⟨2018, 5, 31⟩ .ja .nichtOeffentlich (.oeffentlich .gemeindestrasse) .nein none = none := by decide +kernel

/-! ## § 30 Abs 2 bis 4: Erhaltung -/

/-- Wer eine Anlage der Kreuzung erhält. -/
inductive Erhalter where
  /-- § 30 Abs 2: die Erhaltungspflichtigen der Straße, in deren Zug die Überbrückung liegt. -/
  | derStrasse (strasse : Strasse)
  | berechtigte
  /-- § 30 Abs 4 (ab 1. 1. 2025): die Gemeinden. -/
  | gemeinden
  /-- § 30 Abs 4 bis 30. 6. 2023: das Land. -/
  | land
  deriving DecidableEq, Repr

/-- Die Anlage: eine Straßenüberbrückung (mit der Straße, in deren Zug sie liegt) oder eine sonstige bauliche Anlage. -/
inductive Anlage where
  | ueberbrueckung (imZugeVon : Strasse)
  | sonstige (besondereRegelung : Bool)
  deriving DecidableEq, Repr

/-- **§ 30 Abs 2, 3 und 4 erster Satz:** Wer erhält? Fiel das Kreuzungsbauwerk bis 31. 12. 2004 unter § 12 Abs 1 Bundesstraßengesetz 1971
    (`altBundesstrassenBauwerk`), gilt ab 1. 1. 2025 Abs 4: die Gemeinden. Vom 1. 6. 2018 bis 30. 6. 2023 hatte das Land solche Bauwerke an
    Landesstraßen B zu erhalten (`anLandesstrasseB`); vom 1. 7. 2023 bis 31. 12. 2024 gab es keine Sonderregel. Sonst die Überbrückung die
    Erhaltungspflichtigen ihrer Straße; sonstige Anlagen, soweit keine besondere Regelung besteht (dann `none`), die der kreuzenden, bei nicht
    öffentlicher kreuzender Straße die Berechtigten.
    @key 20000303/p30/abs2
    @key 20000303/p30/abs3
    @key 20000303/p30/abs4/satz1 -/
def erhalter (stichtag : Datum) (altBundesstrassenBauwerk anLandesstrasseB : Bool) (anlage : Anlage) (a b : Strasse) : Option Erhalter :=
  if Datum.lt stichtag ab2018 then none
  else if altBundesstrassenBauwerk && !Datum.lt stichtag ab2025 then some .gemeinden
  else if altBundesstrassenBauwerk && anLandesstrasseB && Datum.lt stichtag abJuli2023 then some .land
  else match anlage with
    | .ueberbrueckung s => some (.derStrasse s)
    | .sonstige true => none
    | .sonstige false =>
      match rollen stichtag a b with
      | some ⟨.nichtOeffentlich, _⟩ => some .berechtigte
      | some ⟨k, _⟩ => some (.derStrasse k)
      | none => none

/-- Dasselbe Bauwerk (Überbrückung in der Gemeindestraße) wechselt den Erhalter. -/
theorem altbauwerk_dreimal :
    let g : Strasse := .oeffentlich .gemeindestrasse
    let l : Strasse := .oeffentlich .landesstrasse
    erhalter ⟨2023, 6, 30⟩ true true (.ueberbrueckung g) g l = some .land ∧
    erhalter ⟨2023, 7, 1⟩ true true (.ueberbrueckung g) g l = some (.derStrasse g) ∧
    erhalter ⟨2024, 12, 31⟩ true true (.ueberbrueckung g) g l = some (.derStrasse g) ∧
    erhalter ⟨2025, 1, 1⟩ true true (.ueberbrueckung g) g l = some .gemeinden := by decide

/-- Die Brücke folgt der Straße, die über sie führt, gleich welchen Rang sie hat. -/
theorem bruecke_folgt_der_strasse_oben (s a b : Strasse) :
    erhalter ⟨2026, 12, 29⟩ false false (.ueberbrueckung s) a b = some (.derStrasse s) := rfl

example : erhalter ⟨2026, 12, 29⟩ false false (.ueberbrueckung (.oeffentlich .gemeindestrasse)) (.oeffentlich .gemeindestrasse)
    (.oeffentlich .landesstrasse) = some (.derStrasse (.oeffentlich .gemeindestrasse)) := bruecke_folgt_der_strasse_oben _ _ _

example : erhalter ⟨2026, 12, 29⟩ false false (.sonstige false) (.oeffentlich .landesstrasse) (.oeffentlich .gemeindestrasse)
      = some (.derStrasse (.oeffentlich .gemeindestrasse)) ∧
    erhalter ⟨2026, 12, 29⟩ false false (.sonstige false) (.oeffentlich .landesstrasse) .nichtOeffentlich = some .berechtigte ∧
    erhalter ⟨2026, 12, 29⟩ false false (.sonstige true) (.oeffentlich .landesstrasse) .nichtOeffentlich = none ∧
    erhalter ⟨2026, 12, 29⟩ true false (.sonstige false) (.oeffentlich .landesstrasse) .nichtOeffentlich = some .gemeinden ∧
    erhalter ⟨2020, 1, 1⟩ true false (.sonstige false) (.oeffentlich .landesstrasse) .nichtOeffentlich = some .berechtigte ∧
    erhalter ⟨2018, 5, 31⟩ true true (.sonstige false) .nichtOeffentlich .nichtOeffentlich = none := by decide

/-- Kosten einer Wiederinstandsetzung oder eines Neubaus nach § 30 Abs 4. -/
structure Aufteilung where
  land : Rat
  gemeinde : Rat
  deriving DecidableEq, Repr

/-- **§ 30 Abs 4 zweiter und dritter Satz:** Wiederinstandsetzung oder Neubau eines früheren Bundesstraßen-Bauwerks: Land und Gemeinde, ohne
    Einigung je zur Hälfte. Bei Einigung gilt der vereinbarte Anteil der Gemeinde. Ein Anteil unter
    null oder über den Kosten ist keine mögliche Eingabe (`none`).
    @key 20000303/p30/abs4/satz2-3 -/
def wiederherstellung (stichtag : Datum) (einigungGemeinde : Option Rat) (kosten : Rat) : Option Aufteilung :=
  if Datum.lt stichtag ab2025 then none
  else match einigungGemeinde with
    | some g => if g < 0 ∨ kosten < g then none else some ⟨kosten - g, g⟩
    | none => some ⟨kosten / 2, kosten / 2⟩

example : wiederherstellung ⟨2026, 12, 29⟩ none 1000 = some ⟨500, 500⟩ ∧
    wiederherstellung ⟨2026, 12, 29⟩ (some 300) 1000 = some ⟨700, 300⟩ ∧
    wiederherstellung ⟨2024, 12, 31⟩ none 1000 = none ∧
    wiederherstellung ⟨2026, 12, 29⟩ (some 1200) 1000 = none := by decide +kernel

/-! ## § 31: neue Kreuzungen -/

/-- **§ 31 Abs 1:** Braucht die neue Kreuzung eine Bewilligung der Straßenbehörde? Ja, wenn eine nicht öffentliche Straße eine neue Kreuzung
    an einer öffentlichen Straße herstellt. Für andere Fälle sagt Abs 1 nichts (`none`).
    @key 20000303/p31/abs1 -/
def neueKreuzungBewilligung (stichtag : Datum) (neu an : Strasse) : Option Bool :=
  if Datum.lt stichtag ab2017 then none
  else match neu, an with
    | .nichtOeffentlich, .oeffentlich _ => some true
    | _, _ => none

example : neueKreuzungBewilligung ⟨2026, 12, 29⟩ .nichtOeffentlich (.oeffentlich .gemeindestrasse) = some true ∧
    neueKreuzungBewilligung ⟨2026, 12, 29⟩ (.oeffentlich .gemeindestrasse) (.oeffentlich .landesstrasse) = none ∧
    neueKreuzungBewilligung ⟨2017, 3, 9⟩ .nichtOeffentlich (.oeffentlich .gemeindestrasse) = none := by decide

/-- **§ 31 Abs 2 erster Satz:** Wer stellt die durch eine neue Kreuzung öffentlicher Straßen erforderlichen Anlagen her? Die
    Erhaltungspflichtigen der Straße, durch deren Herstellung die Kreuzung nötig wurde; bei einer nicht öffentlichen die Berechtigten.
    Die gekreuzte Straße `bestehend` muss öffentlich sein (sonst `none`). Die §§ 11 und 55 Abs 2 bleiben unberührt.
    @key 20000303/p31/abs2/satz1 -/
def neueKreuzungHerstellung (stichtag : Datum) (verursacher bestehend : Strasse) : Option Erhalter :=
  if Datum.lt stichtag ab2017 then none
  else match bestehend with
    | .nichtOeffentlich => none
    | .oeffentlich _ =>
      some (match verursacher with
        | .nichtOeffentlich => .berechtigte
        | s => .derStrasse s)

example : neueKreuzungHerstellung ⟨2026, 12, 29⟩ .nichtOeffentlich (.oeffentlich .landesstrasse) = some .berechtigte ∧
    neueKreuzungHerstellung ⟨2026, 12, 29⟩ (.oeffentlich .gemeindestrasse) (.oeffentlich .landesstrasse)
      = some (.derStrasse (.oeffentlich .gemeindestrasse)) ∧
    neueKreuzungHerstellung ⟨2026, 12, 29⟩ (.oeffentlich .gemeindestrasse) .nichtOeffentlich = none ∧
    neueKreuzungHerstellung ⟨2017, 3, 9⟩ .nichtOeffentlich (.oeffentlich .landesstrasse) = none := by decide

/-- **§ 31 Abs 2 zweiter Satz:** ‚Für die Erhaltung gilt § 30 Abs 2 und 3‘: Die Anlagen einer neuen Kreuzung erhält, wer sie nach diesen
    Absätzen bei einer bestehenden erhielte (§ 30 Abs 4 betrifft nur alte Bauwerke). Die früheren Fassungen des § 30 sind erst ab dem
    1. 6. 2018 gelesen, davor `none`.
    @key 20000303/p31/abs2/satz2 -/
def neueKreuzungErhaltung (stichtag : Datum) (anlage : Anlage) (a b : Strasse) : Option Erhalter :=
  erhalter stichtag false false anlage a b

example : neueKreuzungErhaltung ⟨2026, 12, 29⟩ (.sonstige false) .nichtOeffentlich (.oeffentlich .landesstrasse) = some .berechtigte ∧
    neueKreuzungErhaltung ⟨2026, 12, 29⟩ (.ueberbrueckung (.oeffentlich .landesstrasse)) .nichtOeffentlich (.oeffentlich .landesstrasse)
      = some (.derStrasse (.oeffentlich .landesstrasse)) ∧
    neueKreuzungErhaltung ⟨2018, 5, 31⟩ (.sonstige false) .nichtOeffentlich (.oeffentlich .landesstrasse) = none := by decide

end AustrianLawLean.KtnStrG.Kreuzungen
