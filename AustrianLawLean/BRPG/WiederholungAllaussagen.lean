import AustrianLawLean.BRPG.Pruefung

/-!
# Berufsreifeprüfung: die Wiederholungsfrist des § 7 Abs 4 für alle Eingaben

Fassung: wie `AustrianLawLean.BRPG.Pruefung` (RIS, geltende Fassung am 13. Dezember 2026, Berufsreifeprüfungsgesetz,
Gesetzesnummer `10010064`; § 7 (`NOR40192072`)).
Dieses Modul ändert keine Definition von `Pruefung`; es beweist für alle gültigen Daten (ab dem Jahr 1600, dem Bereich
von `Datum.toTag`), was dort noch fehlt: die Monotonie der Frist, den Vergleich der beiden Lesarten des Fristbeginns
und die Zahl der Antritte. Den Abstand von 60 bis 63 Tagen (`wiederholung_abstand`) beweist `Pruefung` schon für alle
gültigen Daten ab 1600; er wird hier benutzt. Alle Sätze mit Daten gelten unter dieser Voraussetzung und unter der Annahme, dass die Frist nur durch Zeitablauf endet (keine Verschiebung des Fristendes auf einen Werktag, `Fristfunktion.zeitablauf`); die Zahlen 60 bis 63 und 59 bis 62 Tage gelten nur so.

§ 7 Abs 4 BRPG: „Nicht bestandene Teilprüfungen oder Teilprüfungen, die gemäß Abs. 3 nicht beurteilt wurden, dürfen
jeweils nach Ablauf von zwei Monaten höchstens dreimal wiederholt werden.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Befunde

Alles unter der **Lesart** von `Pruefung.fruehesteWiederholung` (Kopf von `Pruefung`, Annahme 1): Das Gesetz nennt den
Tag nicht, ab dem die zwei Monate laufen; das Modell nimmt den Tag der negativen Beurteilung. Zu dieser Frage Issue
#1053; die Sätze hier entscheiden sie nicht, sie zeigen, **was** an ihr hängt.

* **Wer später negativ beurteilt wird, darf nie früher wiederholen** (`fruehesteWiederholung_mono`), und wer an einem
  Tag wiederholen darf, darf es an jedem späteren (`wiederholungZulaessig_mono`). Wegen der Klemmregel kann der früheste
  Tag gleich sein (Beurteilung am 30. und am 31. Dezember 2026: beide ab 1. März 2027,
  `fruehesteWiederholung_nicht_streng`).
* **Die beiden Lesarten des Fristbeginns weichen um höchstens drei Tage vom Abstand der Anknüpfungstage ab, nach beiden Seiten**
  (`lesarten_abstand_fristbeginn`): Liegen Prüfungstag `p` und Tag der Beurteilung `b` `k` Tage auseinander, dann
  liegen die frühesten Wiederholungstage nach der einen und der anderen Lesart zwischen `k - 3` und `k + 3` Tagen
  auseinander (zwei Monate haben 59 bis 62 Tage). Beide Enden werden erreicht (`lesarten_abstand_grenzen`).
* **Liegt die Beurteilung mehr als drei Tage nach dem Prüfungstag, ist die Lesart nie gleichgültig**
  (`lesarten_verschieden`): Der Beginn ab dem Prüfungstag ergibt dann einen strikt früheren Wiederholungstag als der ab
  der Beurteilung. Bei einer Korrekturdauer von bis zu drei Tagen kann es gleich ausgehen (Prüfung am 28., Beurteilung am 31. Dezember 2026:
  beide ab 1. März 2027), muss es aber nicht (Prüfung am 10., Beurteilung am 11. Jänner 2027: 11. gegen 12. März 2027;
  `lesarten_kurze_korrektur`). Beispiel des Issues: Klausur am 10. Jänner 2027, „Nicht genügend“ am 31. Jänner 2027 → 11. März oder 1. April 2027
  (`lesarten_beispiel_issue`).
* **Monotonie der Antritte** (`weitererAntritt_antiton`, trivial, ausgewiesen): Wer an einer Teilprüfung nach `n`
  Fehlversuchen noch antreten darf, durfte es auch nach jeder kleineren Zahl. Dass nach vier Fehlversuchen kein
  Antritt mehr bleibt, zeigt `Pruefung.wiederholung_grenzen`.

## Nicht modelliert

Welche Lesart gilt, ist offen (Issue #1053); eine dritte Anknüpfung (etwa Zustellung der Beurteilung) wird nicht gerechnet; nicht modelliert ist ferner, welche Teilprüfung bei einer Prüfung mit
mehreren Teilen den Beginn setzt. Keine Aussage über die Auslegung durch Gerichte.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 7 Abs 4 BRPG: Sätze für alle Eingaben zu `BRPG/Pruefung` (Monotonie der Wiederholungsfrist, Abstand der frühesten Wiederholungstage der Lesarten Prüfungstag/Beurteilung weicht um höchstens drei Tage vom Abstand der Anknüpfungstage ab) | `fruehesteWiederholung_mono`, `lesarten_abstand_fristbeginn`, `lesarten_verschieden`, `wiederholungZulaessig_mono`

namespace AustrianLawLean.BRPG.WiederholungAllaussagen

open AustrianLawLean.Grundlagen
open AustrianLawLean.BRPG.Pruefung

/-- Hilfssatz: Der früheste Wiederholungstag ist ein gültiges Datum ab 1600. -/
theorem fruehesteWiederholung_toTag_eq (d : Datum) (hd : d.gueltig = true) (h1600 : 1600 ≤ d.jahr) :
    Datum.toTag (fruehesteWiederholung d) = Datum.toTag (Datum.plusMonate d 2) + 1 := by
  have hk := Datum.plusMonate_klemmt d 2 hd
  have hj : 1600 ≤ (Datum.plusMonate d 2).jahr := by
    simp only [Datum.plusMonate]
    omega
  simp only [fruehesteWiederholung, Datum.toTag_folgetag _ hk.1 hj]

/-- **Wer später negativ beurteilt wird, darf nicht früher wiederholen** (§ 7 Abs 4; Lesart des Fristbeginns, siehe
    Kopf): Liegt `a` nicht nach `b`, liegt der früheste Wiederholungstag zu `a` nicht nach dem zu `b`. Für gültige
    Daten ab 1600 (Tageszählung `Datum.toTag`). -/
theorem fruehesteWiederholung_mono (a b : Datum) (ha : a.gueltig = true) (hb : b.gueltig = true)
    (h1600 : 1600 ≤ a.jahr) (hle : Datum.le a b = true) :
    Datum.toTag (fruehesteWiederholung a) ≤ Datum.toTag (fruehesteWiederholung b) := by
  have hb2000 : 1600 ≤ b.jahr := by
    simp only [Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at hle
    omega
  rw [fruehesteWiederholung_toTag_eq a ha h1600, fruehesteWiederholung_toTag_eq b hb hb2000]
  have := Datum.plusMonate_mono a b 2 ha hb h1600 hle
  omega

/-- Beispiel zu `fruehesteWiederholung_mono`: 15. Jänner und 20. Jänner 2027 → 16. März und 21. März 2027. -/
example : Datum.toTag (fruehesteWiederholung ⟨2027, 1, 15⟩) ≤ Datum.toTag (fruehesteWiederholung ⟨2027, 1, 20⟩) ∧
    fruehesteWiederholung ⟨2027, 1, 15⟩ = ⟨2027, 3, 16⟩ ∧ fruehesteWiederholung ⟨2027, 1, 20⟩ = ⟨2027, 3, 21⟩ := by
  decide

/-- Die Monotonie ist nicht streng: Wegen der Klemmregel (§ 902 Abs 2 ABGB) haben der 30. und der 31. Dezember 2026
    denselben frühesten Wiederholungstag, den 1. März 2027. -/
theorem fruehesteWiederholung_nicht_streng :
    fruehesteWiederholung ⟨2026, 12, 30⟩ = fruehesteWiederholung ⟨2026, 12, 31⟩ ∧
    fruehesteWiederholung ⟨2026, 12, 31⟩ = ⟨2027, 3, 1⟩ := by
  decide

/-- **Wer an einem Tag wiederholen darf, darf es an jedem späteren:** Ist `neu` zulässig und liegt `neu` nicht nach
    `neu'`, ist auch `neu'` zulässig (Lesart des Fristbeginns). -/
theorem wiederholungZulaessig_mono (negativAm neu neu' : Datum)
    (h : wiederholungZulaessig negativAm neu = true) (hle : Datum.le neu neu' = true) :
    wiederholungZulaessig negativAm neu' = true := by
  unfold wiederholungZulaessig at h ⊢
  exact le_trans' _ _ _ h hle

/-- Beispiel zu `wiederholungZulaessig_mono`: Zulässig ab 16. März 2027 (negativ am 15. Jänner 2027), also auch am
    17. März und am 1. April; am 15. März nicht. -/
example : wiederholungZulaessig ⟨2027, 1, 15⟩ ⟨2027, 3, 16⟩ = true ∧
    wiederholungZulaessig ⟨2027, 1, 15⟩ ⟨2027, 3, 17⟩ = true ∧
    wiederholungZulaessig ⟨2027, 1, 15⟩ ⟨2027, 4, 1⟩ = true ∧
    wiederholungZulaessig ⟨2027, 1, 15⟩ ⟨2027, 3, 15⟩ = false := by
  decide

/-- **Abstand der beiden Lesarten des Fristbeginns** (Issue #1053): Beginnt die Zwei-Monats-Frist am Prüfungstag `p`
    oder am Tag der Beurteilung `b`, so liegen die beiden frühesten Wiederholungstage um
    mindestens `k - 3` und höchstens `k + 3` Tage auseinander, wobei `k` der Abstand von `p` und `b` in Tagen ist (für `p`
    nicht nach `b` ist `k` eine Anzahl von Tagen; der Satz selbst gilt auch ohne diese Voraussetzung, als Ungleichung der
    Tageszahlen). Folgt aus `wiederholung_abstand` (60 bis 63 Tage ab dem Anknüpfungstag). Für gültige Daten ab 1600. -/
theorem lesarten_abstand_fristbeginn (p b : Datum) (hp : p.gueltig = true) (hb : b.gueltig = true) (hp2000 : 1600 ≤ p.jahr)
    (hb2000 : 1600 ≤ b.jahr) :
    Datum.toTag b + Datum.toTag (fruehesteWiederholung p) ≤ Datum.toTag p + Datum.toTag (fruehesteWiederholung b) + 3 ∧
    Datum.toTag p + Datum.toTag (fruehesteWiederholung b) ≤ Datum.toTag b + Datum.toTag (fruehesteWiederholung p) + 3 := by
  have h1 := wiederholung_abstand p hp hp2000
  have h2 := wiederholung_abstand b hb hb2000
  omega

/-- Beide Enden von `lesarten_abstand_fristbeginn` werden erreicht: Prüfung am 1. Juli 2026, Beurteilung am 1. Jänner 2027 (184
    Tage danach): Die frühesten Tage liegen 181 Tage auseinander (`k - 3`); Prüfung am 1. Jänner 2027, Beurteilung am
    1. Juli 2027 (181 Tage danach): 184 Tage (`k + 3`). -/
theorem lesarten_abstand_grenzen :
    Datum.toTag ⟨2027, 1, 1⟩ = Datum.toTag ⟨2026, 7, 1⟩ + 184 ∧
    Datum.toTag (fruehesteWiederholung ⟨2027, 1, 1⟩) = Datum.toTag (fruehesteWiederholung ⟨2026, 7, 1⟩) + 181 ∧
    Datum.toTag ⟨2027, 7, 1⟩ = Datum.toTag ⟨2027, 1, 1⟩ + 181 ∧
    Datum.toTag (fruehesteWiederholung ⟨2027, 7, 1⟩) = Datum.toTag (fruehesteWiederholung ⟨2027, 1, 1⟩) + 184 := by
  decide

/-- **Mehr als drei Tage Abstand machen die Lesart erheblich:** Liegt die Beurteilung `b` mindestens vier Tage nach
    dem Prüfungstag `p`, so ist der früheste Wiederholungstag ab dem Prüfungstag strikt früher als der ab der
    Beurteilung. Für gültige Daten ab 1600. -/
theorem lesarten_verschieden (p b : Datum) (hp : p.gueltig = true) (hb : b.gueltig = true) (hp2000 : 1600 ≤ p.jahr)
    (hb2000 : 1600 ≤ b.jahr) (h : Datum.toTag p + 4 ≤ Datum.toTag b) :
    Datum.toTag (fruehesteWiederholung p) < Datum.toTag (fruehesteWiederholung b) := by
  have h1 := wiederholung_abstand p hp hp2000
  have h2 := wiederholung_abstand b hb hb2000
  omega

/-- Bei bis zu drei Tagen zwischen Prüfung und Beurteilung kann der früheste Tag gleich sein (28. und 31. Dezember 2026: beide
    der 1. März 2027, Abstand 3 Tage) und muss es nicht (10. und 11. Jänner 2027: 11. und 12. März 2027, Abstand 1 Tag). -/
theorem lesarten_kurze_korrektur :
    fruehesteWiederholung ⟨2026, 12, 28⟩ = fruehesteWiederholung ⟨2026, 12, 31⟩ ∧
    fruehesteWiederholung ⟨2026, 12, 31⟩ = ⟨2027, 3, 1⟩ ∧
    Datum.toTag ⟨2026, 12, 28⟩ + 3 = Datum.toTag ⟨2026, 12, 31⟩ ∧
    fruehesteWiederholung ⟨2027, 1, 10⟩ = ⟨2027, 3, 11⟩ ∧ fruehesteWiederholung ⟨2027, 1, 11⟩ = ⟨2027, 3, 12⟩ ∧
    Datum.toTag ⟨2027, 1, 10⟩ + 1 = Datum.toTag ⟨2027, 1, 11⟩ := by
  decide

/-- Das Beispiel des Issues #1053: Klausur am 10. Jänner 2027, „Nicht genügend“ am 31. Jänner 2027 (21 Tage später):
    Wiederholung ab 11. März 2027 (Beginn am Prüfungstag) oder ab 1. April 2027 (Beginn an der Beurteilung). -/
theorem lesarten_beispiel_issue :
    fruehesteWiederholung ⟨2027, 1, 10⟩ = ⟨2027, 3, 11⟩ ∧ fruehesteWiederholung ⟨2027, 1, 31⟩ = ⟨2027, 4, 1⟩ ∧
    Datum.toTag ⟨2027, 1, 10⟩ + 4 ≤ Datum.toTag ⟨2027, 1, 31⟩ := by
  decide

/-- **Wer nach `n` Fehlversuchen noch antreten darf, durfte es nach jeder kleineren Zahl** (§ 7 Abs 4, „höchstens
    dreimal“; Lesart: Zählung je Teilprüfung, Kopf von `Pruefung`, Annahme 2). Der Satz folgt unmittelbar aus
    der Definition (ausgewiesen). -/
theorem weitererAntritt_antiton (m n : Nat) (h : m ≤ n) (hn : weitererAntritt n = true) :
    weitererAntritt m = true := by
  simp only [weitererAntritt, decide_eq_true_eq] at *
  omega

/-- Beispiel: Nach drei Fehlversuchen noch ein Antritt, nach vier keiner (Obergrenze von `weitererAntritt_antiton`). -/
example : weitererAntritt 3 = true ∧ weitererAntritt 2 = true ∧ weitererAntritt 4 = false := by decide

end AustrianLawLean.BRPG.WiederholungAllaussagen
