/-!
# Bezugsberechtigung (§ 4 Sozialhilfe-Grundsatzgesetz)

**Fassung bis 29. Dezember 2026:** Das Modul rechnet das Grundsatzgesetz vor BGBl. I Nr. 148/2026; darauf beruht das Landesrecht, das bis
zum Ausführungsgesetz des Landes weiter gilt. Die neue Fassung (ab 30. Dezember 2026, Frist für die Länder zwölf Monate) steht in
`SHGG.Bezug2027`.

Fassung: RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. Sozialhilfe-Grundsatzgesetz (Gesetzesnummer
20010649) § 4 (`NOR40214603`).

Zitate:
* **§ 4 Abs 1 Satz 1 SHG-G:** „Leistungen der Sozialhilfe sind unbeschadet zwingender völkerrechtlicher
  oder unionsrechtlicher Verpflichtungen ausschließlich österreichischen Staatsbürgern und
  Asylberechtigten, im Übrigen nur dauerhaft niedergelassenen Fremden zu gewähren, die sich seit
  mindestens fünf Jahren dauerhaft tatsächlich und rechtmäßig im Bundesgebiet aufhalten.“
* **§ 4 Abs 1 Satz 2 SHG-G** (gekürzt): „Vor Ablauf dieser Frist sind aufenthaltsberechtigte […]
  Bürger und Drittstaatsangehörige österreichischen Staatsbürgern nur insoweit gleichzustellen, als eine
  Gewährung von Leistungen der Sozialhilfe aufgrund völkerrechtlicher oder unionsrechtlicher Vorschriften
  zwingend geboten ist und dies im Einzelfall nach Anhörung der zuständigen Fremdenbehörde (§ 3 NAG)
  festgestellt wurde.“
* **§ 4 Abs 1 Satz 3 SHG-G:** „Subsidiär Schutzberechtigten sind ausschließlich Kernleistungen der
  Sozialhilfe zu gewähren, die das Niveau der Grundversorgung (BGBl. I Nr. 80/2004) nicht übersteigen.“
* **§ 4 Abs 2 SHG-G:** „Von Leistungen der Sozialhilfe auszuschließen sind 1. Personen ohne tatsächlichen
  Aufenthalt im Bundesgebiet; 2. Asylwerber; 3. ausreisepflichtige Fremde; 4. Personen, die wegen einer
  oder mehrerer mit Vorsatz begangener gerichtlich strafbarer Handlungen zu einer unbedingten
  Freiheitsstrafe von zumindest sechs Monaten verurteilt wurden, für den Zeitraum der Verbüßung ihrer
  Strafhaft in einer Anstalt (§ 8 StVG).“
* **§ 4 Abs 3 SHG-G:** „Die Landesgesetzgebung kann ergänzende Regelungen über einen temporären oder
  dauerhaften Ausschluss von der Bezugsberechtigung treffen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "Sozialhilfe-GrundsatzG §5" --gericht Vfgh` (so heißt die Norm im RIS; mit
„SH-GG“, „SHG-G“ und dem ausgeschriebenen Titel gab es 0 Treffer, weshalb diese Datei zuerst „keine
Rechtsprechung“ angab). Die Aufhebung einzelner Teile des § 5 (Anmerkung im Gesetz: BGBl. I
Nr. 108/2019) beruht auf VfGH G 164/2019 u. a. (`ECLI:AT:VFGH:2019:G164.2019`). Für § 4 sagt der Rechtssatz: abgewiesen wurde der Antrag unter anderem gegen „§4 Abs1 und Abs2 Z3“ SH-GG. § 4 Abs 1 und Abs 2 Z 3 (ausreisepflichtige Fremde) wurden also nicht aufgehoben. Zu den übrigen Ziffern des Abs 2 nimmt der Rechtssatz nur bei der Zulässigkeit Stellung (»Keine Erforderlichkeit der Mitanfechtung des
§4 Abs2 Z1, Z2 und Z4 SH-GG«).

## Befunde

* **Der Ausschluss geht vor (`ausschluss_geht_vor`):** Wer keinen tatsächlichen Aufenthalt im
  Bundesgebiet hat, bekommt nach dem Grundsatzgesetz nie Sozialhilfe, gleich welchen Status die Person
  hat.
* **Fünf Jahre (`fuenf_jahre_grenze`):** Ein dauerhaft niedergelassener Fremder ohne unionsrechtliches
  Gebot ist mit vier Jahren Aufenthalt nicht, mit fünf Jahren aber berechtigt; der Aufenthalt mehrerer
  Jahre wirkt nie zum Nachteil (`mehr_jahre_nie_schlechter`).
* **Subsidiär Schutzberechtigte:** Das Grundsatzgesetz erlaubt nur Kernleistungen auf Niveau der
  Grundversorgung (`subsidiaer_nur_kernleistungen`). Einzelne Länder gehen darüber hinaus und
  schließen die Gruppe ganz aus (Wien: § 5 Abs 3 Z 2 WMG, Oberösterreich: § 5 Abs 5 Z 5 Oö. SOHAG).

**Annahmen:** (1) Ob die Person „dauerhaft niedergelassen“ ist und ob ein unionsrechtliches Gebot im
Einzelfall festgestellt wurde, sind Parameter. (2) `Status.fremder` meint Fremde, die weder
Asylberechtigte noch subsidiär Schutzberechtigte, Asylwerber oder Ausreisepflichtige sind.

## Nicht modelliert

* Zwingende völkerrechtliche und unionsrechtliche Gleichstellung im Einzelnen (Unionsbürger,
  Familienangehörige, Daueraufenthalt); nur als Parameter `unionsrechtlichGeboten`.
* Ergänzende Ausschlüsse der Länder (Abs 3), Höhe der Kernleistungen für subsidiär Schutzberechtigte
  (Grundversorgung nach BGBl. I Nr. 80/2004), Begriff „dauerhaft niedergelassen“ und die Berechnung der
  Fünfjahresfrist (tagesgenau).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 4 SH-GG (Bezugsberechtigung, Ausschlüsse) | `ausschluss_geht_vor`, `fuenf_jahre_grenze`, `mehr_jahre_nie_schlechter`

namespace AustrianLawLean.SHGG.Bezugsberechtigung

/-- Rechtlicher Status der Person, die Sozialhilfe beantragt (§ 4 Abs 1 und 2 SHG-G). -/
inductive Status where
  /-- Österreichische Staatsbürgerin oder österreichischer Staatsbürger (§ 4 Abs 1 Satz 1). -/
  | oesterreicher
  /-- Asylberechtigte (§ 4 Abs 1 Satz 1). -/
  | asylberechtigter
  /-- Fremde im Übrigen: `niedergelassen` heißt dauerhaft niedergelassen, `jahre` die Jahre
      rechtmäßigen Aufenthalts, `unionsrechtlichGeboten`: Gleichstellung ist zwingend geboten und im
      Einzelfall festgestellt (§ 4 Abs 1 Satz 2). -/
  | fremder (niedergelassen : Bool) (jahre : Nat) (unionsrechtlichGeboten : Bool)
  /-- Subsidiär Schutzberechtigte (§ 4 Abs 1 Satz 3). -/
  | subsidiaerSchutzberechtigter
  /-- Asylwerber (§ 4 Abs 2 Z 2). -/
  | asylwerber
  /-- Ausreisepflichtige Fremde (§ 4 Abs 2 Z 3). -/
  | ausreisepflichtig
  deriving DecidableEq, Repr

/-- Die Lage der Person. -/
structure Lage where
  /-- Rechtlicher Status. -/
  status : Status
  /-- § 4 Abs 2 Z 1: tatsächlicher Aufenthalt im Bundesgebiet. -/
  aufenthaltImBundesgebiet : Bool := true
  /-- § 4 Abs 2 Z 4: Verbüßung einer unbedingten Freiheitsstrafe von zumindest sechs Monaten (wegen
      Vorsatztaten) in einer Anstalt. -/
  strafhaft : Bool := false
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung nach § 4 SHG-G. -/
inductive Ergebnis where
  /-- Zu den Bezugsberechtigten nach Abs 1 Satz 1 oder 2 gehörig und nicht ausgeschlossen. -/
  | berechtigt
  /-- Subsidiär Schutzberechtigte: nur Kernleistungen auf Niveau der Grundversorgung (Abs 1 Satz 3). -/
  | nurKernleistungen
  /-- Nicht Bezugsberechtigte nach Abs 1 (etwa Fremde vor Ablauf der fünf Jahre ohne unionsrechtliches
      Gebot). -/
  | nichtBerechtigt
  /-- Zwingend ausgeschlossen nach Abs 2 Z 1 bis 4. -/
  | ausgeschlossen
  deriving DecidableEq, Repr

/-- § 4 Abs 2: zwingende Ausschlussgründe. -/
def ausgeschlossen (l : Lage) : Bool :=
  !l.aufenthaltImBundesgebiet || l.strafhaft || l.status == .asylwerber || l.status == .ausreisepflichtig

/-- § 4 Abs 1 und 2 SHG-G: Prüfung der Bezugsberechtigung. Der Ausschluss nach Abs 2 geht vor. -/
def pruefen (l : Lage) : Ergebnis :=
  if ausgeschlossen l then .ausgeschlossen
  else match l.status with
    | .oesterreicher => .berechtigt
    | .asylberechtigter => .berechtigt
    | .fremder niedergelassen jahre union =>
        if (niedergelassen && decide (5 ≤ jahre)) || union then .berechtigt else .nichtBerechtigt
    | .subsidiaerSchutzberechtigter => .nurKernleistungen
    | .asylwerber => .ausgeschlossen
    | .ausreisepflichtig => .ausgeschlossen

/-- Beispiele: jeder Ausgang kommt vor. -/
example :
    pruefen { status := .oesterreicher } = .berechtigt ∧
    pruefen { status := .asylberechtigter } = .berechtigt ∧
    pruefen { status := .fremder true 5 false } = .berechtigt ∧
    pruefen { status := .fremder true 4 false } = .nichtBerechtigt ∧
    pruefen { status := .fremder false 8 false } = .nichtBerechtigt ∧
    pruefen { status := .fremder true 2 true } = .berechtigt ∧
    pruefen { status := .subsidiaerSchutzberechtigter } = .nurKernleistungen ∧
    pruefen { status := .asylwerber } = .ausgeschlossen ∧
    pruefen { status := .oesterreicher, strafhaft := true } = .ausgeschlossen := by
  decide

/-- Befund: Ohne tatsächlichen Aufenthalt im Bundesgebiet gibt es nie Sozialhilfe (§ 4 Abs 2 Z 1),
    gleich welcher Status. -/
theorem ausschluss_geht_vor (s : Status) (strafhaft : Bool) :
    pruefen { status := s, aufenthaltImBundesgebiet := false, strafhaft := strafhaft } = .ausgeschlossen := by
  simp [pruefen, ausgeschlossen]

/-- Befund: Die Fünfjahresgrenze (§ 4 Abs 1 Satz 1): mit vier Jahren nicht, mit fünf Jahren berechtigt
    (dauerhaft niedergelassen, kein unionsrechtliches Gebot). -/
theorem fuenf_jahre_grenze :
    pruefen { status := .fremder true 4 false } = .nichtBerechtigt ∧
    pruefen { status := .fremder true 5 false } = .berechtigt := by
  decide

/-- Befund: Mehr Jahre rechtmäßigen Aufenthalts schaden nie: Ist ein dauerhaft niedergelassener Fremder
    mit `j` Jahren berechtigt, dann auch mit `j'` ≥ `j` Jahren. -/
theorem mehr_jahre_nie_schlechter (j j' : Nat) (u : Bool) (h : j ≤ j')
    (hb : pruefen { status := .fremder true j u } = .berechtigt) :
    pruefen { status := .fremder true j' u } = .berechtigt := by
  simp only [pruefen, ausgeschlossen] at hb ⊢
  simp at hb ⊢
  cases u
  · simp at hb ⊢
    omega
  · simp

/-- Befund: Subsidiär Schutzberechtigte erhalten nach dem Grundsatzgesetz nur Kernleistungen, sofern sie
    nicht nach Abs 2 ausgeschlossen sind. -/
theorem subsidiaer_nur_kernleistungen (l : Lage) (h : l.status = .subsidiaerSchutzberechtigter)
    (ha : l.aufenthaltImBundesgebiet = true) (hs : l.strafhaft = false) :
    pruefen l = .nurKernleistungen := by
  simp [pruefen, ausgeschlossen, h, ha, hs]

end AustrianLawLean.SHGG.Bezugsberechtigung
