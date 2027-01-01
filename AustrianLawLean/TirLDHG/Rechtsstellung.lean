import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.AVG.Befangenheit
import AustrianLawLean.TirLDHG.Stellvertretung

/-!
# Tiroler Lehrer-Diensthoheitsgesetz 2014: Rechtsstellung, Verschwiegenheit, Befangenheit und Weisungsfreiheit (§§ 24 bis 26)

Keine Rechtsauskunft. Siehe README.

Fassung: Gesetzesnummer `20000562`: § 24 (`LTI40054389`), § 25 (`LTI40054390`), § 26 (`LTI40054391`).

RIS, geltende Fassung am 1. Jänner 2027 (CC BY 4.0).

Betroffen sind die Mitglieder der Gleichbehandlungskommission, die Gleichbehandlungsbeauftragte, ihre Stellvertretung und die
Kontaktpersonen.

## Geltungsbeginn

Die gelesenen Fassungen gelten seit 1. Juni 2026. Die Vorfassungen sind nicht verglichen; vor diesem Tag antworten die Funktionen mit Datum
`offen`.

## Zitate

* **§ 24 Abs 1:** „… bedarf der Zustimmung der betreffenden Personen.“
* **§ 24 Abs 2:** „Ihnen ist ohne Kürzung der Bezüge (Entgelte) die zur Erfüllung ihrer Aufgaben notwendige freie Zeit zu gewähren, soweit dem
  nicht unaufschiebbare dienstliche Obliegenheiten entgegenstehen.“
* **§ 24 Abs 3:** „Die im Abs. 1 genannten Personen dürfen in der Ausübung ihrer Tätigkeit nicht beschränkt und aus diesem Grund nicht
  benachteiligt werden.“
* **§ 25 Abs 1:** „Sie sind weiters zur Verschwiegenheit über alle Mitteilungen von Lehrerinnen und Lehrern oder Bewerberinnen und Bewerbern
  verpflichtet, deren vertrauliche Behandlung von diesen gewünscht wird.“
* **§ 25 Abs 2:** Für die Befangenheit gilt „§ 7 Abs. 1 Z 1, 2 und 3 AVG, sinngemäß“.
* **§ 26 Abs 3:** Keine Auskunftspflicht gegenüber der Landesregierung „im Fall des § 25 Abs. 1 zweiter Satz“ und über sonstige, bestimmte
  Lehrpersonen oder Bewerber betreffende Angelegenheiten, „sofern diese der Auskunftserteilung nicht ausdrücklich zustimmen“.

## Befunde

* **Ohne Zustimmung keine Bestellung** (`bestellungOhneZustimmungNie`).
* **Vertraulich Mitgeteiltes bleibt auch gegenüber der Landesregierung geschützt** (`vertraulich_nie_auskunft`); eine Zustimmung der
  betroffenen Person ändert daran im Fall des § 25 Abs 1 Satz 2 nichts.

## Nicht modelliert

* § 24 Abs 4: Ermöglichung von Fortbildungen.
* § 26 Abs 1: Weisungsfreiheit; Abs 2: Unterrichtungsrecht der Landesregierung (nur als Regel, deren Ausnahmen Abs 3 enthält).
-/

-- Modultabelle: §§ 24 bis 26 Lehrer-Diensthoheitsgesetz 2014 (Tirol): Rechtsstellung, Verschwiegenheit, Befangenheit, Auskunft | `vertraulich_nie_auskunft`, `bestellungOhneZustimmungNie`

namespace AustrianLawLean.TirLDHG.Rechtsstellung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Inkrafttreten der gelesenen Fassungen der §§ 24 bis 26: 1. Juni 2026. -/
def fassungStichtag : Datum := ⟨2026, 6, 1⟩

/-- § 24 Abs 1: Die Bestellung bedarf der Zustimmung der betreffenden Person. `nein`, wenn die Zustimmung fehlt; sonst `offen` (die übrigen
Voraussetzungen sind hier nicht geprüft). Vor dem Stichtag `offen`.
    @key 20000562/p24@LTI40054389/abs1 -/
def bestellungZulaessig (am : Datum) (zugestimmt : Wertung) : Wertung :=
  if Datum.lt am fassungStichtag then .offen
  else match zugestimmt with
    | .nein => .nein
    | _ => .offen

/-- § 24 Abs 2 Satz 2: Die notwendige freie Zeit ist ohne Kürzung der Bezüge zu gewähren, soweit keine unaufschiebbaren dienstlichen
Obliegenheiten entgegenstehen. `notwendig`: für die Aufgaben erforderlich; `unaufschiebbar`: eine solche Obliegenheit steht entgegen.
`ja`: zu gewähren. Ist die Zeit nicht notwendig, `offen` (über anderes sagt der Satz nichts).
    @key 20000562/p24@LTI40054389/abs2/satz2
    @nicht-modelliert 20000562/p24@LTI40054389/abs2/satz1: Tätigkeit neben den Dienstpflichten; Regel ohne Bedingung.
    @nicht-modelliert 20000562/p24@LTI40054389/abs2/satz3: Mitteilung der beabsichtigten freien Zeit an die Vorgesetzten; ohne genannte Folge.
    @nicht-modelliert 20000562/p24@LTI40054389/abs4: Teilnahme an Fortbildungen ist zu ermöglichen; ohne Bedingung oder Frist. -/
def freieZeitZuGewaehren (am : Datum) (notwendig unaufschiebbar : Wertung) : Wertung :=
  if Datum.lt am fassungStichtag then .offen
  else match notwendig with
    | .ja => unaufschiebbar.nicht
    | _ => .offen

/-- § 24 Abs 3: Eine Benachteiligung wegen der Tätigkeit ist verboten, auch bei Leistungsfeststellung und Laufbahn. `wegenTaetigkeit`: der
Nachteil folgt aus der Tätigkeit. `ja`: verboten; ein anderer Nachteil ist nach diesem Satz nicht beurteilt (`offen`).
    @key 20000562/p24@LTI40054389/abs3/satz1
    @key 20000562/p24@LTI40054389/abs3/satz2 -/
def benachteiligungVerboten (am : Datum) (wegenTaetigkeit : Wertung) : Wertung :=
  if Datum.lt am fassungStichtag then .offen
  else match wegenTaetigkeit with
    | .ja => .ja
    | _ => .offen

/-- § 25 Abs 1: Verschwiegenheit besteht über Bekanntgewordenes, soweit ein schutzwürdiges Interesse es erfordert (Satz 1), und über
Mitteilungen, deren vertrauliche Behandlung gewünscht ist (Satz 2), auch nach dem Ende der Tätigkeit und des Dienstverhältnisses (Satz 3:
`nachEnde` ändert nichts). `ja`: Verschwiegenheit; sonst `offen` (andere Gründe sind möglich).
    @key 20000562/p25@LTI40054390/abs1/satz1
    @key 20000562/p25@LTI40054390/abs1/satz2
    @key 20000562/p25@LTI40054390/abs1/satz3 -/
def verschwiegen (am : Datum) (schutzwuerdigesInteresse vertraulichGewuenscht : Wertung) (_nachEnde : Bool) : Wertung :=
  if Datum.lt am fassungStichtag then .offen
  else match schutzwuerdigesInteresse.oder vertraulichGewuenscht with
    | .ja => .ja
    | _ => .offen

/-- Nach dem Ende der Tätigkeit gilt dasselbe. -/
theorem verschwiegenheit_dauert_fort (am : Datum) (i v : Wertung) : verschwiegen am i v true = verschwiegen am i v false := rfl

/-- § 25 Abs 2: Befangenheit nach § 7 Abs 1 Z 1, 2 und 3 AVG sinngemäß (ohne die Z 4, Berufungsverfahren).
    @key 20000562/p25@LTI40054390/abs2 -/
def befangen (l : AVG.Befangenheit.Lage) : Wertung :=
  Wertung.oder (Wertung.ofBool (AVG.Befangenheit.z1 l || AVG.Befangenheit.z2 l)) (AVG.Befangenheit.z3 l)

/-- Die Lage ohne Berührungspunkt. -/
def musterLage : AVG.Befangenheit.Lage :=
  { selbstBeteiligt := false, angehoerigerBeteiligt := false, vertretenePersonBeteiligt := false, alsBevollmaechtigterBestellt := false,
    wichtigeGruende := .nein, imBerufungsverfahren := false, mitgewirkt := false }

example : befangen musterLage = .nein ∧ befangen { musterLage with selbstBeteiligt := true } = .ja ∧
    befangen { musterLage with alsBevollmaechtigterBestellt := true } = .ja ∧ befangen { musterLage with wichtigeGruende := .offen } = .offen ∧
    befangen { musterLage with imBerufungsverfahren := true, mitgewirkt := true } = .nein := by decide

/-- § 26 Abs 2 und 3: Muss der Landesregierung Auskunft gegeben werden? Keine Pflicht für vertraulich Mitgeteiltes (§ 25 Abs 1 Satz 2) und
für Angelegenheiten bestimmter Lehrpersonen oder Bewerber ohne deren ausdrückliche Zustimmung. Sonst `ja`.
    @key 20000562/p26@LTI40054391/abs2/satz2
    @key 20000562/p26@LTI40054391/abs3/lita
    @key 20000562/p26@LTI40054391/abs3/litb
    @nicht-modelliert 20000562/p26@LTI40054391/abs1: Weisungsfreiheit; Regel ohne Bedingung.
    @nicht-modelliert 20000562/p26@LTI40054391/abs2/satz1: Recht der Landesregierung, sich zu unterrichten; die Pflicht steht in Satz 2.
    @nicht-modelliert 20000562/p26@LTI40054391/abs3/satz1: Einleitung der Ausnahmen. -/
def auskunftPflicht (am : Datum) (vertraulichMitgeteilt einzelperson zustimmung : Wertung) : Wertung :=
  if Datum.lt am fassungStichtag then .offen
  else Wertung.und vertraulichMitgeteilt.nicht (Wertung.oder einzelperson.nicht zustimmung)

/-- Vertraulich Mitgeteiltes ist auch mit Zustimmung nicht zu berichten. -/
theorem vertraulich_nie_auskunft (am : Datum) (e z : Wertung) (h : Datum.lt am fassungStichtag = false) :
    auskunftPflicht am .ja e z = .nein := by
  unfold auskunftPflicht
  simp only [h, Bool.false_eq_true, ite_false]
  cases e <;> cases z <;> rfl

/-- Ohne Zustimmung ist die Bestellung nie zulässig. -/
theorem bestellungOhneZustimmungNie (am : Datum) (h : Datum.lt am fassungStichtag = false) :
    bestellungZulaessig am .nein = .nein := by
  unfold bestellungZulaessig
  simp [h]

example : bestellungZulaessig ⟨2026, 6, 1⟩ .nein = .nein ∧ bestellungZulaessig ⟨2026, 6, 1⟩ .ja = .offen ∧
    bestellungZulaessig ⟨2026, 6, 1⟩ .offen = .offen ∧ bestellungZulaessig ⟨2026, 5, 31⟩ .nein = .offen := by decide
example : freieZeitZuGewaehren ⟨2026, 6, 1⟩ .ja .nein = .ja ∧ freieZeitZuGewaehren ⟨2026, 6, 1⟩ .ja .ja = .nein ∧
    freieZeitZuGewaehren ⟨2026, 6, 1⟩ .ja .offen = .offen ∧ freieZeitZuGewaehren ⟨2026, 6, 1⟩ .nein .nein = .offen ∧
    freieZeitZuGewaehren ⟨2026, 5, 31⟩ .ja .nein = .offen := by decide
example : benachteiligungVerboten ⟨2026, 6, 1⟩ .ja = .ja ∧ benachteiligungVerboten ⟨2026, 6, 1⟩ .nein = .offen ∧
    benachteiligungVerboten ⟨2026, 5, 31⟩ .ja = .offen := by decide
example : verschwiegen ⟨2026, 6, 1⟩ .ja .nein false = .ja ∧ verschwiegen ⟨2026, 6, 1⟩ .nein .ja true = .ja ∧
    verschwiegen ⟨2026, 6, 1⟩ .nein .nein false = .offen ∧ verschwiegen ⟨2026, 5, 31⟩ .ja .ja false = .offen := by decide
example : auskunftPflicht ⟨2026, 6, 1⟩ .nein .nein .nein = .ja ∧ auskunftPflicht ⟨2026, 6, 1⟩ .nein .ja .nein = .nein ∧
    auskunftPflicht ⟨2026, 6, 1⟩ .nein .ja .ja = .ja ∧ auskunftPflicht ⟨2026, 6, 1⟩ .nein .offen .nein = .offen ∧
    auskunftPflicht ⟨2026, 6, 1⟩ .ja .nein .ja = .nein ∧ auskunftPflicht ⟨2026, 5, 31⟩ .ja .nein .ja = .offen := by decide

end AustrianLawLean.TirLDHG.Rechtsstellung
