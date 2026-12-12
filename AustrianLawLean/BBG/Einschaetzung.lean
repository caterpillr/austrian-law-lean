import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Behinderung und Grad der Behinderung (§ 1 Abs 2 BBG, §§ 1 bis 3 Einschätzungsverordnung)

Fassung: RIS, geltende Fassung am 11. Dezember 2026, CC BY 4.0. Bundesbehindertengesetz (BBG), Gesetzesnummer 10008713,
§ 1 (`NOR40120870`, in Kraft seit 1. 9. 2010); Einschätzungsverordnung, BGBl. II Nr. 261/2010, Gesetzesnummer 20006879,
§ 1 (`NOR40121289`), § 2 (`NOR40121290`), § 3 (`NOR40121291`), alle in Kraft seit 1. 9. 2010.

Zitate:
* **§ 1 Abs 2 BBG:** „Unter Behinderung im Sinne dieses Bundesgesetzes ist die Auswirkung einer nicht nur vorübergehenden
  körperlichen, geistigen oder psychischen Funktionsbeeinträchtigung oder Beeinträchtigung der Sinnesfunktionen zu verstehen,
  die geeignet ist, die Teilhabe am Leben in der Gesellschaft zu erschweren. Als nicht nur vorübergehend gilt ein Zeitraum von
  mehr als voraussichtlich sechs Monaten.“ § 1 der Einschätzungsverordnung hat dieselbe Dauer und nennt zusätzlich die
  Teilhabe „insbesondere am allgemeinen Erwerbsleben“ („[…] zu erschweren. Als nicht nur vorübergehend gilt ein Zeitraum von
  mehr als voraussichtlich sechs Monaten.“).
* **§ 2 Abs 1 Einschätzungsverordnung:** „Die Auswirkungen der Funktionsbeeinträchtigungen sind als Grad der Behinderung zu
  beurteilen. Der Grad der Behinderung wird nach Art und Schwere der Funktionsbeeinträchtigung in festen Sätzen oder
  Rahmensätzen in der Anlage dieser Verordnung festgelegt.“
* **§ 2 Abs 3 Einschätzungsverordnung:** „Der Grad der Behinderung ist nach durch zehn teilbaren Hundertsätzen festzustellen.
  Ein um fünf geringerer Grad der Behinderung wird von ihnen mit umfasst. Das Ergebnis der Einschätzung innerhalb eines
  Rahmensatzes ist zu begründen.“
* **§ 3 Abs 1 Einschätzungsverordnung:** „Eine Einschätzung des Gesamtgrades der Behinderung ist dann vorzunehmen, wenn mehrere
  Funktionsbeeinträchtigungen vorliegen. Bei der Ermittlung des Gesamtgrades der Behinderung sind die einzelnen Werte der
  Funktionsbeeinträchtigungen nicht zu addieren. Maßgebend sind die Auswirkungen der einzelnen Funktionsbeeinträchtigungen in
  ihrer Gesamtheit unter Berücksichtigung ihrer wechselseitigen Beziehungen zueinander.“
* **§ 3 Abs 2 Einschätzungsverordnung:** „Bei der Ermittlung des Gesamtgrades der Behinderung ist zunächst von jener
  Funktionsbeeinträchtigung auszugehen, für die der höchste Wert festgestellt wurde. In der Folge ist zu prüfen, ob und
  inwieweit dieser durch die weiteren Funktionsbeeinträchtigungen erhöht wird. Gesundheitsschädigungen mit einem Ausmaß von
  weniger als 20 vH sind außer Betracht zu lassen, sofern eine solche Gesundheitsschädigung im Zusammenwirken mit einer
  anderen Gesundheitsschädigung keine wesentliche Funktionsbeeinträchtigung verursacht. […]“
* **§ 3 Abs 4 Einschätzungsverordnung:** „Eine wesentliche Funktionsbeeinträchtigung ist dann gegeben, wenn das Gesamtbild der
  Behinderung eine andere Beurteilung gerechtfertigt erscheinen lässt, als die einzelnen Funktionsbeeinträchtigungen alleine.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 11. 12. 2026: `ris.py judikatur "EinschätzungsV 2010 §3" --gericht Vwgh` (3 Treffer, alle gelesen),
`"EinschätzungsV 2010 §2"` (3 Treffer, Normenzeilen gelesen), Volltextsuche „um fünf geringerer“ (0 Treffer) und „durch zehn
teilbaren“ (1 Treffer, VwGH 93/09/0375 zum Heeresversorgungsgesetz, nicht einschlägig).
* **VwGH Ra 2014/11/0109, 11. 11. 2015 (`ECLI:AT:VWGH:2015:RA2014110109.L03`):** „[…] und des § 3 Abs. 1 leg. cit., wonach bei
  Vorliegen mehrerer Beeinträchtigungen deren Auswirkungen in ihrer Gesamtheit unter Berücksichtigung ihrer Wechselbeziehungen
  maßgebend sind, geht der VwGH davon aus, dass eine entsprechende Beurteilung auch bei der Bewertung der einzelnen, in der
  Anlage zur Einschätzungsverordnung bei einem bestimmten Krankheitsbild genannten und für die Bemessung des GdB innerhalb einer
  Bandbreite entscheidenden Parameter erforderlich ist. Eine derartige Beurteilung ist gemäß § 4 Abs. 1 der EinschätzungsV 2010
  von einem Sachverständigen vorzunehmen.“ Der Rechtssatz verlangt die Beurteilung durch einen Sachverständigen; dass das Modell
  die Einzelwerte als Eingaben (aus dem Gutachten) führt und nicht rechnet, ist eine **Modellentscheidung**, die mit ihm
  vereinbar ist, aber nicht aus ihm folgt.
* **VwGH Ra 2017/11/0055, 26. 6. 2017 (`ECLI:AT:VWGH:2017:RA2017110055.L01`)**, wiederholt in Ra 2017/11/0256: Die mündliche
  Verhandlung sei erforderlich, um die Funktionsbeeinträchtigungen „und vor allem ihre wechselseitige Beeinflussung (von der
  gemäß § 3 der EinschätzungsV 2010 der Gesamtgrad der Behinderung maßgebend abhängt)“ zu klären. Mehr sagt der Rechtssatz
  nicht; dass das Modell die Erhöhung als Wertung des Sachverständigen (`mindestensFuenfzig`) und als Zahl (`gesamtgrad`) als
  Eingabe führt und nicht rechnet, ist eine **Modellentscheidung**, die mit ihm vereinbar ist.
* Zu § 2 Abs 3 Satz 2 („um fünf geringerer“) wurde keine Rechtsprechung gefunden; die Rundung ist eine **Lesart**.

## Befunde

* **Ab 45 vH sind es 50 vH (Lesart zu § 2 Abs 3 Satz 2 der Verordnung, `festgestellt_ab_fuenfzig`):** Liest man „Ein um fünf
  geringerer Grad der Behinderung wird von ihnen mit umfasst“ als Rundung auf Zehner, bei der ein um fünf geringerer Wert zum
  nächsten Zehner gehört, erreicht ein roher Wert die Schwelle von 50 vH (§ 40 Abs 1 BBG, § 2 Abs 1 BEinstG) genau dann, wenn er
  mindestens 45 vH ist; 44 vH bleiben 40 vH (`rundung_grenze`). Dieser Befund betrifft nur `festgestellterGrad`. Die Prüfung der
  Schwelle (`mindestensFuenfzig`) und der Gesamtgrad (`gesamtgrad`) rechnen mit Werten, die schon festgestellte Zehnersätze
  sind (§ 2 Abs 3 Satz 1); wer einen rohen Wert hat, rundet ihn zuerst mit `festgestellterGrad` (Beispiel nach
  `mindestensFuenfzig_monoton_exakt`: 45 vH werden 50 vH und erreichen die Schwelle). Die Anlage selbst nennt Zehnersätze.
* **Nicht addieren heißt nicht kleiner (§ 3 Abs 2 Satz 1 der Verordnung, `gesamtgrad_nie_unter_hoechstem`):** § 3 Abs 2 ordnet
  an, vom höchsten Wert „auszugehen“ und nur eine Erhöhung zu prüfen; daraus folgt in der Definition `gesamtgrad`, dass der
  Gesamtgrad, wenn der höchste Einzelwert höchstens 100 vH beträgt (Voraussetzung des Satzes), nie kleiner ist als dieser.
  Zwei Beeinträchtigungen von je 30 vH ergeben nicht von selbst 60 vH: ohne Erhöhung 30 vH; was darüber liegt, entscheidet das
  Gutachten (`zweimal_dreissig_nicht_sechzig`).
* **Ob zwei mittlere Beeinträchtigungen die Schwelle von 50 vH erreichen, entscheidet nur das Gutachten
  (`zweimal_dreissig_offen`):** Bei zwei Werten unter 50 vH ist das Ergebnis offen, nicht „nein“; ist der höchste Wert schon 50 vH,
  steht die Schwelle fest (`hoechster_genuegt`), bei einer einzigen Beeinträchtigung unter 50 vH steht fest, dass sie nicht
  erreicht ist (`einzelwert_unter_fuenfzig`); beides folgt aus der Definition `mindestensFuenfzig`. Die Wertung ist monoton und
  exakt (`mindestensFuenfzig_monoton_exakt`). Stellt das Gutachten eine Erhöhung fest, verfeinert der Gesamtgrad das offene
  Ergebnis (`zahl_verfeinert`), allerdings nur unter der Voraussetzung des Satzes: mindestens zwei Einzelwerte oder keine
  Erhöhung (eine Erhöhung bei nur einer Beeinträchtigung ist nach § 3 Abs 1 Satz 1 nicht vorgesehen und vom Satz nicht erfasst).
* **Mehr als sechs Monate (`sechs_monate_grenze`):** Endet die Beeinträchtigung voraussichtlich genau sechs Monate nach ihrem
  Beginn, ist sie vorübergehend; einen Tag später nicht mehr. Das ist eine **Lesart**: Der Wortlaut nennt keine Rechnung; der
  Maßstab des § 32 Abs 2 AVG gilt Fristen für Verfahrenshandlungen und regelt eine Prognosedauer nicht, die Tagesrechnung ist
  eine Wahl des Modells.

## Nicht modelliert

* Die Anlage der Einschätzungsverordnung (feste Sätze, Rahmensätze je Position) und die Analogie nach § 2 Abs 2; § 4 (Gutachten).
* § 3 Abs 2 Satz 3 und 4 und Abs 3 (außer Betracht bleibende Werte unter 20 vH, Überschneidungen, wechselseitige Beeinflussung)
  nur über die Wertung `mindestensFuenfzig` und den Parameter `erhoehung`; wie weit erhöht wird, entscheidet das Gutachten.
* Ob die Teilhabe „erschwert“ wird (§ 1 Abs 2 BBG), ist nicht modelliert; das Modell prüft nur die Dauer.
* Die Einschätzung nach der Richtsatzverordnung (KOVG 1957) für Anträge bis 31. 8. 2013 (§ 55 Abs 4 BBG, VwGH
  Ra 2015/11/0102).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.BBG.Einschaetzung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.WertungSchnittstelle

/-! ## Behinderung: nicht nur vorübergehend (§ 1 Abs 2 BBG, § 1 Einschätzungsverordnung) -/

/-- § 1 Abs 2 Satz 2 BBG: „Als nicht nur vorübergehend gilt ein Zeitraum von mehr als voraussichtlich sechs Monaten.“ `beginn`
    ist der Tag, ab dem die Funktionsbeeinträchtigung besteht, `ende` der Tag, an dem sie nach der Prognose nicht mehr besteht
    (`none`: kein Ende absehbar). **Lesart:** Der Wortlaut nennt keine Rechnung für die sechs Monate. Das Modell übernimmt als
    Maßstab § 32 Abs 2 AVG (Monatsfristen enden am gleichnamigen Tag, `Datum.plusMonate`), obwohl diese Bestimmung Fristen für
    Verfahrenshandlungen regelt und nicht die Dauer einer Prognose; die Tagesrechnung ist also eine Wahl des Modells, nicht
    Gesetzesinhalt. „mehr als“ verlangt ein späteres Ende. -/
def nichtNurVoruebergehend (beginn : Datum) (ende : Option Datum) : Bool :=
  match ende with
  | none => true
  | some e => Datum.lt (Datum.plusMonate beginn 6) e

/-- **Grenze beidseitig:** Beginn 15. Jänner 2026: Ende 15. Juli 2026 ist genau sechs Monate und daher vorübergehend, Ende
    16. Juli 2026 ist mehr als sechs Monate. Kein absehbares Ende ist nicht nur vorübergehend. Am Monatsende greift die Klemmregel:
    Beginn 31. August 2026, sechs Monate enden am 28. Februar 2027; Ende 1. März 2027 genügt schon. -/
theorem sechs_monate_grenze :
    nichtNurVoruebergehend ⟨2026, 1, 15⟩ (some ⟨2026, 7, 15⟩) = false ∧
    nichtNurVoruebergehend ⟨2026, 1, 15⟩ (some ⟨2026, 7, 16⟩) = true ∧
    nichtNurVoruebergehend ⟨2026, 1, 15⟩ none = true ∧
    nichtNurVoruebergehend ⟨2026, 8, 31⟩ (some ⟨2027, 2, 28⟩) = false ∧
    nichtNurVoruebergehend ⟨2026, 8, 31⟩ (some ⟨2027, 3, 1⟩) = true := by
  decide

/-! ## Feststellung in Zehnersätzen (§ 2 Abs 3 Einschätzungsverordnung) -/

/-- § 2 Abs 3 Satz 1 und 2: Der festgestellte Grad in vH zu einem rohen Wert `roh` in vH. **Lesart:** Rundung auf den nächsten
    Zehner, wobei ein um fünf (oder weniger) geringerer Wert zum höheren Zehner gehört („wird von ihnen mit umfasst“): 45 bis 54
    ergeben 50. Der Wortlaut nennt nur den um fünf geringeren Wert; dass auch 46 bis 49 zum höheren Zehner gehören und 41 bis 44
    zum niedrigeren, ist Teil der Lesart. -/
def festgestellterGrad (roh : Nat) : Nat := (roh + 5) / 10 * 10

/-- **Satz (Zehnersätze):** Ausgewiesen (folgt aus der Definition). Der festgestellte Grad ist stets durch zehn teilbar (§ 2 Abs 3 Satz 1). -/
theorem festgestellt_zehner (roh : Nat) : festgestellterGrad roh % 10 = 0 := by
  unfold festgestellterGrad; omega

/-- **Satz (Zehnersätze bleiben):** Ausgewiesen (folgt aus der Definition). Ein Wert, der schon durch zehn teilbar ist, wird so festgestellt. -/
theorem festgestellt_fix (k : Nat) : festgestellterGrad (10 * k) = 10 * k := by
  unfold festgestellterGrad; omega

/-- **Satz (um fünf geringer, scharf):** Ausgewiesen (folgt aus der Definition). Der festgestellte Grad liegt höchstens fünf über und höchstens vier unter dem rohen
    Wert. Beide Schranken werden erreicht (45 wird 50, 54 wird 50). -/
theorem festgestellt_abstand (roh : Nat) :
    festgestellterGrad roh ≤ roh + 5 ∧ roh ≤ festgestellterGrad roh + 4 := by
  unfold festgestellterGrad; omega

/-- Beispiele zu `festgestellt_abstand`: beide Schranken erreicht. -/
example : festgestellterGrad 45 = 45 + 5 ∧ 54 = festgestellterGrad 54 + 4 := by decide

/-- **Satz (Schwelle 50 vH, Lesart):** Ausgewiesen (folgt aus der Definition `festgestellterGrad`, deren Rundung die Lesart ist). Für jeden rohen Wert gilt: Der festgestellte Grad erreicht 50 vH genau dann, wenn der rohe
    Wert mindestens 45 vH ist. -/
theorem festgestellt_ab_fuenfzig (roh : Nat) : 50 ≤ festgestellterGrad roh ↔ 45 ≤ roh := by
  unfold festgestellterGrad; omega

/-- **Grenze beidseitig:** 44 vH werden 40 vH, 45 vH werden 50 vH. -/
theorem rundung_grenze : festgestellterGrad 44 = 40 ∧ festgestellterGrad 45 = 50 := by decide

/-- **Satz (Monotonie):** Ausgewiesen (folgt aus der Definition). Ein höherer roher Wert ergibt nie einen niedrigeren festgestellten Grad. -/
theorem festgestellt_monoton (a b : Nat) (h : a ≤ b) : festgestellterGrad a ≤ festgestellterGrad b := by
  unfold festgestellterGrad
  exact Nat.mul_le_mul_right 10 (Nat.div_le_div_right (by omega))

/-! ## Gesamtgrad (§ 3 Einschätzungsverordnung) -/

/-- § 3 Abs 2 Satz 1: der höchste festgestellte Einzelwert (0 für die leere Liste). -/
def hoechster (werte : List Nat) : Nat := werte.foldr max 0

/-- Die Summe der Einzelwerte, die § 3 Abs 1 Satz 2 gerade nicht zum Maßstab macht („nicht zu addieren“). -/
def summe (werte : List Nat) : Nat := werte.foldr (· + ·) 0

/-- § 3 Abs 2 Satz 1 und 2: Gesamtgrad aus dem höchsten Einzelwert und der Erhöhung `erhoehung` (in vH), die das Gutachten
    für die weiteren Funktionsbeeinträchtigungen feststellt; höchstens 100 vH. **Modellentscheidung:** Die Erhöhung ist eine Eingabe
    aus dem Gutachten (vereinbar mit VwGH Ra 2017/11/0055, das sie nicht vorschreibt); bei nur einer Beeinträchtigung ist sie 0
    (§ 3 Abs 1 Satz 1). **Rundung:** `werte` und `erhoehung` sind schon festgestellte Zehnersätze (§ 2 Abs 3 Satz 1 der
    Verordnung); rohe Werte werden vorher mit `festgestellterGrad` gerundet. Der Gesamtgrad wird nicht noch einmal gerundet; bei
    Zehnersätzen als Eingaben ist er selbst ein Zehnersatz. -/
def gesamtgrad (werte : List Nat) (erhoehung : Nat) : Nat := min 100 (hoechster werte + erhoehung)

/-- **Satz (nie unter dem höchsten Wert):** Ausgewiesen (folgt aus der Definition `gesamtgrad`, die § 3 Abs 2 Satz 1 „auszugehen“
    so umsetzt). Ist der höchste Einzelwert höchstens 100 vH, ist der Gesamtgrad bei jeder
    Erhöhung mindestens so hoch wie er. -/
theorem gesamtgrad_nie_unter_hoechstem (werte : List Nat) (e : Nat) (h : hoechster werte ≤ 100) :
    hoechster werte ≤ gesamtgrad werte e := by
  unfold gesamtgrad; omega

/-- **Satz (höchstens 100 vH):** Ausgewiesen (folgt aus der Definition). Der Gesamtgrad übersteigt 100 vH nie, die Summe der Einzelwerte schon (siehe Beispiel). -/
theorem gesamtgrad_hoechstens_hundert (werte : List Nat) (e : Nat) : gesamtgrad werte e ≤ 100 := by
  unfold gesamtgrad; omega

/-- **Beispiel (nicht addieren):** Zwei Beeinträchtigungen von je 30 vH ohne Erhöhung ergeben 30 vH, nicht 60 vH; drei von 60,
    50 und 40 vH ergeben höchstens 100 vH, ihre Summe wäre 150. -/
theorem zweimal_dreissig_nicht_sechzig :
    gesamtgrad [30, 30] 0 = 30 ∧ summe [30, 30] = 60 ∧ gesamtgrad [60, 50, 40] 70 = 100 ∧ summe [60, 50, 40] = 150 := by
  decide

/-- Ob der Grad mindestens 50 vH erreicht (Schwelle des § 40 Abs 1 BBG). `erhoehtAufFuenfzig` ist die Wertung des Gutachtens,
    ob die weiteren Funktionsbeeinträchtigungen den höchsten Wert auf mindestens 50 vH erhöhen (§ 3 Abs 2 Satz 2, Abs 3 und 4).
    Die Einzelwerte `werte` sind schon festgestellte Zehnersätze (§ 2 Abs 3 Satz 1); `festgestellterGrad` wird vorher angewandt,
    hier nicht (45 vH roh sind 50 vH festgestellt, siehe das Beispiel nach `mindestensFuenfzig_monoton_exakt`).
    Feststehendes geht vor (AGENTS.md 3.2): Ist der höchste Wert schon 50 vH, steht „ja“ fest (folgt aus
    `gesamtgrad_nie_unter_hoechstem`); bei höchstens einer Beeinträchtigung gibt es keinen Gesamtgrad (§ 3 Abs 1 Satz 1), dann steht
    das Ergebnis aus dem einen Wert fest. Nur sonst entscheidet die Wertung. -/
def mindestensFuenfzig (werte : List Nat) (erhoehtAufFuenfzig : Wertung) : Wertung :=
  if 50 ≤ hoechster werte then .ja
  else if werte.length ≤ 1 then .nein
  else erhoehtAufFuenfzig

/-- **Satz (feststehend):** Ausgewiesen (folgt aus der Definition). Ist ein Einzelwert schon mindestens 50 vH, ist die Schwelle bei jeder Wertung erreicht. -/
theorem hoechster_genuegt (werte : List Nat) (w : Wertung) (h : 50 ≤ hoechster werte) :
    mindestensFuenfzig werte w = .ja := by
  simp [mindestensFuenfzig, h]

/-- **Satz (feststehend):** Ausgewiesen (folgt aus der Definition). Eine einzige Beeinträchtigung unter 50 vH erreicht die Schwelle bei keiner Wertung. -/
theorem einzelwert_unter_fuenfzig (x : Nat) (w : Wertung) (h : x < 50) : mindestensFuenfzig [x] w = .nein := by
  have : ¬ 50 ≤ hoechster [x] := by simp [hoechster]; omega
  simp [mindestensFuenfzig, this]

/-- **Beispiel (offen, nicht nein):** Zwei Beeinträchtigungen von je 30 vH: Ohne Gutachten zur Erhöhung ist offen, ob 50 vH erreicht
    sind; je nach Gutachten ja oder nein. Ein Wert von 50 vH neben einem von 10 vH genügt bei jeder Wertung; 40 vH allein nie. -/
theorem zweimal_dreissig_offen :
    mindestensFuenfzig [30, 30] .offen = .offen ∧ mindestensFuenfzig [30, 30] .ja = .ja ∧
    mindestensFuenfzig [30, 30] .nein = .nein ∧ mindestensFuenfzig [50, 10] .nein = .ja ∧
    mindestensFuenfzig [40] .ja = .nein := by
  decide

/-- **Beispiel (leere Liste):** Ohne Einzelwert ist der höchste Wert 0 (`hoechster`), der Gesamtgrad ohne Erhöhung 0, und die Schwelle
    von 50 vH steht als nicht erreicht fest (nicht offen). -/
example : hoechster ([] : List Nat) = 0 ∧ gesamtgrad [] 0 = 0 ∧ mindestensFuenfzig [] .offen = .nein := by decide

/-- **Satz (Schnittstelle, `mindestensFuenfzig`):** Für jede Liste von Einzelwerten ist das Ergebnis monoton und exakt in der
    Wertung: Ist es offen, entscheiden `ja` und `nein` es verschieden. -/
theorem mindestensFuenfzig_monoton_exakt (werte : List Nat) :
    Monoton (mindestensFuenfzig werte) ∧ Exakt (mindestensFuenfzig werte) := by
  refine ⟨?_, ?_⟩
  · intro w w' h
    show Wertung.Verfeinert _ _
    unfold mindestensFuenfzig
    split
    · exact Wertung.verfeinert_refl _
    · split
      · exact Wertung.verfeinert_refl _
      · exact h
  · intro w ho
    have ho' : mindestensFuenfzig werte w = .offen := Decidable.of_not_not ho
    unfold mindestensFuenfzig at ho' ⊢
    split at ho'
    · exact absurd ho' (by decide)
    · split at ho'
      · exact absurd ho' (by decide)
      · rename_i h1 h2
        refine ⟨.ja, .nein, ?_, ?_, ?_, ?_, ?_⟩
        · rw [ho']; exact Wertung.offen_verfeinert _
        · rw [ho']; exact Wertung.offen_verfeinert _
        · show (if 50 ≤ hoechster werte then Wertung.ja else if werte.length ≤ 1 then .nein else .ja) ≠ .offen
          simp [h1, h2]
        · show (if 50 ≤ hoechster werte then Wertung.ja else if werte.length ≤ 1 then .nein else .nein) ≠ .offen
          simp [h1, h2]
        · show ¬ Wertung.Verfeinert (if 50 ≤ hoechster werte then Wertung.ja else if werte.length ≤ 1 then .nein else .ja)
            (if 50 ≤ hoechster werte then Wertung.ja else if werte.length ≤ 1 then .nein else .nein)
          simp [h1, h2, Wertung.Verfeinert]

/-- **Satz (die Zahl verfeinert die Wertung):** Ausgewiesen (folgt aus den Definitionen). Stellt das Gutachten eine Erhöhung `e`
    fest, entscheidet der Gesamtgrad `gesamtgrad werte e` das offene Ergebnis, und zwar verträglich mit allem, was schon feststeht.
    Voraussetzung: mindestens zwei Einzelwerte oder keine Erhöhung (`e = 0`; bei einer einzigen Beeinträchtigung gibt es keine
    Erhöhung, § 3 Abs 1 Satz 1). `werte` und `e` sind festgestellte Zehnersätze (§ 2 Abs 3 Satz 1), `festgestellterGrad` ist vorher
    angewandt; das 45-vH-Ergebnis betrifft nur `festgestellterGrad`. -/
theorem zahl_verfeinert (werte : List Nat) (e : Nat) (h : 2 ≤ werte.length ∨ e = 0) :
    Wertung.Verfeinert (mindestensFuenfzig werte .offen) (Wertung.ofBool (decide (50 ≤ gesamtgrad werte e))) := by
  unfold mindestensFuenfzig gesamtgrad
  by_cases h1 : 50 ≤ hoechster werte
  · have : 50 ≤ min 100 (hoechster werte + e) := by omega
    simp [h1, this, Wertung.ofBool, Wertung.verfeinert_refl]
  · by_cases h2 : werte.length ≤ 1
    · have he : e = 0 := by omega
      have : ¬ 50 ≤ min 100 (hoechster werte + e) := by omega
      simp [h1, h2, this, Wertung.ofBool, Wertung.verfeinert_refl]
    · simp [h1, h2, Wertung.offen_verfeinert]

/-- Beispiel (Kette Rundung, Schwelle): Ein roher Wert von 45 vH wird mit `festgestellterGrad` zu 50 vH, und dieser festgestellte
    Wert erreicht bei jeder Wertung die Schwelle; 44 vH werden 40 vH und erreichen sie mit einer einzigen Beeinträchtigung nicht. -/
example : festgestellterGrad 45 = 50 ∧ mindestensFuenfzig [festgestellterGrad 45] .nein = .ja ∧
    festgestellterGrad 44 = 40 ∧ mindestensFuenfzig [festgestellterGrad 44] .ja = .nein := by decide

/-- Beispiel zu `zahl_verfeinert`: Zwei mal 30 vH mit einer Erhöhung um 20 ergeben 50 vH (ja), mit einer Erhöhung um 10 nur
    40 vH (nein); beide verfeinern das offene Ergebnis. -/
example : gesamtgrad [30, 30] 20 = 50 ∧ gesamtgrad [30, 30] 10 = 40 ∧
    Wertung.Verfeinert (mindestensFuenfzig [30, 30] .offen) (Wertung.ofBool (decide (50 ≤ gesamtgrad [30, 30] 20))) ∧
    Wertung.Verfeinert (mindestensFuenfzig [30, 30] .offen) (Wertung.ofBool (decide (50 ≤ gesamtgrad [30, 30] 10))) :=
  ⟨by decide, by decide, zahl_verfeinert _ _ (Or.inl (by decide)), zahl_verfeinert _ _ (Or.inl (by decide))⟩

end AustrianLawLean.BBG.Einschaetzung
