import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Radarblocker und Laserblocker (§ 98a KFG)

Fassung: RIS, Kraftfahrgesetz 1967 (Gesetzesnummer `10011384`), geltende Fassung am 28. Dezember 2026. § 98a (`NOR40227852`).

* **Verboten:** Geräte, die Radar- oder Lasermessungen stören können, dürfen weder am Auto montiert noch im Auto mitgeführt werden. Ob das Gerät eingeschaltet war, ist egal.
* **Wer haftet:** der Lenker und der Zulassungsbesitzer. Der Zulassungsbesitzer haftet nicht, wenn der Lenker das Gerät ohne sein Wissen montiert oder mitgeführt hat.
* **Weiterfahrt:** Die Polizei darf sie verhindern, bis das Gerät ausgebaut ist.
* **Seit wann:** Die Fassung gilt seit 16. Dezember 2020. Seither gilt das Verbot auch für einzelne Teile solcher Geräte. Für frühere Tage gibt das Modell `none`.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze): VwGH `KFG 1967 §98a` 27 Treffer, alle gelesen.

* **VwGH Ra 2019/02/0069, 17. 6. 2019:** Es reicht, dass das Gerät eine Messung stören kann. Benützt werden muss es nicht.
* **VwGH Ra 2020/02/0063, 13. 10. 2020:** Das Gerät muss mit allen nötigen Teilen vorhanden und in diesem Moment geeignet sein. Das erging zur Fassung vor dem 16. Dezember 2020, die einzelne Teile nicht nannte.
* **VwGH Ra 2020/02/0259, 21. 3. 2022:** Bleibt unklar, ob Teile gefehlt haben, darf nicht gestraft werden (alte Fassung).
* **VwGH Ra 2020/02/0028, 21. 7. 2020:** Die Polizei darf verlangen, dass der Lenker die Motorhaube öffnet.
* **VwGH Ra 2020/02/0064, 21. 4. 2021** (`ECLI:AT:VWGH:2021:RA2020020064.L02`): Bestraft werden kann jeder, der ein solches Gerät einbaut, auch in ein fremdes Auto (`.L09`).
* **VwGH Ra 2025/02/0176, 10. 11. 2025:** Eine misslungene Messung darf als Hinweis auf die Eignung des Geräts gewertet werden.

## Zweifel

* **Nur ein Teil gefunden:** Nach Abs 4 genügt ein Teil eines solchen Geräts. Ob das auch für Teile gilt, die ebenso gut zu einem erlaubten Gerät passen, etwa zu einer Einparkhilfe, ist nicht entschieden. Ergebnis `offen`.

## Nicht modelliert

* Verfall des Geräts und Strafe (§ 134 Abs 1 und 8): `KFG.Strafrahmen`.
* Warn-Apps am Handy: Sie stören keine Messung. Ob sie sonst erlaubt sind, ist nicht geprüft.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 98a KFG: Radarblocker und Laserblocker montieren oder mitführen, Haftung von Lenker und Zulassungsbesitzer, Weiterfahrt | `radarblocker_auch_ausgeschaltet_verboten`, `radarblocker_ohne_wissen_des_halters`, `radarblocker_einzelteile`

namespace AustrianLawLean.KFG.Radarblocker

open AustrianLawLean.Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)

/-- Ab diesem Tag gilt die modellierte Fassung. -/
def inKraft : Datum := ⟨2020, 12, 16⟩

/-- Was am oder im Auto gefunden wird. -/
inductive Fund where
  /-- Vollständiges Gerät. `geeignet`: Es kann eine Messung stören. `eingeschaltet` steht nur da, um zu zeigen, dass es nicht darauf ankommt. -/
  | geraet (geeignet eingeschaltet : Bool)
  /-- Einzelnes Teil. `nurFuerBlocker`: Es gehört eindeutig zu einem Radar- oder Laserblocker. -/
  | teil (nurFuerBlocker : Bool)
  | nichts
  deriving DecidableEq, Repr

/-- § 98a Abs 1 und 4: Ist das verboten? Montiert oder bloß mitgeführt macht keinen Unterschied.
    * @key 10011384/p98a/abs1
    * @key 10011384/p98a/abs4 -/
def verboten (f : Fund) (t : Datum) : Option Wertung :=
  if Datum.lt t inKraft then none else some <| match f with
    | .geraet geeignet _ => Wertung.ofBool geeignet
    | .teil nurFuerBlocker => if nurFuerBlocker then .ja else .offen
    | .nichts => .nein

/-- § 98a Abs 2: Haftet auch der Zulassungsbesitzer? `lenkerHeimlich`: Der Lenker hat das Gerät ohne Wissen des Zulassungsbesitzers montiert oder mitgeführt. Der Lenker haftet immer, wenn `verboten` zutrifft.
    * @key 10011384/p98a/abs2 -/
def zulassungsbesitzerHaftet (f : Fund) (lenkerHeimlich : Bool) (t : Datum) : Option Wertung := (verboten f t).map fun v => if lenkerHeimlich then .nein else v

/-- § 98a Abs 3: Darf die Polizei die Weiterfahrt verhindern? Nur solange das Gerät nicht ausgebaut ist.
    * @key 10011384/p98a/abs3 -/
def weiterfahrtVerhindern (f : Fund) (ausgebaut : Bool) (t : Datum) : Option Wertung := (verboten f t).map fun v => if ausgebaut then .nein else v

/-! ### Sätze -/

/-- **Auch ausgeschaltet verboten:** Es zählt nur, ob das Gerät stören kann. -/
theorem radarblocker_auch_ausgeschaltet_verboten :
    verboten (.geraet true false) ⟨2026, 12, 28⟩ = some .ja ∧ verboten (.geraet true true) ⟨2026, 12, 28⟩ = some .ja ∧ verboten (.geraet false true) ⟨2026, 12, 28⟩ = some .nein ∧ verboten .nichts ⟨2026, 12, 28⟩ = some .nein := by decide

/-- **Zulassungsbesitzer:** haftet mit, außer der Lenker hat es heimlich getan. -/
theorem radarblocker_ohne_wissen_des_halters :
    zulassungsbesitzerHaftet (.geraet true true) false ⟨2026, 12, 28⟩ = some .ja ∧ zulassungsbesitzerHaftet (.geraet true true) true ⟨2026, 12, 28⟩ = some .nein ∧ zulassungsbesitzerHaftet .nichts false ⟨2026, 12, 28⟩ = some .nein := by decide

/-- **Einzelteile:** seit 16. Dezember 2020 verboten. Passt ein Teil auch zu etwas Erlaubtem, ist es offen. -/
theorem radarblocker_einzelteile :
    verboten (.teil true) ⟨2020, 12, 15⟩ = none ∧ verboten (.teil true) ⟨2020, 12, 16⟩ = some .ja ∧ verboten (.teil false) ⟨2026, 12, 28⟩ = some .offen := by decide

/-- **Weiterfahrt:** erst nach dem Ausbau. -/
theorem radarblocker_weiterfahrt_nach_ausbau :
    weiterfahrtVerhindern (.geraet true false) false ⟨2026, 12, 28⟩ = some .ja ∧ weiterfahrtVerhindern (.geraet true false) true ⟨2026, 12, 28⟩ = some .nein ∧ weiterfahrtVerhindern (.teil false) false ⟨2026, 12, 28⟩ = some .offen := by decide

end AustrianLawLean.KFG.Radarblocker
