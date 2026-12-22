import AustrianLawLean.TirOBG.Bewilligung

/-!
# Tiroler Stadt- und Ortsbildschutzgesetz 2021 (SOG 2021): Welches Verhalten ist strafbar (§ 43)

Fassung: RIS, Landesrecht Tirol, Gesetzesnummer 20000845, abgerufen am 16. Dezember 2026; § 43 `LTI40048025`.

Zitat § 43 (Auszug): „Wer a) ein charakteristisches Gebäude entgegen der Bestimmung des § 4 Abs. 1“ […] „abbricht, b) bei
einem charakteristischen Gebäude oder einem Gebäude, das zu einem solchen erklärt werden soll, ein bewilligungspflichtiges
Vorhaben ohne die nach § 5 oder § 6 Abs. 1 erforderliche Bewilligung ausführt, c) ein bewilligungspflichtiges Vorhaben in
einer Schutzzone, Ensembleschutzzone oder in einem Bereich, der zur Schutzzone oder Ensembleschutzzone erklärt werden soll,
ohne die nach § 17 Abs. 1 oder § 18 Abs. 1 erforderliche Bewilligung ausführt,“ […] „begeht eine Verwaltungsübertretung und
ist von der Bezirksverwaltungsbehörde mit einer Geldstrafe bis zu 40.000,- Euro zu bestrafen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Modell:** `verstoesseOhneBewilligung` gibt an, welche der lit. a bis c erfüllt sind, wenn ohne Bewilligung gehandelt wird;
`none`: offen, weil schon die Bewilligungspflicht offen
ist; die Auslöser sind dieselben Tatsachen wie in `TirOBG.Bewilligung`. Geht die Bewilligung im Bauverfahren auf (§ 23), so ist
kein Verstoß nach lit. b oder c gegeben; was das Baurecht daraus macht, ist nicht modelliert.

## Rechtsprechung

Abgefragt am 22. 12. 2026 (`Vwgh` und `Lvwg`, `SOG Tir 2021`): 0 Treffer. Keine Rechtssätze zu § 43.

## Befunde

* **Bewilligungspflicht und Strafe passen zusammen (`bewilligung_heisst_strafbar`):** Jede Tatsachenlage, in der das Modell eine
  eigene Bewilligung nach dem SOG verlangt, erfüllt ohne sie lit. b oder lit. c. Es gibt keine Bewilligungspflicht ohne
  Strafdrohung.
* **Im Bauverfahren kein Verstoß nach lit. a bis c** (ausgewiesen, `bauverfahren_nicht_strafbar`): Wo die Bewilligung in der
  Baubewilligung aufgeht, greifen lit. b und c im Modell nicht.

## Nicht modelliert

* lit. d bis g (Auflagen, Herstellungs-, Instandsetzungs- und Einstellungsaufträge) als Tatsachen: nur die Drohung.
* Gebäude unter Mitteilung nach § 6 (lit. a und b) sind nicht modelliert; Bereiche, die erst zur Zone erklärt werden sollen
  (§ 18, lit. c), nur über die Lage `entwurfAufgelegt`.
* Taten vor dem 1. Jänner 2021 (SOG 2003, § 48) sind nicht geprüft.
* Bemessung, Verschulden, Verjährung und Ersatzfreiheitsstrafe (VStG); § 43 sagt nichts darüber, wann das strafbare
  Verhalten endet. § 44 (Mitwirkung der Bundespolizei).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 43 Tiroler Stadt- und Ortsbildschutzgesetz 2021 | `bewilligung_heisst_strafbar`, `bauverfahren_nicht_strafbar`

namespace AustrianLawLean.TirOBG.Strafen

open AustrianLawLean.TirOBG.Bewilligung

/-- Die sieben Verstöße des § 43 lit. a bis g SOG 2021. -/
inductive Verstoss where
  /-- lit. a: Abbruch eines charakteristischen Gebäudes. -/
  | abbruch
  /-- lit. b: Vorhaben an einem charakteristischen Gebäude ohne Bewilligung. -/
  | vorhabenOhneBewilligung
  /-- lit. c: Vorhaben in einer (vorgesehenen) Zone ohne Bewilligung. -/
  | zoneOhneBewilligung
  /-- lit. d: Auflage nicht erfüllt. -/
  | auflage
  /-- lit. e: Herstellungsauftrag nicht befolgt. -/
  | herstellungsauftrag
  /-- lit. f: Instandsetzungsauftrag nicht befolgt. -/
  | instandsetzungsauftrag
  /-- lit. g: Auftrag zur Einstellung der Abbrucharbeiten nicht befolgt. -/
  | einstellungsauftrag
  deriving DecidableEq, Repr

/-- Höchststrafe in Euro, für jeden Verstoß gleich: „Geldstrafe bis zu 40.000,- Euro“ (§ 43). -/
def geldstrafeBis : Nat := 40000

/-- § 43 lit. a bis c: die erfüllten Tatbestände, wenn ohne Bewilligung gehandelt (abgebrochen, ausgeführt) wird. -/
def verstoesseOhneBewilligung (s : Sachverhalt) : Option (List Verstoss) :=
  match verfahren s with
  | .verboten => some [.abbruch]
  | .bewilligung =>
    some ((if nach5 s then [.vorhabenOhneBewilligung] else []) ++ (if nach17 s then [.zoneOhneBewilligung] else []))
  | .imBauverfahren | .keine => some []
  | .offen => none

/-- **Jede Bewilligungspflicht hat eine Strafdrohung:** Verlangt das Modell eine Bewilligung nach dem SOG, so erfüllt das Handeln
ohne sie lit. b oder lit. c. -/
theorem bewilligung_heisst_strafbar (s : Sachverhalt) (h : verfahren s = .bewilligung) :
    ∃ l, verstoesseOhneBewilligung s = some l ∧
      (Verstoss.vorhabenOhneBewilligung ∈ l ∨ Verstoss.zoneOhneBewilligung ∈ l) := by
  have h' : nach5 s = true ∨ nach17 s = true := by
    obtain ⟨l, v, c, t, b, bb, se, sz⟩ := s
    revert h
    cases l <;> cases v <;> cases c <;> cases t <;> cases b <;> cases bb <;> cases se <;> cases sz <;>
      simp [verfahren, nach5, nach17, bezeichnungOffen]
  refine ⟨_, by simp only [verstoesseOhneBewilligung, h]; rfl, ?_⟩
  rcases h' with h5 | h17
  · simp [h5]
  · simp [h17]

/-- Ausgewiesen (folgt aus der Definition). **Im Bauverfahren:** Geht die Bewilligung in der Baubewilligung auf, greift keiner der lit. a bis c. -/
theorem bauverfahren_nicht_strafbar (s : Sachverhalt) (h : verfahren s = .imBauverfahren) :
    verstoesseOhneBewilligung s = some [] := by
  simp [verstoesseOhneBewilligung, h]

/-- Beispiele: ein charakteristisches Gebäude in der Schutzzone, Fenstertausch: lit. b und lit. c; Abbruch: lit. a. -/
example : verstoesseOhneBewilligung { musterFenster with lage := .schutzzone }
      = some [.vorhabenOhneBewilligung, .zoneOhneBewilligung] ∧
    verstoesseOhneBewilligung { musterFenster with vorhaben := .abbruch } = some [.abbruch] ∧
    verstoesseOhneBewilligung { musterFenster with baubewilligungErforderlich := true } = some [] ∧
    verstoesseOhneBewilligung { musterFenster with vorhaben := .gesetzlicheBezeichnung } = none := by decide

/-- Beispiele zu den beiden Sätzen. -/
example : ∃ l, verstoesseOhneBewilligung musterFenster = some l ∧
    (Verstoss.vorhabenOhneBewilligung ∈ l ∨ Verstoss.zoneOhneBewilligung ∈ l) :=
  bewilligung_heisst_strafbar _ (by decide)

example : verstoesseOhneBewilligung { musterFenster with baubewilligungErforderlich := true } = some [] :=
  bauverfahren_nicht_strafbar _ (by decide)

end AustrianLawLean.TirOBG.Strafen
