import AustrianLawLean.Grundlagen.Lebensalter

/-!
# Landtagswahl: Wahlzahl und Sperrklausel (gemeinsam für Salzburg, Tirol und Kärnten)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht in der geltenden Fassung am 21. Dezember 2026, CC BY 4.0. Dokumentnummern:
Salzburg, LTWO 1998 § 87 Abs 2 `LSB40026651`, § 92 `LSB40026656`; Tirol, LTWO 2017 § 65 Abs 1 `LTI40040046`,
§ 68 Abs 3 `LTI40055524`; Kärnten, K-LTWO § 81 Abs 2 `LKT40001710`. Kärnten § 82a `LKT40001712`.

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

* **Zwei Wahlzahlen für denselben Wahlkreis (`tirol_mehr_mandate`):** Bei 1 000 gültigen Stimmen und 3 Mandaten ergibt die
  Tiroler Formel `wahlzahlTirol` 286, die Salzburger und Kärntner Formel `wahlzahlInJedemFall` 334. Eine Partei mit 290
  Stimmen erhält in Tirol ein Mandat, in Salzburg und Kärnten keines (Beispiel mit denselben Stimmen).
* **Zwei Wortlaute, zwei Formeln (`wahlzahl_lesarten_verschieden`):** Salzburg und Kärnten erhöhen den Quotienten in jedem
  Fall, auch wenn die Division aufgeht (300 : 3 ergibt 101, nicht 100). Tirol erhöht nur bei Bruchzahlen. Das Modell führt
  beide Formeln getrennt; sie stimmen überein, wenn die Division nicht aufgeht.
* **Die 5-Prozent-Grenze ist eine Grenze (`huerde_grenze`):** Genau 5 Prozent genügen (2 000 Stimmen gesamt, 100 für die
  Partei), 99 nicht. Mehr Stimmen schaden nie (`huerde_mono`). Die Hürde ist notwendig, nicht hinreichend: die weiteren
  Voraussetzungen (Wahlvorschläge, § 92 Salzburg Eingang, § 82a Kärnten Abs 1) sind nicht modelliert.

## Annahmen (Lesarten)

(1) Wahlzahl: Salzburg und Kärnten „in jedem Fall erhöhen“ als `S / M + 1` (`wahlzahlInJedemFall`). Die Formel
`wahlzahlBruchzahl` (nur bei Bruchzahlen erhöhen) ist kein Wortlaut von Salzburg oder Kärnten; sie steht zum Vergleich mit
Tirol. (2) Tirol: „um 0,5 vermehrte Zahl der Mandate“ als
`2 S / (2 M + 1)`, aufgerundet. (3) Sperrklausel als `5 G ≤ 100 p` (mindestens 5 Prozent). (4) Die Mandatszahl eines Wahlkreises
(`M`) ist eine Eingabe, nicht aus der Volkszählung berechnet, und mindestens 1. Für `M = 0` liefern die Formeln Zahlen ohne
Bedeutung; das wird nicht abgefangen (Satz `wahlzahlInJedemFall_gt` setzt `0 < M` voraus).

## Nicht modelliert

Die Verteilung der Mandate auf die Wahlkreise (Verhältniszahl, Dezimalreste; Salzburg § 2, Kärnten § 2b, Tirol Wahlkreis-Mandate),
das zweite Ermittlungsverfahren (Salzburg § 93 Abs 3: Divisorreihe; Tirol § 68 Abs 4, 5; Kärnten § 82a Abs 3, Restmandate in
Wahlkreisverbänden), die Bewerberzuweisung (Salzburg § 94, Vorzugsstimmen), die Pflicht zu einem Bezirks- und
Landeswahlvorschlag (Salzburg § 92 Abs 1 Eingang).

-/

namespace AustrianLawLean.LTWO

/-- Wahlzahl, Lesart „in jedem Fall erhöhen“ (Salzburg § 87 Abs 2, Kärnten § 81 Abs 2): `S / M + 1`. -/
def wahlzahlInJedemFall (stimmen mandate : Nat) : Nat := stimmen / mandate + 1

/-- Gegenlesart „nur Bruchzahlen erhöhen“ (Tirol-Wortlaut „bei Bruchzahlen“, aufgerundet): `⌈S / M⌉`. -/
def wahlzahlBruchzahl (stimmen mandate : Nat) : Nat := (stimmen + mandate - 1) / mandate

/-- Tirol § 65 Abs 1: Gesamtsumme durch die um 0,5 vermehrte Zahl der Mandate, also `S / (M + 1/2) = 2 S / (2 M + 1)`,
aufgerundet. -/
def wahlzahlTirol (stimmen mandate : Nat) : Nat :=
  (2 * stimmen + (2 * mandate + 1) - 1) / (2 * mandate + 1)

/-- Sperrklausel: Grundmandat oder mindestens 5 Prozent der gültigen Stimmen insgesamt (`5 G ≤ 100 p`).
Salzburg § 92 Z 1 und 2, Tirol § 68 Abs 3, Kärnten § 82a Abs 1. -/
def huerdeErfuellt (grundmandat : Bool) (gueltigGesamt parteiStimmen : Nat) : Bool :=
  grundmandat || decide (5 * gueltigGesamt ≤ 100 * parteiStimmen)

/-- Mandate einer Partei im ersten Verfahren: so viele, wie die Wahlzahl in ihrer Summe enthalten ist. -/
def sitze (stimmen wahlzahl : Nat) : Nat := stimmen / wahlzahl

/-- Mit der Wahlzahl `S / M + 1` gilt `S < M · W`, also ist `W` größer als der Anteil `S / M`. Dass die Summe aller
Parteisitze daraus unter `M` bleibt, ist hier nicht bewiesen. -/
theorem wahlzahlInJedemFall_gt (stimmen mandate : Nat) (h : 0 < mandate) :
    stimmen < mandate * wahlzahlInJedemFall stimmen mandate :=
  Nat.lt_mul_div_succ stimmen h

/-- Die Formeln unterscheiden sich, wenn die Division aufgeht: 300 : 3 ergibt 101 bzw. 100. -/
theorem wahlzahl_lesarten_verschieden :
    wahlzahlInJedemFall 300 3 = 101 ∧ wahlzahlBruchzahl 300 3 = 100 := by decide

/-- Tirol gibt in diesem Fall ein Mandat, Salzburg und Kärnten keines: Gesamtsumme 1 000 mit 3 Mandaten, Partei mit 290. -/
theorem tirol_mehr_mandate :
    sitze 290 (wahlzahlTirol 1000 3) = 1 ∧ sitze 290 (wahlzahlInJedemFall 1000 3) = 0 := by decide

/-- Genau 5 Prozent genügen (2 000 gültige Stimmen, 100 für die Partei), 99 nicht. -/
theorem huerde_grenze :
    huerdeErfuellt false 2000 100 = true ∧ huerdeErfuellt false 2000 99 = false := by decide

/-- Grundmandat genügt auch ohne Prozente. -/
theorem grundmandat_genuegt : huerdeErfuellt true 2000 0 = true := by decide

/-- Mehr Stimmen schaden nie: wer die Hürde nimmt, nimmt sie mit mehr Stimmen auch. -/
theorem huerde_mono (g p q : Nat) (h : p ≤ q) (hh : huerdeErfuellt false g p = true) :
    huerdeErfuellt false g q = true := by
  simp only [huerdeErfuellt, Bool.false_or, decide_eq_true_eq] at hh ⊢
  omega

end AustrianLawLean.LTWO
