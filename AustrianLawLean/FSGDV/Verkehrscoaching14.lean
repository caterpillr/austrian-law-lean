import AustrianLawLean.FSG.Massnahmen24
import AustrianLawLean.FSG.Stichtag

/-!
# Verkehrscoaching (§§ 14 und 15 FSG-DV)

Umfang, Gruppengröße, Kosten und Kursbesuchsbestätigung. Wann es anzuordnen ist, rechnet `FSG.Massnahmen24.coachingPflicht`, die Folgen der Nichtbefolgung `FSG.Massnahmen24.entziehenBisBefolgung`.

**Befund:** Das Mindestangebot kostet in der Gruppe wie im Einzelkurs 132 Euro: vier Einheiten zu 33 Euro oder zwei zu 66 Euro (`fsgdv_coaching_kosten`).

Fassung: RIS, geltende Fassung am 28. Dezember 2026, CC BY 4.0: § 14 (`NOR40109664`), § 15 (`NOR40264493`) FSG-DV, Gesetzesnummer `10012724`. Frühere Fassung: § 15 (`NOR40169663`, 13. 3. 2015 bis 31. 7. 2024). § 14 gerechnet ab
dem 1. September 2009, die Beträge ab dem 13. März 2015, davor `offen`.

§ 14 Abs 4 (Satz 1): „Die Dauer des Verkehrscoachings beträgt insgesamt mindestens vier Kurseinheiten, die in gleichen Teilen auf die beiden Teile gemäß Abs. 2 und 3 aufzuteilen sind.“

§ 15 Abs 6 (Satz 1): „Die Gebühr für die Teilnahme an einem Verkehrscoaching beträgt“ (Z 1) „für eine Gruppensitzung pro Kurseinheit und Teilnehmer 33 Euro,“ (Z 2) „für einen Einzelkurs pro Kurseinheit 66 Euro.“

## Rechtsprechung

Abgefragt am 28. 12. 2026: VwGH und LVwG zur Norm „FSG-DV 1997 §15“ (je 0), OGH „FSG-DV §15“ (0). Mit den Suchworten „Verkehrscoaching FSG-DV“ im Entscheidungstext: VwGH 0.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 15 Abs 5 Schlussteil fehlt „zu“ vor „enthalten“.

## Annahmen

* Ob die Mitarbeit „ausreichend“ und ein Einzelfall „begründet“ ist, sind Eingaben.

## Nicht modelliert

* @nicht-modelliert 10012724/p14/abs1: Ziel des Coachings.
* @nicht-modelliert 10012724/p14/abs2/satz1: Inhalt erster Teil (Erfahrungsberichte), Lehrinhalt.
* @nicht-modelliert 10012724/p14/abs2/satz2: ebenso.
* @nicht-modelliert 10012724/p14/abs2/satz3: ebenso.
* @nicht-modelliert 10012724/p14/abs3/satz1: Ziel des zweiten Teils.
* @nicht-modelliert 10012724/p14/abs3/satz2: ebenso.
* @nicht-modelliert 10012724/p14/abs3/satz3: ebenso.
* @nicht-modelliert 10012724/p15/abs2/satz2: geeignete Räumlichkeiten.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 14 und 15 FSG-DV (Verkehrscoaching: Umfang, Gruppe, Kosten, Bestätigung) | `fsgdv_coaching_umfang`, `fsgdv_coaching_kosten`, `fsgdv_coaching_bestaetigung`, `fsgdv_coaching_stichtag`

set_option autoImplicit false

namespace AustrianLawLean.FSGDV.Verkehrscoaching14

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- § 14 Abs 4 und § 15 Abs 1 Satz 1: Gruppenkurs mit mindestens vier Einheiten zu 50 Minuten, je zur Hälfte in zwei Teilen, 4 bis 12 Teilnehmende, halbtägig.

* @key 10012724/p14/abs4/satz1
* @key 10012724/p14/abs4/satz2
* @key 10012724/p15/abs1/satz1 -/
def gruppenkursOrdentlich (tag : Datum) (teil1 teil2 minutenJeEinheit teilnehmer : Nat) (halbtaegig : Bool) : Wertung :=
  FSG.Stichtag.seit ⟨2009, 9, 1⟩ tag
    (ofBool (decide (4 ≤ teil1 + teil2) && decide (teil1 = teil2) && decide (50 ≤ minutenJeEinheit) && decide (4 ≤ teilnehmer) && decide (teilnehmer ≤ 12) && halbtaegig))

/-- § 15 Abs 1 Satz 2 und 3: Einzelkurs ist in begründeten Einzelfällen möglich (‚kann‘), etwa bei fehlender Gruppenfähigkeit, Belastungen oder Sprachschwierigkeiten (‚insbesondere‘), und hat mindestens zwei Einheiten zu 50 Minuten, je zur Hälfte.
`begruendeterEinzelfall` ist eine Wertung; ohne Begründung sieht § 15 keinen Einzelkurs vor.

* @key 10012724/p15/abs1/satz2
* @key 10012724/p15/abs1/satz3 -/
def einzelkursOrdentlich (begruendeterEinzelfall : Wertung) (teil1 teil2 minutenJeEinheit : Nat) : Wertung :=
  und begruendeterEinzelfall (ofBool (decide (2 ≤ teil1 + teil2) && decide (teil1 = teil2) && decide (50 ≤ minutenJeEinheit)))

/-- § 15 Abs 2 Satz 1 und Abs 3: berechtigte Stelle (§ 23 Abs 1 Z 1 bis 4 SanG), Teil 1 Arzt oder Notfallsanitäter, Teil 2 Psychologe (§ 4 PsychologenG 2013), Qualifikation dokumentiert.

* @key 10012724/p15/abs2/satz1
* @key 10012724/p15/abs3/satz1
* @key 10012724/p15/abs3/satz2
* @key 10012724/p15/abs3/satz3 -/
def durchfuehrungZulaessig (stelleNachSanG teil1ArztOderNotfallsanitaeter teil2Psychologe qualifikationDokumentiert : Bool) : Bool :=
  stelleNachSanG && teil1ArztOderNotfallsanitaeter && teil2Psychologe && qualifikationDokumentiert

/-- § 15 Abs 4: Pflichten der organisierenden Stelle, darunter die Meldung zweimal jährlich.

* @key 10012724/p15/abs4/satz1
* @key 10012724/p15/abs4/z1
* @key 10012724/p15/abs4/z2
* @key 10012724/p15/abs4/z3
* @key 10012724/p15/abs4/z4
* @key 10012724/p15/abs4/z5 -/
def pflichtenErfuellt (raeume personal bestaetigungAusgestellt dokumentiert : Bool) (meldungenImJahr : Nat) : Bool :=
  raeume && personal && bestaetigungAusgestellt && dokumentiert && decide (2 ≤ meldungenImJahr)

/-- § 15 Abs 5: Bestätigung nur bei Anwesenheit während der ganzen Dauer, ausreichender Mitarbeit und vollständig bezahlter Gebühr.

* @key 10012724/p15/abs5/satz1
* @key 10012724/p15/abs5/z1
* @key 10012724/p15/abs5/z2
* @key 10012724/p15/abs5/z3 -/
def bestaetigungAuszustellen (anwesendGanz : Bool) (mitarbeit : Wertung) (gebuehrBezahlt : Bool) : Wertung :=
  und (ofBool anwesendGanz) (und mitarbeit (ofBool gebuehrBezahlt))

/-- § 15 Abs 5 Schlussteil: Ort und Datum, Organisation, Kursleiter, Unterschrift.

* @key 10012724/p15/abs5/s1 -/
def bestaetigungVollstaendig (ortDatum organisation namen unterschrift : Bool) : Bool := ortDatum && organisation && namen && unterschrift

/-- § 15 Abs 6 Satz 1 und 2: Gebühr in Euro je Einheit, inklusive aller Zuschläge. `none` vor dem 13. März 2015.

* @key 10012724/p15/abs6/satz1
* @key 10012724/p15/abs6/satz2 -/
def gebuehr (tag : Datum) (einzelkurs : Bool) (einheiten : Nat) : Option Nat :=
  if Datum.lt tag ⟨2015, 3, 13⟩ then none
  else if Datum.lt tag ⟨2024, 8, 1⟩ then some ((if einzelkurs then 50 else 25) * einheiten)
  else some ((if einzelkurs then 66 else 33) * einheiten)

/-- § 15 Abs 6 Satz 3 und 4: Ein Dolmetscher kann beigezogen werden; die Kosten tragen die Teilnehmenden.

* @key 10012724/p15/abs6/satz3
* @key 10012724/p15/abs6/satz4 -/
def dolmetschkostenTraegtTeilnehmer (fremdsprachig beigezogen : Bool) : Bool := fremdsprachig && beigezogen

/-- Umfang und Gruppengröße an den Grenzen. -/
theorem fsgdv_coaching_umfang :
    gruppenkursOrdentlich ⟨2026, 1, 1⟩ 2 2 50 4 true = .ja ∧ gruppenkursOrdentlich ⟨2026, 1, 1⟩ 2 2 50 12 true = .ja ∧
    gruppenkursOrdentlich ⟨2026, 1, 1⟩ 2 2 50 3 true = .nein ∧ gruppenkursOrdentlich ⟨2026, 1, 1⟩ 2 2 50 13 true = .nein ∧
    gruppenkursOrdentlich ⟨2026, 1, 1⟩ 1 2 50 4 true = .nein ∧ gruppenkursOrdentlich ⟨2026, 1, 1⟩ 1 3 50 4 true = .nein ∧
    gruppenkursOrdentlich ⟨2026, 1, 1⟩ 1 1 50 4 true = .nein ∧ gruppenkursOrdentlich ⟨2026, 1, 1⟩ 2 2 49 4 true = .nein ∧
    gruppenkursOrdentlich ⟨2026, 1, 1⟩ 2 2 50 4 false = .nein ∧ gruppenkursOrdentlich ⟨2009, 8, 31⟩ 2 2 50 4 true = .offen ∧
    einzelkursOrdentlich .ja 1 1 50 = .ja ∧ einzelkursOrdentlich .nein 1 1 50 = .nein ∧ einzelkursOrdentlich .offen 1 1 50 = .offen ∧
    einzelkursOrdentlich .ja 0 1 50 = .nein ∧ einzelkursOrdentlich .ja 2 0 50 = .nein ∧ einzelkursOrdentlich .ja 1 1 49 = .nein ∧
    durchfuehrungZulaessig true true true true = true ∧ durchfuehrungZulaessig false true true true = false ∧
    durchfuehrungZulaessig true false true true = false ∧ durchfuehrungZulaessig true true false true = false ∧ durchfuehrungZulaessig true true true false = false ∧
    pflichtenErfuellt true true true true 2 = true ∧ pflichtenErfuellt true true true true 1 = false ∧ pflichtenErfuellt false true true true 2 = false := by
  decide

/-- Die Gebühr mit ihrem Stichtag. -/
theorem fsgdv_coaching_kosten :
    gebuehr ⟨2026, 1, 1⟩ false 4 = some 132 ∧ gebuehr ⟨2026, 1, 1⟩ true 2 = some 132 ∧ gebuehr ⟨2024, 8, 1⟩ false 1 = some 33 ∧
    gebuehr ⟨2024, 7, 31⟩ false 4 = some 100 ∧ gebuehr ⟨2024, 7, 31⟩ true 2 = some 100 ∧ gebuehr ⟨2015, 3, 13⟩ false 1 = some 25 ∧
    gebuehr ⟨2015, 3, 12⟩ false 4 = none := by
  decide

/-- Bestätigung und Dolmetschkosten. -/
theorem fsgdv_coaching_bestaetigung :
    bestaetigungAuszustellen true .ja true = .ja ∧ bestaetigungAuszustellen false .ja true = .nein ∧ bestaetigungAuszustellen true .nein true = .nein ∧
    bestaetigungAuszustellen true .offen true = .offen ∧ bestaetigungAuszustellen true .ja false = .nein ∧
    bestaetigungVollstaendig true true true true = true ∧ bestaetigungVollstaendig true true true false = false ∧
    dolmetschkostenTraegtTeilnehmer true true = true ∧ dolmetschkostenTraegtTeilnehmer true false = false ∧ dolmetschkostenTraegtTeilnehmer false true = false := by
  decide

/-- Der Stichtag des § 14 am ersten Tag. -/
theorem fsgdv_coaching_stichtag : gruppenkursOrdentlich ⟨2009, 9, 1⟩ 2 2 50 4 true = .ja := by
  decide

end AustrianLawLean.FSGDV.Verkehrscoaching14
