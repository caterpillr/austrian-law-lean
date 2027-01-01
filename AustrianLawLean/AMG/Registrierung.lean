import AustrianLawLean.AMG.Antrag

/-!
# Homöopathische Arzneispezialitäten: keine Zulassung, aber Registrierung (§§ 11, 11a AMG)

Fassung: RIS, Arzneimittelgesetz (AMG, Gesetzesnummer `10010441`), geltende Fassung am 1. Jänner 2027, CC BY 4.0. § 11 (`NOR40256803`).

* **Befreit von der Zulassung:** wenn sie „zur äußerlichen oder oralen Anwendung bestimmt sind“, keine bestimmte therapeutische Indikation tragen und „nur in Verdünnungen abgegeben werden, die die Unbedenklichkeit der Arzneispezialität garantieren“ (§ 11 Abs 1).
* **Höchstmaß:** „Vor allem darf die Arzneispezialität nicht mehr als einen Teil pro Zehntausend der Urtinktur enthalten, oder nicht mehr als ein Hundertstel der gegebenenfalls in der Allopathie verwendeten kleinsten Dosis derjenigen Wirkstoffe, bei deren Anwesenheit in einem allopathischen Arzneimittel Letzteres rezeptpflichtig wird.“
* **Dafür Registrierung:** Abgeben darf man sie nur, wenn sie angemeldet und registriert sind (Abs 2).
* **Ausgenommen (Abs 5):** Chargenfreigabe, Spülflüssigkeiten, radioaktive und rezeptpflichtige Spezialitäten.
* **Seit wann:** § 11 in dieser Fassung seit 1. Jänner 2024.

## Rechtsprechung

Gesucht über die Norm `AMG §11` bei OGH und VwGH (1. Jänner 2027). Die Treffer im RIS betreffen zum Teil § 11 in früheren Fassungen (damals Zulassung); nichts daraus ist hier übernommen.

## Spannungen

### Zwei Höchstmaße mit „oder“ in § 11 Abs 1 Z 3

* **Art:** Wortlaut.
* **Wortlaut:** „nicht mehr als einen Teil pro Zehntausend der Urtinktur enthalten, oder nicht mehr als ein Hundertstel der gegebenenfalls in der Allopathie verwendeten kleinsten Dosis“. Das kann heißen, dass beide Grenzen gelten, oder dass eine genügt.
* **Rechtsprechung:** Keine gefunden.
* **Modell:** `grenzenEingehalten` ergibt `ja`, wenn beide Grenzen eingehalten sind, `nein`, wenn beide überschritten sind, sonst `offen`.

## Annahmen

* **Einheit:** Anteile der Urtinktur und der Dosis stehen in Millionsteln (ein Zehntausendstel sind 100, ein Hundertstel 10 000).

## Nicht modelliert

* @nicht-modelliert p11/abs2/satz3: Auflagen, wenn sie erforderlich sind; ob sie erforderlich sind, ist eine Wertung der Behörde.
* @nicht-modelliert p11/abs2/satz4: Nachträgliche Auflagen, Erlaubnis ohne weitere Merkmale.
* @nicht-modelliert p11/abs3: Liste der Unterlagen zur Anmeldung (Z 1 bis 8) und Antrag für eine Serie; Inhalt ohne eigene Rechtsfolge, Vollständigkeit geht als Eingabe in `ablehnungNachAbs4` ein.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 11 AMG: Befreiung homöopathischer Spezialitäten, Verdünnungsgrenzen, Registrierungspflicht, Ablehnung | `amg_verduennung_grenzen`, `amg_homoeopathisch_braucht_registrierung`, `amg_ausnahmen_abs5`

namespace AustrianLawLean.AMG.Registrierung

open Grundlagen.Wertung Grundlagen.Wertung.Wertung

/-- Ob in der Allopathie ein rezeptpflichtiger Wirkstoff mit einer kleinsten Dosis betroffen ist. -/
inductive Allopathie where
  /-- Kein Wirkstoff, dessen Anwesenheit ein allopathisches Arzneimittel rezeptpflichtig macht. -/
  | keinRezeptpflichtigerStoff
  /-- Anteil der enthaltenen Menge an der kleinsten allopathischen Dosis in Millionsteln. -/
  | rezeptpflichtigerStoff (anteilDosisPpm : Nat)
  deriving DecidableEq, Repr

/-- § 11 Abs 1 Z 3 Satz 2: Sind die Höchstmaße eingehalten? `urtinkturPpm`: Anteil der Urtinktur in Millionsteln.
    * @key p11/abs1/z3/satz2 -/
def grenzenEingehalten (urtinkturPpm : Nat) : Allopathie → Wertung
  | .keinRezeptpflichtigerStoff => ofBool (decide (urtinkturPpm ≤ 100))
  | .rezeptpflichtigerStoff d =>
    if decide (urtinkturPpm ≤ 100) && decide (d ≤ 10000) then .ja
    else if !decide (urtinkturPpm ≤ 100) && !decide (d ≤ 10000) then .nein
    else .offen

/-- **Verdünnung:** Genau an den Grenzen ist sie eingehalten, knapp darüber nicht; nur eine überschrittene Grenze lässt es offen. -/
theorem amg_verduennung_grenzen :
    grenzenEingehalten 100 .keinRezeptpflichtigerStoff = .ja ∧ grenzenEingehalten 101 .keinRezeptpflichtigerStoff = .nein ∧
    grenzenEingehalten 100 (.rezeptpflichtigerStoff 10000) = .ja ∧ grenzenEingehalten 101 (.rezeptpflichtigerStoff 10001) = .nein ∧
    grenzenEingehalten 101 (.rezeptpflichtigerStoff 10000) = .offen ∧ grenzenEingehalten 100 (.rezeptpflichtigerStoff 10001) = .offen := by
  decide

/-- Merkmale einer homöopathischen Spezialität. -/
structure Homoeopathikum where
  /-- Zur äußerlichen oder oralen Anwendung bestimmt (Z 1). -/
  aeusserlichOderOral : Bool
  /-- Keine bestimmte therapeutische Indikation im Namen, der Kennzeichnung oder der Gebrauchsinformation (Z 2). -/
  ohneIndikation : Bool
  /-- Nur in Verdünnungen, die die Unbedenklichkeit garantieren (Z 3 Satz 1). -/
  unbedenklicheVerduennung : Wertung
  /-- Anteil der Urtinktur in Millionsteln. -/
  urtinkturPpm : Nat
  /-- Rezeptpflichtiger Wirkstoff der Allopathie. -/
  allopathie : Allopathie
  /-- Arzneispezialität nach § 26 (Chargenfreigabe, Abs 5 Z 1). -/
  chargenfreigabe : Bool
  /-- Sterile, pyrogenfreie Spülflüssigkeit (Abs 5 Z 2). -/
  spuelfluessigkeit : Bool
  /-- Radioaktiv (Abs 5 Z 3). -/
  radioaktiv : Bool
  /-- Rezeptpflichtig nach Rezeptpflichtgesetz oder Suchtgiftrecht (Abs 5 Z 4). -/
  rezeptpflichtig : Bool

/-- § 11 Abs 5: Für diese vier Gruppen gilt die Befreiung nicht.
    * @key p11/abs5/satz1
    * @key p11/abs5/z1
    * @key p11/abs5/z2
    * @key p11/abs5/z3
    * @key p11/abs5/z4 -/
def ausgeschlossen (h : Homoeopathikum) : Bool := h.chargenfreigabe || h.spuelfluessigkeit || h.radioaktiv || h.rezeptpflichtig

/-- § 11 Abs 1: Ist die Spezialität von der Zulassungspflicht befreit?
    * @key p11/abs1/satz1
    * @key p11/abs1/z1
    * @key p11/abs1/z2
    * @key p11/abs1/z3/satz1 -/
def befreitVonZulassung (h : Homoeopathikum) : Wertung :=
  if ausgeschlossen h then .nein
  else und (ofBool (h.aeusserlichOderOral && h.ohneIndikation)) (und h.unbedenklicheVerduennung (grenzenEingehalten h.urtinkturPpm h.allopathie))

/-- § 11 Abs 2: Darf die befreite Spezialität im Inland abgegeben werden? Nur registriert. `offen`, wenn die Befreiung selbst offen ist; ist sie nicht befreit, sagt Abs 2 nichts.
    * @key p11/abs2/satz1
    * @key p11/abs2/satz2 -/
def abgabeErlaubt (h : Homoeopathikum) (registriert : Bool) : Wertung :=
  match befreitVonZulassung h with
  | .ja => ofBool registriert
  | .nein => .offen
  | .offen => .offen

/-- Ein Beispiel einer befreiten Spezialität: äußerlich, ohne Indikation, Verdünnung 1 zu 10 000. -/
def muster : Homoeopathikum := ⟨true, true, .ja, 100, .keinRezeptpflichtigerStoff, false, false, false, false⟩

/-- **Nur registriert:** Auch das befreite Mittel darf ohne Registrierung nicht abgegeben werden. -/
theorem amg_homoeopathisch_braucht_registrierung : abgabeErlaubt muster false = .nein ∧ abgabeErlaubt muster true = .ja := by decide

/-- **Ausnahmen des Abs 5:** Jede der vier Gruppen nimmt die Befreiung weg. -/
theorem amg_ausnahmen_abs5 :
    befreitVonZulassung muster = .ja ∧ befreitVonZulassung { muster with chargenfreigabe := true } = .nein ∧
    befreitVonZulassung { muster with spuelfluessigkeit := true } = .nein ∧ befreitVonZulassung { muster with radioaktiv := true } = .nein ∧
    befreitVonZulassung { muster with rezeptpflichtig := true } = .nein ∧ befreitVonZulassung { muster with aeusserlichOderOral := false } = .nein ∧
    befreitVonZulassung { muster with ohneIndikation := false } = .nein ∧ befreitVonZulassung { muster with unbedenklicheVerduennung := .offen } = .offen ∧
    befreitVonZulassung { muster with urtinkturPpm := 101 } = .nein ∧ abgabeErlaubt { muster with aeusserlichOderOral := false } true = .offen ∧
    abgabeErlaubt { muster with unbedenklicheVerduennung := .offen } true = .offen := by
  decide

/-- § 11 Abs 4: Ist die Registrierung nach diesem Absatz abzulehnen? Wenn Abs 1 nicht erfüllt ist oder die Unterlagen unvollständig oder fehlerhaft sind. `nein` heißt: nicht nach Abs 4.
    * @key p11/abs4 -/
def ablehnungNachAbs4 (entsprichtAbs1 unterlagenVollstaendig unterlagenFehlerfrei : Wertung) : Wertung :=
  oder entsprichtAbs1.nicht (oder unterlagenVollstaendig.nicht unterlagenFehlerfrei.nicht)

/-- Die Ablehnung. -/
theorem amg_registrierung_ablehnung_beispiele :
    ablehnungNachAbs4 .ja .ja .ja = .nein ∧ ablehnungNachAbs4 .nein .ja .ja = .ja ∧ ablehnungNachAbs4 .ja .nein .ja = .ja ∧ ablehnungNachAbs4 .ja .ja .nein = .ja ∧
    ablehnungNachAbs4 .ja .offen .ja = .offen := by
  decide

end AustrianLawLean.AMG.Registrierung
