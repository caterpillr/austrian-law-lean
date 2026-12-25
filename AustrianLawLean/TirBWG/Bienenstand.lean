import AustrianLawLean.Grundlagen.Mindestabstand

/-!
# Tiroler Bienenwirtschaftsgesetz 2019 (TBWG 2019): Mindestabstände zu Nachbargrundstücken und zu anderen Bienenständen (§ 3, § 4)

Fassung: RIS, Landesrecht Tirol, Fassung vom 24. Dezember 2026, CC BY 4.0. Bienenwirtschaftsgesetz 2019, Tiroler – TBWG 2019
(Gesetzesnummer `20000801`, LGBl. Nr. 1/2020, zuletzt geändert durch LGBl. Nr. 79/2025). Dokumentnummern der zitierten
Bestimmungen (Fassung vom 24. Dezember 2026): § 3 `LTI40043517`, § 4 `LTI40053553`, § 14 `LTI40053557`; § 4 in der Fassung LGBl. Nr. 1/2020 `LTI40043518` (RIS, Fassung vom 1. Jänner 2024).

Zitate (wörtlich, Fassung vom 24. Dezember 2026):
* **§ 3 Abs 1:** „Unbeschadet baurechtlicher Bestimmungen müssen Bienenstände so aufgestellt werden, dass zur gegenüberliegenden fremden Grundstücksgrenze ein Mindestabstand a) von sieben Metern auf der Seite der Flugöffnungen in Flugrichtung und b) von vier Metern auf den übrigen Seiten eingehalten wird, es sei denn, dass die Eigentümer des Nachbargrundstücks oder die sonst über das Nachbargrundstück Verfügungsberechtigten einem geringeren Abstand zustimmen.“
* **§ 3 Abs 2:** „Die Mindestabstände nach Abs. 1 reduzieren sich auf der Seite der Flugöffnungen auf vier Meter und entfallen auf den übrigen Seiten gänzlich, wenn a) der Bienenstand außerhalb geschlossener Ortschaften gegenüber unbebauten Nachbargrundstücken aufgestellt wird und Belästigungen der Benutzer der Nachbargrundstücke nicht zu befürchten sind oder b) zwischen dem Bienenstand und allen angrenzenden Nachbargrundstücken ein zumindest zwei Meter hohes, ununterbrochenes Flughindernis … vorhanden ist, … oder c) …“
* **§ 3 Abs 3:** „Gegenüber Nachbargrundstücken, auf denen sich Schulen, Kinderhorte, Kindergärten, sonstige der Betreuung von Kindern dienende Einrichtungen, Krankenanstalten, Kuranstalten, sonstige Einrichtungen des Pflege- und Gesundheitswesens oder öffentlich zugängliche Spielplätze, Spielwiesen, Liegewiesen, Sportplätze, Freizeitplätze, Parkanlagen, Gärten oder Friedhöfe befinden, ist an jeder Seite ein nicht nach Abs. 1 oder 2 unterschreitbarer Mindestabstand von sieben Metern einzuhalten.“
* **§ 4:** „Bienenstände mit mehr als 20 Bienenstöcken müssen zumindest 100 Meter Luftlinie, Bienenstände mit mehr als 40 Bienenstöcken zumindest 200 Meter Luftlinie und Bienenstände mit mehr als 60 Bienenstöcken zumindest 500 Meter Luftlinie von anderen Bienenständen entfernt aufgestellt werden, es sei denn, dass zwischen den beteiligten Bienenhaltern geringere Abstände vereinbart werden.“

* **§ 4 Satz 2:** „Für Zwecke der Anwendung dieser Bestimmung gelten Begattungskästchen nicht als Bienenstöcke.“
* **§ 4 in der Fassung LGBl. Nr. 1/2020:** „Bienenstände mit mehr als 20 Bienenstöcken müssen zumindest 100 Meter Luftlinie, Bienenstände mit mehr als 40 Bienenstöcken zumindest 200 Meter Luftlinie von anderen Bienenständen entfernt aufgestellt werden, es sei denn, dass zwischen den beteiligten Bienenhaltern geringere Abstände vereinbart werden.“
* **§ 14 Abs 2:** „Auf Bienenstände, die im Zeitpunkt des Inkrafttretens dieses Gesetzes rechtmäßig nach dem § 3 des Tiroler Bienenwirtschaftsgesetzes aufgestellt und zum 31. Jänner 2020 im Elektronischen Veterinärregister (VIS) eingetragen sind, findet § 4 bis zu ihrer allfälligen Verlegung oder Erweiterung über 20 bzw. 40 Bienenstöcke keine Anwendung.“
* **§ 14 Abs 6:** „Auf Bienenstände mit 60 oder mehr Bienenstöcken, die im Zeitpunkt des Inkrafttretens des Gesetzes LGBl. Nr. 79/2025 rechtmäßig aufgestellt und im Elektronischen Veterinärregister (VIS) eingetragen sind, ist bis zu ihrer allfälligen Verlegung oder Erweiterung § 4 des Tiroler Bienenwirtschaftsgesetzes 2019 in der Fassung des Gesetzes LGBl. Nr. 1/2020 weiter anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026 im RIS mit den Suchworten ‚Bienenzucht‘ und ‚Bienenstand‘ (Vwgh, Lvwg, Justiz, Vfgh) sowie ‚Bienenwirtschaftsgesetz‘ und ‚TBWG‘ (Entscheidungstexte): zum TBWG 2019 nichts zu §§ 3, 4 oder 14 gefunden (die Entscheidung LVwG Tirol 9. 12. 2019, 2019/41/2276-4, betrifft das Gesetz von 1980). Das Modell stützt sich auf keine Entscheidung.

## Befunde

* **7 m auf der Flugseite, 4 m sonst; mit Reduktion 4 m und auf den übrigen Seiten keine Zahl (`tirol_reduktion`).**
* **Sensible Nachbarn bleiben bei 7 m an jeder Seite (`tirol_sensibel_sieben`):** Weder Zustimmung (Abs 1) noch Reduktion (Abs 2) wirken.
* **In der heutigen Fassung des § 4, ohne Vereinbarung und Übergangsrecht, verlangen mehr Bienenstöcke nie weniger Abstand (`tirol_stand_mono`).**
* **Alte große Stände sind von der 500-m-Stufe ausgenommen (`tirol_altbestand_sechzig`):** Ein 2025 rechtmäßig stehender, eingetragener Stand mit 61 Stöcken braucht nach § 14 Abs 6 nur 200 m, bis er verlegt oder erweitert wird.

**Annahmen (Lesarten):** (1) Die Grenze gilt inklusive (‚mindestens‘). (2) `stoecke` ohne Begattungskästchen (§ 4 Satz 2) und die Stockzahl des Standes, der aufgestellt ist. (3) Ob ein Stand unter § 14 Abs 2 bis 4 oder Abs 6 fällt und ob er seither verlegt oder erweitert wurde, stellt der Aufrufer fest. Bei Abs 2 bis 4 zählt eine Erweiterung ‚über 20 bzw. 40‘ Stöcke (die Wendung wird nicht ausgelegt), Abs 6 nennt keine solche Schwelle. (4) Treffen Abs 2 bis 4 und Abs 6 zusammen, geht die Ausnahme von § 4 vor.

## Geltungsbeginn

§ 3 (`LTI40043517`) rechnet seit 1. Februar 2020, § 4 (`LTI40053553`) seit 22. November 2025. Die Fassung des § 4 davor (`LTI40043518`, LGBl. Nr. 1/2020) ist vom 1. Februar 2020 an mitgerechnet, weil § 14 Abs 6 sie weiter anwendet. Vor dem 1. Februar 2020 ist das Ergebnis `nichtModelliert` (Gesetz LGBl. Nr. 24/1980).

## Nicht modelliert

§ 1, § 2 (Begriffe), § 9 (Zuchtarbeit), § 10, § 11, § 13, § 14 Abs 1 und 7; baurechtliche Bestimmungen, die § 3 Abs 1 unberührt
lässt. Die Bauausführung von Flughindernis und Höhe (§ 3 Abs 2 lit b und c) ist nur als Tatsache erfasst. Wanderung, Pflichten,
Schutzgebiete und Strafen stehen in `TirBWG.Wanderung`, `TirBWG.Zucht` und `TirBWG.Strafen`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 3, 4, 14 Tir. Bienenwirtschaftsgesetz 2019 | `tirol_stand_mono`, `tirol_altbestand_sechzig`

namespace AustrianLawLean.TirBWG.Bienenstand

open AustrianLawLean.Grundlagen.Mindestabstand
open AustrianLawLean.Grundlagen.Wertung

/-! ## Bienenstand zum Nachbargrundstück (§ 3) -/

/-- Festgestellte Tatsachen und die Wertung zu § 3. `flugseite`: Seite der Flugöffnungen in Flugrichtung; `hindernisOderHoehe`:
Abs 2 lit b oder c erfüllt; `ausserorts`: außerhalb geschlossener Ortschaften gegenüber unbebauten Nachbargrundstücken (lit a);
`ungestoert`: ‚Belästigungen … nicht zu befürchten‘. -/
structure Lage where
  sensibel : Bool
  flugseite : Bool
  zustimmung : Bool
  hindernisOderHoehe : Bool
  ausserorts : Bool
  ungestoert : Grundlagen.Wertung.Wertung

/-- Die Folge der Reduktion nach Abs 2. -/
def reduziert (flugseite : Bool) : Abstandsregel :=
  if flugseite then .mindestens 4 else .ohneMindestzahl

/-- Der Grundabstand nach Abs 1. -/
def grundRegel (flugseite : Bool) : Abstandsregel :=
  .mindestens (if flugseite then 7 else 4)

/-- § 3 Abs 1 bis 3. -/
def heimRegel (l : Lage) : Abstandsregel :=
  if l.sensibel then .mindestens 7
  else if l.zustimmung then .ohneMindestzahl
  else if l.hindernisOderHoehe then reduziert l.flugseite
  else if l.ausserorts then
    match l.ungestoert with
    | .ja => reduziert l.flugseite
    | .nein => grundRegel l.flugseite
    | .offen => if l.flugseite then .offenZwischen 4 7 else .offenZwischen 0 4
  else grundRegel l.flugseite

/-- Musterfall: Flugseite, gewöhnlicher Nachbar, keine Ausnahme. -/
def musterLage : Lage := ⟨false, true, false, false, false, .offen⟩

/-- § 3 Abs 1: 7 m auf der Flugseite, 4 m auf den übrigen Seiten. -/
theorem tirol_sieben_vier :
    heimRegel musterLage = .mindestens 7 ∧ heimRegel { musterLage with flugseite := false } = .mindestens 4 := by
  decide

/-- § 3 Abs 2: Mit Flughindernis oder Höhe 4 m auf der Flugseite, auf den übrigen Seiten keine Zahl. -/
theorem tirol_reduktion :
    heimRegel { musterLage with hindernisOderHoehe := true } = .mindestens 4 ∧
    heimRegel { musterLage with flugseite := false, hindernisOderHoehe := true } = .ohneMindestzahl := by
  decide

/-- § 3 Abs 2 lit a: Außerorts hängt die Reduktion an der Wertung; ein Flughindernis macht sie entbehrlich. -/
theorem tirol_aussenorts :
    heimRegel { musterLage with ausserorts := true, ungestoert := .ja } = .mindestens 4 ∧
    heimRegel { musterLage with ausserorts := true, ungestoert := .nein } = .mindestens 7 ∧
    heimRegel { musterLage with ausserorts := true } = .offenZwischen 4 7 ∧
    genuegt (heimRegel { musterLage with ausserorts := true }) 3 = some false ∧
    heimRegel { musterLage with ausserorts := true, hindernisOderHoehe := true } = .mindestens 4 := by
  decide

/-- § 3 Abs 3: Sensible Nachbarn: 7 m, was immer sonst vorliegt. -/
theorem tirol_sensibel_sieben (l : Lage) (h : l.sensibel = true) : heimRegel l = .mindestens 7 := by
  simp [heimRegel, h]

/-- Anwendung. -/
example : heimRegel ⟨true, false, true, true, true, .ja⟩ = .mindestens 7 := tirol_sensibel_sieben _ rfl

/-! ## Abstand zwischen Bienenständen (§ 4, § 14 Abs 2 bis 4 und 6) -/

/-- Übergangsrechtliche Stellung eines Standes. -/
inductive Stellung where
  /-- Kein Übergangsrecht, oder seither verlegt oder erweitert. -/
  | keine
  /-- § 14 Abs 2 bis 4: eingetragener Bestandsstand von 2020, nicht verlegt und nicht erweitert. -/
  | bestand2020
  /-- § 14 Abs 6: 60 oder mehr Stöcke, beim Inkrafttreten von LGBl. Nr. 79/2025 rechtmäßig aufgestellt und eingetragen, seither
  nicht verlegt oder erweitert. -/
  | bestand2025
  deriving DecidableEq

/-- § 4 in der heutigen Fassung; `stoecke` ohne Begattungskästchen. -/
def standRegelNeu (stoecke : Nat) (vereinbart : Bool) : Abstandsregel :=
  if stoecke ≤ 20 then .giltNicht
  else if vereinbart then .ohneMindestzahl
  else .mindestens (if 60 < stoecke then 500 else if 40 < stoecke then 200 else 100)

/-- § 4 in der Fassung LGBl. Nr. 1/2020: ohne die Stufe über 60 Stöcke. -/
def standRegelAlt (stoecke : Nat) (vereinbart : Bool) : Abstandsregel :=
  if stoecke ≤ 20 then .giltNicht
  else if vereinbart then .ohneMindestzahl
  else .mindestens (if 40 < stoecke then 200 else 100)

/-- § 4 mit § 14 Abs 2 bis 4 und 6. -/
def standRegel (s : Stellung) (stoecke : Nat) (vereinbart : Bool) : Abstandsregel :=
  match s with
  | .keine => standRegelNeu stoecke vereinbart
  | .bestand2020 => .giltNicht
  | .bestand2025 => if 60 ≤ stoecke then standRegelAlt stoecke vereinbart else standRegelNeu stoecke vereinbart

/-- § 4: die Stufen mit ihren Grenzen; bis 20 Stöcke gilt die Regel nicht. -/
theorem tirol_stand_stufen :
    standRegel .keine 20 false = .giltNicht ∧ standRegel .keine 21 false = .mindestens 100 ∧
    standRegel .keine 40 false = .mindestens 100 ∧ standRegel .keine 41 false = .mindestens 200 ∧
    standRegel .keine 60 false = .mindestens 200 ∧ standRegel .keine 61 false = .mindestens 500 ∧
    standRegel .keine 61 true = .ohneMindestzahl := by
  decide

/-- § 4: Wer mehr Stöcke hat, braucht nie weniger Abstand. -/
theorem tirol_stand_mono (a b m n : Nat) (h : a ≤ b)
    (ha : standRegelNeu a false = .mindestens m) (hb : standRegelNeu b false = .mindestens n) : m ≤ n := by
  unfold standRegelNeu at ha hb
  split at ha
  · cases ha
  split at hb
  · cases hb
  simp only [Bool.false_eq_true, ite_false] at ha hb
  injection ha with ha
  injection hb with hb
  subst ha hb
  repeat' split
  all_goals omega

/-- Anwendung: von 100 m (30 Stöcke) auf 500 m (70 Stöcke). -/
example : (100 : Nat) ≤ 500 := tirol_stand_mono 30 70 100 500 (by decide) (by decide) (by decide)

/-- § 14 Abs 6 und Abs 2 bis 4: Der 2025 bestehende Stand mit 61 Stöcken braucht 200 statt 500 m, der Bestandsstand von 2020 fällt
nicht unter § 4. Bei 59 Stöcken ergeben beide Fassungen 200 m. -/
theorem tirol_altbestand_sechzig :
    standRegel .bestand2025 61 false = .mindestens 200 ∧ standRegel .bestand2025 60 false = .mindestens 200 ∧
    standRegel .bestand2025 59 false = .mindestens 200 ∧ standRegel .bestand2020 61 false = .giltNicht := by
  decide

/-! ## Stichtag -/

/-- Beginn der gelesenen Fassung von § 3 und Inkrafttreten des Gesetzes. -/
def fassungSection3 : Grundlagen.Datum := ⟨2020, 2, 1⟩

/-- Beginn der heutigen Fassung von § 4. -/
def fassungSection4 : Grundlagen.Datum := ⟨2025, 11, 22⟩

/-- § 3 am Stichtag. -/
def heimRegelAm (stichtag : Grundlagen.Datum) (l : Lage) : Abstandsregel :=
  if Grundlagen.Datum.lt stichtag fassungSection3 then .nichtModelliert else heimRegel l

/-- § 4 am Stichtag: bis 21. November 2025 die Fassung 2020 (mit der Ausnahme des § 14 Abs 2 bis 4). -/
def standRegelAm (stichtag : Grundlagen.Datum) (s : Stellung) (stoecke : Nat) (vereinbart : Bool) : Abstandsregel :=
  if Grundlagen.Datum.lt stichtag fassungSection3 then .nichtModelliert
  else if Grundlagen.Datum.lt stichtag fassungSection4 then
    (if s = .bestand2020 then .giltNicht else standRegelAlt stoecke vereinbart)
  else standRegel s stoecke vereinbart

/-- Grenztage: Inkrafttreten und die neue 500-m-Stufe. -/
theorem tirol_stichtag :
    heimRegelAm ⟨2020, 1, 31⟩ musterLage = .nichtModelliert ∧ heimRegelAm ⟨2020, 2, 1⟩ musterLage = .mindestens 7 ∧
    standRegelAm ⟨2020, 1, 31⟩ .keine 61 false = .nichtModelliert ∧
    standRegelAm ⟨2020, 2, 1⟩ .keine 61 false = .mindestens 200 ∧
    standRegelAm ⟨2025, 11, 21⟩ .keine 61 false = .mindestens 200 ∧
    standRegelAm ⟨2025, 11, 22⟩ .keine 61 false = .mindestens 500 := by
  decide

end AustrianLawLean.TirBWG.Bienenstand
