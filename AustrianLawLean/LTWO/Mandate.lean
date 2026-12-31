import AustrianLawLean.NRWO.Mandatsverteilung

/-!
# Landtagswahl: Wahlzahl und Sperrklausel (gemeinsam für Salzburg, Tirol und Kärnten)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht in der geltenden Fassung am 21. Dezember 2026, CC BY 4.0. Dokumentnummern:
Salzburg, LTWO 1998 § 87 Abs 2 `LSB40026651`, § 92 `LSB40026656`; Tirol, LTWO 2017 § 65 Abs 1 `LTI40040046`,
§ 68 Abs 3 `LTI40055524`; Kärnten, K-LTWO § 81 Abs 2 `LKT40001710`. Kärnten § 82a `LKT40001712`.

LGBl. Nr. 142/2026 (Salzburg): Ab 1. Jänner 2027 steht die Wahlzahl des bisherigen § 87 Abs 2 in § 91a Abs 1, je Wahlkreis
statt je Wahlbezirk, mit derselben Rechnung (die gefundene Zahl ist in jedem Fall zu erhöhen); § 92 spricht vom Wahlvorschlag
für den Wahlkreis. Die Funktionen gelten damit weiter.

Zitate (wörtlich):
* **Salzburg § 87 Abs 2 Satz 2 und 3:** „Die Wahlzahl wird gefunden, indem die Gesamtsumme der im Wahlbezirk für die Parteilisten abgegebenen gültigen Stimmen durch die Anzahl der dem Wahlbezirk zugewiesenen Mandate (§ 2 Abs 3 und 4) geteilt wird. Die so gewonnene und in jedem Fall auf die nächstfolgende ganze Zahl zu erhöhende Zahl ist die Wahlzahl.“
* **Kärnten § 81 Abs 2 Satz 1 und 2:** „Die Wahlzahl wird dadurch gefunden, daß die Gesamtsumme der in einem Wahlkreis abgegebenen gültigen Stimmen durch die Anzahl der im Wahlkreis zu vergebenden Mandate geteilt wird. Diese so gewonnene und in jedem Fall auf die nächstfolgende ganze Zahl zu erhöhende Zahl ist die Wahlzahl.“
* **Tirol § 65 Abs 1 Satz 2 und 3:** „Die Wahlzahl wird errechnet, indem die Gesamtsumme der im Wahlkreis für die Wählergruppen abgegebenen gültigen Stimmen durch die um 0,5 vermehrte Zahl der Mandate geteilt wird. Die so errechnete und bei Bruchzahlen auf die nächstfolgende ganze Zahl zu erhöhende Zahl ist die Wahlzahl.“
* **Tirol § 68 Abs 3:** „Anspruch auf Restmandate haben nur Wählergruppen, die entweder im ersten Ermittlungsverfahren ein Mandat (Grundmandat) oder, sofern ihnen ein solches nicht zugefallen ist, in allen Wahlkreisen zusammen mindestens 5 v. H. der insgesamt abgegebenen gültigen Stimmen erlangt haben.“
* **Salzburg § 92 Z 2:** „im gesamten Landesgebiet mindestens 5% der insgesamt abgegebenen gültigen Stimmen erhalten haben.“
  (Z 1: „im ersten Ermittlungsverfahren mindestens ein Mandat erlangt“.)
* **Kärnten § 82a Abs 1:** „denen außerdem bereits im ersten Ermittlungsverfahren in einem Wahlkreis ein Mandat (Grundmandat) zugefallen ist oder auf die in allen Wahlkreisen zusammen mindestens 5 vH der insgesamt abgegebenen gültigen Stimmen entfallen sind.“

## Rechtsprechung

Abgefragt im RIS, Vfgh, Suchworte ‚Landtagswahl Mandatsverteilung‘ (elf Treffer, je Entscheidung nur der Auszug): keine
Entscheidung zu einer Wahlzahl-Lesart dieser Länder. Die Modelle dieser Datei sind der Gesetzeswortlaut.

## Befunde

* **Zwei Wahlzahlen für denselben Wahlkreis (`tirol_beispiel_ein_mandat`):** Bei 1 000 gültigen Stimmen und 3 Mandaten ergibt
  die Tiroler Formel `wahlzahlTirol` 286, die Salzburger und Kärntner Formel `wahlzahlInJedemFall` 334. Eine Partei mit 290
  Stimmen erhält im ersten Ermittlungsverfahren in Tirol ein Mandat, mit der anderen Wahlzahl keines. Über das zweite
  Ermittlungsverfahren (Restmandate) sagt das nichts.
* **‚In jedem Fall‘ gegen „bei Bruchzahlen“ (`glatte_teilung`):** Salzburg und Kärnten erhöhen den Quotienten auch dann, wenn
  die Division aufgeht (300 : 3 ergibt 101). Tirol erhöht nur Bruchzahlen: Bei 350 Stimmen und 3 Mandaten ist
  350 : 3,5 = 100, und die Wahlzahl bleibt 100.
* **Die Tiroler Wahlzahl ist die kleinste ganze Zahl ab dem Quotienten (`wahlzahlTirol_kleinste`).**
* **Die 5-Prozent-Grenze ist eine Grenze (`huerde_grenze`):** Genau 5 Prozent genügen (2 000 Stimmen gesamt, 100 für die
  Partei), 99 nicht. Mehr Stimmen schaden nie (`huerde_mono`). Die Hürde ist notwendig, nicht hinreichend: die weiteren
  Voraussetzungen (Wahlvorschläge, Salzburg § 92, Kärnten § 82a Abs 1) sind nicht modelliert.

## Annahmen (Lesarten)

(1) Salzburg und Kärnten: ‚in jedem Fall erhöhen‘ als `S / M + 1`, also auch bei aufgehender Division.
(1a) Die Rechenregel von Salzburg und Kärnten ist die des § 96 Abs 7 NRWO; die Funktion
ist `NRWO.Mandatsverteilung.wahlzahl`, die Mandate je Partei sind `regionalMandate`. (2) Tirol: „um 0,5 vermehrte Zahl der Mandate“ als `2 S / (2 M + 1)`, aufgerundet. (3) Sperrklausel als `5 G ≤ 100 p`
(mindestens 5 Prozent). (4) Die Mandatszahl eines Wahlkreises ist eine Eingabe, nicht aus der Volkszählung berechnet. Ohne
Mandate geben die Wahlzahlen `none`, bei Wahlzahl null gibt `sitze` `none`, ohne gültige Stimmen oder mit mehr Parteistimmen
als gesamt gibt `huerdeErfuellt` `none`. `sitze` kennt die Gesamtstimmen nicht und prüft sie nicht; bei null Stimmen ist die
Salzburger und Kärntner Wahlzahl nach dem Wortlaut 1.

## Nicht modelliert

Die Verteilung der Mandate auf die Wahlkreise (Verhältniszahl, Dezimalreste; Salzburg § 2, Kärnten § 2b, Tirol Wahlkreis-Mandate),
das zweite Ermittlungsverfahren (Salzburg § 93 Abs 3: Divisorreihe; Tirol § 68 Abs 4, 5; Kärnten § 82a Abs 3, Restmandate in
Wahlkreisverbänden), die Bewerberzuweisung (Salzburg § 88, Vorzugsstimmen: `SbgLTWO.Stimmzettel.zuweisung`), die Pflicht zu einem Bezirks- und
Landeswahlvorschlag (Salzburg § 92 Abs 1 Eingang).

-/

-- Modultabelle: §§ 87, 92 LTWO Salzburg, §§ 65, 68 TLWO, §§ 81, 82a K-LTWO: Wahlzahl und Fünf-Prozent-Hürde | `wahlzahlTirol_kleinste`, `huerde_mono`

namespace AustrianLawLean.LTWO

/-- Wahlzahl, Salzburg § 87 Abs 2 und Kärnten § 81 Abs 2 (‚in jedem Fall‘ erhöhen): `S / M + 1`; `none` ohne Mandate. -/
def wahlzahlInJedemFall (stimmen mandate : Nat) : Option Nat :=
  if mandate = 0 then none else some (NRWO.Mandatsverteilung.wahlzahl stimmen mandate)

/-- Tirol § 65 Abs 1: Gesamtsumme durch die um 0,5 vermehrte Zahl der Mandate, also `S / (M + 1/2) = 2 S / (2 M + 1)`,
Bruchzahlen aufgerundet; `none` ohne Mandate. -/
def wahlzahlTirol (stimmen mandate : Nat) : Option Nat :=
  if mandate = 0 then none else some ((2 * stimmen + 2 * mandate) / (2 * mandate + 1))

/-- Sperrklausel: Grundmandat oder mindestens 5 Prozent der gültigen Stimmen insgesamt (`5 G ≤ 100 p`).
Salzburg § 92 Z 1 und 2, Tirol § 68 Abs 3, Kärnten § 82a Abs 1. `none` bei unmöglichen Eingaben. -/
def huerdeErfuellt (grundmandat : Bool) (gueltigGesamt parteiStimmen : Nat) : Option Bool :=
  if gueltigGesamt = 0 ∨ gueltigGesamt < parteiStimmen then none
  else some (grundmandat || decide (5 * gueltigGesamt ≤ 100 * parteiStimmen))

/-- Mandate einer Partei im ersten Verfahren: so viele, wie die Wahlzahl in ihrer Summe enthalten ist. -/
def sitze (stimmen : Nat) (wahlzahl : Option Nat) : Option Nat :=
  wahlzahl.bind fun w => if w = 0 then none else some (NRWO.Mandatsverteilung.regionalMandate stimmen w)

/-- Salzburg und Kärnten: Es gilt `S < M · W`, also ist `W` größer als der Anteil `S / M`. Dass die Summe aller
Parteisitze daraus unter `M` bleibt, ist hier nicht bewiesen. -/
theorem wahlzahlInJedemFall_gt (stimmen mandate w : Nat) (h : wahlzahlInJedemFall stimmen mandate = some w) :
    stimmen < mandate * w := by
  unfold wahlzahlInJedemFall NRWO.Mandatsverteilung.wahlzahl at h
  split at h
  · exact absurd h (by simp)
  · rename_i hm
    injection h with h
    subst h
    exact Nat.lt_mul_div_succ stimmen (Nat.pos_of_ne_zero hm)

/-- Beispiel zu `wahlzahlInJedemFall_gt`. -/
example : 1000 < 3 * 334 := wahlzahlInJedemFall_gt 1000 3 334 (by decide)

/-- Tirol: Die Wahlzahl `W` ist die kleinste ganze Zahl mit `S ≤ (M + 0,5) · W`, hier verdoppelt geschrieben. -/
theorem wahlzahlTirol_kleinste (stimmen mandate w : Nat) (h : wahlzahlTirol stimmen mandate = some w) :
    2 * stimmen ≤ (2 * mandate + 1) * w ∧ (2 * mandate + 1) * w < 2 * stimmen + (2 * mandate + 1) := by
  unfold wahlzahlTirol at h
  split at h
  · exact absurd h (by simp)
  · injection h with h
    subst h
    have h1 := Nat.div_add_mod (2 * stimmen + 2 * mandate) (2 * mandate + 1)
    have h2 := Nat.mod_lt (2 * stimmen + 2 * mandate) (show 0 < 2 * mandate + 1 by omega)
    omega

/-- Beispiel zu `wahlzahlTirol_kleinste`. -/
example : 2 * 1000 ≤ 7 * 286 ∧ 7 * 286 < 2 * 1000 + 7 := wahlzahlTirol_kleinste 1000 3 286 (by decide)

/-- Geht die Teilung auf, erhöhen Salzburg und Kärnten trotzdem, Tirol nicht. -/
theorem glatte_teilung :
    wahlzahlInJedemFall 300 3 = some 101 ∧ wahlzahlTirol 350 3 = some 100 := by decide

/-- Beispiel: 1 000 Stimmen, 3 Mandate, Partei mit 290: mit der Tiroler Wahlzahl ein Mandat im ersten Verfahren, mit der
Salzburger und Kärntner Wahlzahl keines. -/
theorem tirol_beispiel_ein_mandat :
    sitze 290 (wahlzahlTirol 1000 3) = some 1 ∧ sitze 290 (wahlzahlInJedemFall 1000 3) = some 0 := by decide

/-- Genau 5 Prozent genügen (2 000 gültige Stimmen, 100 für die Partei), 99 nicht. -/
theorem huerde_grenze :
    huerdeErfuellt false 2000 100 = some true ∧ huerdeErfuellt false 2000 99 = some false := by decide

/-- Grundmandat genügt auch unter 5 Prozent. -/
theorem grundmandat_genuegt : huerdeErfuellt true 2000 20 = some true := by decide

/-- Unmögliche Eingaben liefern kein Ergebnis. -/
theorem unmoegliche_eingaben :
    wahlzahlInJedemFall 100 0 = none ∧ wahlzahlTirol 100 0 = none ∧ huerdeErfuellt false 0 0 = none ∧
      huerdeErfuellt true 100 101 = none ∧ sitze 0 (wahlzahlTirol 0 3) = none := by decide

/-- Mehr Stimmen schaden nie: wer die Hürde ohne Grundmandat nimmt, nimmt sie mit mehr Stimmen auch. -/
theorem huerde_mono (g p q : Nat) (h : p ≤ q) (hq : q ≤ g) (hh : huerdeErfuellt false g p = some true) :
    huerdeErfuellt false g q = some true := by
  unfold huerdeErfuellt at hh ⊢
  split at hh
  · exact absurd hh (by simp)
  · rw [ite_eq_right (by omega)]
    simp only [Bool.false_or, Option.some.injEq, decide_eq_true_eq] at hh ⊢
    omega

/-- Beispiel zu `huerde_mono`. -/
example : huerdeErfuellt false 2000 150 = some true := huerde_mono 2000 100 150 (by decide) (by decide) (by decide)

/-- Sperrklausel knapp verfehlt: 999 von 20 000 Stimmen sind weniger als 5 Prozent, 1 000 reichen. -/
theorem huerde_knapp :
    huerdeErfuellt false 20000 999 = some false ∧ huerdeErfuellt false 20000 1000 = some true := by decide

end AustrianLawLean.LTWO
