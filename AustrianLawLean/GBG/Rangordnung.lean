import AustrianLawLean.ABGB.Pfandrecht

/-!
# Grundbuch: Rangordnung und Anmerkung der Rangordnung (GBG §§ 29, 53, 55, 56, 57)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, Allgemeines Grundbuchsgesetz 1955. § 29
(`NOR12025545`), § 53 (`NOR40138274`), § 55 (`NOR12025570`), § 56 (`NOR40138276`), § 57
(`NOR40138277`); dazu ABGB § 440 (`NOR12018167`, Wortlaut in `ABGB.Pfandrecht`).

Zitate:
* **§ 29 GBG:** „(1) Die Rangordnung einer Eintragung richtet sich nach dem Zeitpunkt, in dem die
  Eingabe bei dem Grundbuchsgericht eingelangt ist (§§ 438, 440 ABGB.). (2) Eintragungen, die infolge
  gleichzeitig eingelangter Eingaben vorgenommen worden sind, stehen untereinander in gleicher
  Rangordnung (§ 103).“
* **§ 53 Abs 1 Satz 1 GBG:** „Der Eigentümer ist berechtigt, die bücherliche Anmerkung für eine
  beabsichtigte Veräußerung oder Verpfändung zu verlangen, um die bücherliche Rangordnung vom
  Zeitpunkte dieses Ansuchens für die infolge dieser Veräußerung oder Verpfändung einzutragenden
  Rechte zu begründen.“
* **§ 55 GBG:** „Die Anmerkung der Rangordnung verliert ihre Wirksamkeit mit Ablauf eines Jahres nach
  ihrer Bewilligung. Dies ist in dem Beschluß unter Angabe des Kalendertages, an dem die Frist endet,
  auszusprechen.“
* **§ 56 Abs 1 und 2 GBG:** „(1) Das Gesuch um Eintragung des Rechtes oder der Löschung, für die die
  Rangordnung angemerkt worden ist, ist unter Vorlage der Ausfertigung des die Anmerkung
  bewilligenden Beschlusses innerhalb der im § 55 festgesetzten Frist anzubringen. Wird über dieses
  Gesuch die Einverleibung oder Vormerkung bewilligt, so kommt der Eintragung die angemerkte
  Rangordnung zu. (2) Die Eintragung in der angemerkten Rangordnung kann selbst dann bewilligt
  werden, wenn die Liegenschaft oder die Hypothekarforderung nach dem Einschreiten um die Anmerkung
  der Rangordnung an einen Dritten übertragen oder belastet worden wäre.“
* **§ 57 Abs 2 GBG:** „Wird das Eintragungsgesuch nicht vor dem Ende der festgesetzten Frist
  angebracht oder wird der Betrag, für den die Anmerkung der Rangordnung erfolgt ist, bis zum Ende
  dieser Frist nicht erschöpft, so wird die Anmerkung unwirksam und ist von Amts wegen zu löschen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Keine eigene; das Modell setzt nur den Wortlaut um.

## Befunde

* **Wer zuerst kommt (`vorrang_gdw_frueher`):** Ohne Anmerkung entscheidet allein der Zeitpunkt des
  Einlangens der Eingabe (§ 29 Abs 1); gleichzeitig eingelangte Eingaben haben gleichen Rang
  (Abs 2, `gleichzeitig_gleicher_rang`).
* **Die Anmerkung rettet den Rang (`anmerkung_gewinnt_gegen_spaetere`):** Wird innerhalb der Frist
  eingetragen, gilt der Zeitpunkt des Ansuchens um Anmerkung. Ein Recht, dessen Eingabe nach diesem
  Ansuchen eingelangt ist, steht dahinter, gleichgültig, wie früh es eingetragen wird (§ 56 Abs 2).
* **Nach der Frist nichts (`nach_frist_normaler_rang`):** Wer erst nach dem im Beschluss genannten
  Tag eintragen lässt, hat den Rang seiner eigenen Eingabe (§ 57 Abs 2).
* **Der Rang wird nie schlechter (`rang_nie_spaeter`):** Die Anmerkung kann den Rang nur verbessern
  oder gleich lassen, solange das Ansuchen um Anmerkung der Eingabe vorausgeht.

**Annahmen:** Zeitpunkte sind ganze Zahlen (etwa Tage seit einem Bezugspunkt); ein kleinerer Wert
ist früher. Die Frist ist der im Beschluss genannte Kalendertag (§ 55 Satz 2), also ein Parameter;
die Berechnung „ein Jahr nach Bewilligung“, die Vorlage des Beschlusses und die Löschung der
Zwischeneintragungen stehen in `GBG.RangordnungWirkung` (§§ 55 bis 57); hier wird die Einhaltung der
übrigen Pflichten (Betrag nicht überschritten, Vorlage des Beschlusses) als erfüllt angenommen.

## Nicht modelliert

Gesuch und Bedingungen (§§ 53, 54, 57a: `GBG.RangordnungGesuch`), Löschung nachrangiger
Eintragungen (§ 57 Abs 1) und Insolvenz (§ 56 Abs 3: `GBG.RangordnungWirkung`), Löschungsrangordnung
(§§ 58, 59: `GBG.Pfandstelle`), Rangvorbehalt und Rangänderung (§§ 30 ff), Befriedigungsrang im
Zwangsversteigerungsverfahren.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 29, 53, 55, 56, 57 GBG, § 440 ABGB | `anmerkung_gewinnt_gegen_spaetere`, `nach_frist_normaler_rang`, `rang_nie_spaeter`

namespace AustrianLawLean.GBG.Rangordnung

/-- Eine angemerkte Rangordnung für eine beabsichtigte Veräußerung oder Verpfändung (§ 53). -/
structure Anmerkung where
  /-- Zeitpunkt des Ansuchens um Anmerkung (§ 53 Abs 1). -/
  ansuchen : Nat
  /-- Letzter Tag der Frist, wie im Beschluss ausgesprochen (§ 55 Satz 2). -/
  fristEnde : Nat
  deriving DecidableEq, Repr

/-- Der für den Rang maßgebliche Zeitpunkt einer Eintragung: Ohne Anmerkung (oder nach Ablauf der
    Frist, § 57 Abs 2) der Zeitpunkt des Einlangens der Eingabe (§ 29 Abs 1); bei Eintragungsgesuch
    innerhalb der Frist der Zeitpunkt des Ansuchens um Anmerkung (§ 56 Abs 1 Satz 2). -/
def rang (a : Option Anmerkung) (eingelangt : Nat) : Nat :=
  match a with
  | some m => if eingelangt ≤ m.fristEnde then m.ansuchen else eingelangt
  | none => eingelangt

/-- Eine Eintragung geht einer anderen vor, wenn ihr Rang früher ist (§ 29 Abs 1, § 440 ABGB). -/
def geht_vor (x y : Nat) : Bool := decide (x < y)

/-- Gleicher Rang (§ 29 Abs 2). -/
def gleicherRang (x y : Nat) : Bool := decide (x = y)

/-- Befund (§ 29 Abs 1): Ohne Anmerkung geht vor, wer früher eingelangt ist. -/
theorem vorrang_gdw_frueher (x y : Nat) :
    geht_vor (rang none x) (rang none y) = true ↔ x < y := by
  simp only [geht_vor, rang]
  exact decide_eq_true_iff

/-- Befund (§ 29 Abs 2): Gleichzeitig eingelangte Eingaben haben gleichen Rang. -/
theorem gleichzeitig_gleicher_rang (x : Nat) :
    gleicherRang (rang none x) (rang none x) = true := by
  simp [gleicherRang]

/-- Befund (§ 56 Abs 1 und 2): Innerhalb der Frist eingetragen, geht das Recht jedem Recht vor,
    dessen Eingabe nach dem Ansuchen um Anmerkung eingelangt ist, ob früher oder später
    eingetragen. -/
theorem anmerkung_gewinnt_gegen_spaetere (m : Anmerkung) (e d : Nat) (hf : e ≤ m.fristEnde)
    (hd : m.ansuchen < d) : geht_vor (rang (some m) e) (rang none d) = true := by
  simp [geht_vor, rang, hf, hd]

/-- Befund (§ 57 Abs 2): Nach Ablauf der Frist gilt der Rang der eigenen Eingabe. -/
theorem nach_frist_normaler_rang (m : Anmerkung) (e : Nat) (hf : m.fristEnde < e) :
    rang (some m) e = e := by
  simp [rang, Nat.not_le.mpr hf]

/-- Befund: Geht das Ansuchen um Anmerkung der Eingabe voraus, wird der Rang durch die Anmerkung
    nie schlechter. -/
theorem rang_nie_spaeter (m : Anmerkung) (e : Nat) (h : m.ansuchen ≤ e) :
    rang (some m) e ≤ rang none e := by
  by_cases hf : e ≤ m.fristEnde <;> simp [rang, hf, h]

/-- Nicht-Leerheit: Ansuchen am Tag 10, Frist bis Tag 375. Eingabe am Tag 60 (innerhalb der Frist)
    hat Rang 10 und geht dem Gläubiger vor, der am Tag 30 eingelangt ist; Eingabe am Tag 400
    (nach der Frist) hat Rang 400 und steht hinter ihm; gleichzeitige Eingaben haben gleichen
    Rang. -/
theorem beispiel_rang :
    let m : Anmerkung := ⟨10, 375⟩
    rang (some m) 60 = 10 ∧ geht_vor (rang (some m) 60) (rang none 30) = true ∧
    rang (some m) 400 = 400 ∧ geht_vor (rang (some m) 400) (rang none 30) = false ∧
    gleicherRang (rang none 60) (rang none 60) = true ∧
    gleicherRang (rang none 60) (rang none 61) = false := by
  decide

end AustrianLawLean.GBG.Rangordnung
