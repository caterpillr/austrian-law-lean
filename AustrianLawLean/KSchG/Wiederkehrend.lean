import AustrianLawLean.KSchG.Geltungsbereich

/-!
# Verträge über wiederkehrende Leistungen: Kündigung durch den Verbraucher (§ 15 KSchG)

Fassung: RIS, geltende Fassung vom 4. Dezember 2026, CC BY 4.0, Konsumentenschutzgesetz
(Gesetzesnummer `10002462`): § 15 (`NOR12031497`, seit 1. Jänner 1985), § 2 (`NOR12031484`). Künftige
Fassungen (Abfrage mit `--datum 2028-01-01`): keine.

Zitate:
* **§ 15 Abs 1 KSchG:** „Verträge, durch die sich der Unternehmer zur wiederholten Lieferung beweglicher
  körperlicher Sachen einschließlich Energie oder zu wiederholten Werkleistungen und der Verbraucher zu
  wiederholten Geldzahlungen verpflichten und die für eine unbestimmte oder eine ein Jahr übersteigende
  Zeit geschlossen worden sind, kann der Verbraucher unter Einhaltung einer zweimonatigen Frist zum Ablauf
  des ersten Jahres, nachher zum Ablauf jeweils eines halben Jahres kündigen.“
* **§ 15 Abs 2 KSchG:** „Ist die Gesamtheit der zu liefernden Sachen eine nach ihrer Art unteilbare
  Leistung, deren Umfang und Preis schon bei der Vertragsschließung bestimmt sind, so kann der erste
  Kündigungstermin bis zum Ablauf des zweiten Jahres hinausgeschoben werden. In solchen Verträgen kann die
  Kündigungsfrist auf höchstens sechs Monate verlängert werden.“
* **§ 15 Abs 3 KSchG:** „Erfordert die Erfüllung eines bestimmten, im Abs. 1 genannten Vertrages oder von
  solchen Verträgen mit einer Gruppe von bereits bestimmten einzelnen Verbrauchern erhebliche Aufwendungen
  des Unternehmers und hat er dies dem Verbraucher spätestens bei der Vertragsschließung bekanntgegeben, so
  können den Umständen angemessene, von den Abs. 1 und 2 abweichende Kündigungstermine und
  Kündigungsfristen vereinbart werden.“
* **§ 15 Abs 4 KSchG:** „Eine Kündigung des Verbrauchers, die nicht fristgerecht ausgesprochen worden ist,
  wird zum nächsten nach Ablauf der Kündigungsfrist liegenden Kündigungstermin wirksam.“
* **§ 2 Abs 2 KSchG:** „Soweit in Vereinbarungen von diesem Hauptstück zum Nachteil des Verbrauchers
  abgewichen wird, sind sie unwirksam.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "KSchG §15" --gericht Justiz` (10 Treffer, alle gesichtet, Rechtssätze mit
Text gelesen).
* **OGH RS0114187** (`ECLI:AT:OGH0002:2000:RS0114187`): „§ 15 KSchG gilt für Verträge über wiederkehrende
  Leistungen von beweglichen körperlichen Sachen, Energie oder wiederholte Werkleistungen eines Unternehmers
  (Wartungsverträge, Serviceverträge, Entsorgungsverträge), wenn der Verbraucher zu wiederholten
  Geldzahlungen verpflichtet ist.“ Das entspricht dem Parameter `lieferungOderWerkleistung`.
* **OGH RS0115412** (`ECLI:AT:OGH0002:2001:RS0115412`): „Bei Mischverträgen ist es für die Anwendbarkeit des
  § 15 KSchG entscheidend, dass die werkvertraglichen oder kaufvertraglichen Elemente nicht bloß eine
  untergeordnete Rolle spielen.“ Wann das so ist, bleibt Parameter.
* **OGH RS0065670** (`ECLI:AT:OGH0002:1981:RS0065670`): Die Umdeutung der verspäteten Kündigung des
  Verbrauchers nach Abs 4 gestattet „jedenfalls keinen Umkehrschluß“ für Rechtsverhältnisse außerhalb des
  Konsumentenschutzes.

## Befunde

* **Eine verspätete Kündigung geht nicht ins Leere, sondern wirkt zum nächsten Termin
  (`wirksam_zum_ist_termin`, Abs 4):** Der Zeitpunkt ist immer ein Kündigungstermin, nie früher als der erste
  Termin und nie vor Ablauf der Kündigungsfrist (`wirksam_nie_vor_fristablauf`).
* **Spätere Kündigung wirkt nie früher (`spaetere_kuendigung_nie_frueher`).**
* **Die Regel nach Abs 1 ist die günstigste Gestaltung:** Der erste Termin (12 Monate) und die Frist
  (zwei Monate) können nur in den Fällen der Abs 2 und 3 hinausgeschoben werden
  (`hinausschieben_nur_unteilbar`); wer in den Fällen des Abs 1 länger bindet, vereinbart etwas
  Unwirksames (§ 2 Abs 2 KSchG).
* **Abs 1 gilt nur bei Dauer über ein Jahr oder unbestimmter Dauer (`anwendbar_gdw`)**; ein Vertrag auf
  genau zwölf Monate fällt nicht darunter.
* **Monate:** Die Rechnung läuft in ganzen Monaten ab Vertragsbeginn („Ablauf des ersten Jahres“ = Monat 12,
  danach 18, 24, …); Tage innerhalb eines Monats sind nicht modelliert.

## Nicht modelliert

* Tagesgenaue Fristen (Zugang der Kündigung, Monatsletzter) und die Wirkung des Abs 4 für Kündigungen
  außerhalb des Verbraucherschutzes (RS0065670: kein Umkehrschluss).
* Wann eine Leistung „unteilbar“ ist (Abs 2) und wann „erhebliche Aufwendungen“ vorliegen (Abs 3): Parameter.
  Die den Umständen angemessenen Abweichungen nach Abs 3 stehen nur als Ja/Nein (`abs3Angemessen`).
* Mischverträge und die Frage, ob der Unternehmer „wiederholt“ liefert (RS0115412).
* Sondervorschriften für Telekommunikation (siehe AP 50) und Energielieferverträge.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.KSchG.Wiederkehrend

/-- Vertrag über wiederkehrende Leistungen nach Abs 1. Dauer in Monaten (`none`: unbestimmte Zeit). -/
structure Dauervertrag where
  /-- Verbrauchergeschäft im Sinn des § 1. -/
  verbrauchergeschaeft : Bool
  /-- Der Unternehmer liefert wiederholt bewegliche körperliche Sachen (auch Energie) oder erbringt
      wiederholt Werkleistungen (OGH RS0114187). -/
  lieferungOderWerkleistung : Bool
  /-- Der Verbraucher ist zu wiederholten Geldzahlungen verpflichtet. -/
  wiederholteGeldzahlungen : Bool
  /-- Vertragsdauer in Monaten, `none` für unbestimmte Zeit. -/
  dauerMonate : Option Nat
  deriving DecidableEq, Repr

/-- § 15 Abs 1: Der Vertrag ist ein solcher des § 15 (für unbestimmte oder eine ein Jahr übersteigende
    Zeit geschlossen). -/
def anwendbar (v : Dauervertrag) : Bool :=
  v.verbrauchergeschaeft && v.lieferungOderWerkleistung && v.wiederholteGeldzahlungen &&
    (match v.dauerMonate with
     | none => true
     | some m => decide (12 < m))

/-- Kündigungsregel: erster Termin und Frist, beide in Monaten ab Vertragsbeginn. -/
structure Regel where
  ersterTermin : Nat
  frist : Nat
  deriving DecidableEq, Repr

/-- § 15 Abs 1: erster Termin nach Ablauf des ersten Jahres (Monat 12), Frist zwei Monate. -/
def regelAbs1 : Regel := { ersterTermin := 12, frist := 2 }

/-- § 15 Abs 2: Bei unteilbarer Leistung mit bestimmtem Umfang und Preis höchstens Monat 24 und sechs Monate
    Frist. -/
def hoechstAbs2 : Regel := { ersterTermin := 24, frist := 6 }

/-- Kündigungstermine einer Regel: der erste Termin und dann alle halben Jahre (§ 15 Abs 1). -/
def istTermin (r : Regel) (m : Nat) : Bool := decide (r.ersterTermin ≤ m ∧ (m - r.ersterTermin) % 6 = 0)

/-- § 15 Abs 4: Wirksamkeitszeitpunkt (Monat) einer im Monat `erklaerung` ausgesprochenen Kündigung: der
    erste Termin, der nicht vor Ablauf der Kündigungsfrist liegt. -/
def wirksamZum (r : Regel) (erklaerung : Nat) : Nat :=
  if erklaerung + r.frist ≤ r.ersterTermin then r.ersterTermin
  else r.ersterTermin + ((erklaerung + r.frist - r.ersterTermin + 5) / 6) * 6

/-- § 15 Abs 1 bis 3, § 2 Abs 2: Eine vereinbarte Regel ist gegenüber dem Verbraucher wirksam, wenn sie
    nicht ungünstiger ist als Abs 1; bei unteilbarer Leistung (Abs 2) als Abs 2; oder wenn Abs 3 vorliegt und
    die Abweichung den Umständen angemessen ist (`abs3Angemessen`, Parameter). -/
def vereinbarungWirksam (unteilbar abs3Angemessen : Bool) (r : Regel) : Bool :=
  abs3Angemessen ||
    (if unteilbar then decide (r.ersterTermin ≤ hoechstAbs2.ersterTermin ∧ r.frist ≤ hoechstAbs2.frist)
     else decide (r.ersterTermin ≤ regelAbs1.ersterTermin ∧ r.frist ≤ regelAbs1.frist))

/-! ## Sätze -/

/-- Wirksamkeitszeitpunkt ist ein Kündigungstermin. -/
theorem wirksam_zum_ist_termin (r : Regel) (e : Nat) : istTermin r (wirksamZum r e) = true := by
  unfold istTermin wirksamZum
  split <;> simp <;> omega

/-- Nie vor Ablauf der Kündigungsfrist und nie vor dem ersten Termin. -/
theorem wirksam_nie_vor_fristablauf (r : Regel) (e : Nat) :
    e + r.frist ≤ wirksamZum r e ∧ r.ersterTermin ≤ wirksamZum r e := by
  unfold wirksamZum
  split <;> omega

/-- Eine spätere Kündigung wirkt nie früher als eine frühere. -/
theorem spaetere_kuendigung_nie_frueher (r : Regel) (e e' : Nat) (h : e ≤ e') :
    wirksamZum r e ≤ wirksamZum r e' := by
  unfold wirksamZum
  split <;> split <;> omega

/-- Der nächste Termin liegt höchstens ein halbes Jahr nach Fristablauf (sofern nicht der erste Termin). -/
theorem hoechstens_halbes_jahr_nach_fristablauf (r : Regel) (e : Nat) (h : r.ersterTermin ≤ e + r.frist) :
    wirksamZum r e < e + r.frist + 6 := by
  unfold wirksamZum
  split <;> omega

/-- Hinausschieben (Termin über 12 Monate oder Frist über zwei Monate) ist ohne Abs 3 nur bei unteilbarer
    Leistung wirksam. -/
theorem hinausschieben_nur_unteilbar (r : Regel) (h : regelAbs1.ersterTermin < r.ersterTermin ∨
    regelAbs1.frist < r.frist) :
    vereinbarungWirksam false false r = false := by
  have h' : ¬ (r.ersterTermin ≤ 12 ∧ r.frist ≤ 2) := by
    simp only [regelAbs1] at h
    omega
  simp [vereinbarungWirksam, regelAbs1, h']

/-- Abs 1 gilt bei unbestimmter oder mehr als zwölfmonatiger Dauer; genau zwölf Monate genügen nicht. -/
theorem anwendbar_gdw (v : Dauervertrag) (hv : v.verbrauchergeschaeft = true)
    (hl : v.lieferungOderWerkleistung = true) (hg : v.wiederholteGeldzahlungen = true) :
    anwendbar v = true ↔ (v.dauerMonate = none ∨ ∃ m, v.dauerMonate = some m ∧ 12 < m) := by
  unfold anwendbar
  cases hd : v.dauerMonate <;> simp [hv, hl, hg]

/-! ## Nicht-Leerheit: Beispiele -/

/-- Zeitschriften-Abo auf unbestimmte Zeit. -/
def abo : Dauervertrag :=
  { verbrauchergeschaeft := true, lieferungOderWerkleistung := true, wiederholteGeldzahlungen := true,
    dauerMonate := none }

example : anwendbar abo = true := by decide
example : anwendbar { abo with dauerMonate := some 24 } = true := by decide
example : anwendbar { abo with dauerMonate := some 12 } = false := by decide
example : anwendbar { abo with verbrauchergeschaeft := false } = false := by decide
example : anwendbar { abo with lieferungOderWerkleistung := false } = false := by decide
example : anwendbar { abo with wiederholteGeldzahlungen := false } = false := by decide

/-- Kündigung im Monat 5: erster Termin Monat 12. -/
example : wirksamZum regelAbs1 5 = 12 := by decide
/-- Kündigung im Monat 10: Frist endet im Monat 12, also Termin Monat 12. -/
example : wirksamZum regelAbs1 10 = 12 := by decide
/-- Kündigung im Monat 11: Frist endet im Monat 13, also nächster Termin Monat 18. -/
example : wirksamZum regelAbs1 11 = 18 := by decide
/-- Kündigung im Monat 14: Frist endet im Monat 16, Termin Monat 18. -/
example : wirksamZum regelAbs1 14 = 18 := by decide
/-- Kündigung im Monat 16: Frist endet im Monat 18, Termin Monat 18. -/
example : wirksamZum regelAbs1 16 = 18 := by decide
/-- Kündigung im Monat 17: Frist endet im Monat 19, Termin Monat 24. -/
example : wirksamZum regelAbs1 17 = 24 := by decide
example : istTermin regelAbs1 18 = true := by decide
example : istTermin regelAbs1 15 = false := by decide
example : istTermin regelAbs1 6 = false := by decide

example : vereinbarungWirksam false false regelAbs1 = true := by decide
example : vereinbarungWirksam false false { ersterTermin := 24, frist := 2 } = false := by decide
example : vereinbarungWirksam true false { ersterTermin := 24, frist := 6 } = true := by decide
example : vereinbarungWirksam true false { ersterTermin := 24, frist := 7 } = false := by decide
example : vereinbarungWirksam false true { ersterTermin := 36, frist := 3 } = true := by decide

end AustrianLawLean.KSchG.Wiederkehrend
