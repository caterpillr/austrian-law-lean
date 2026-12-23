import AustrianLawLean.SchOG.Mindestzahlen

/-!
# Schulversuche: Dauer, Zustimmung, Anteil der Klassen (§ 7 SchOG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026 (CC BY 4.0). Schulorganisationsgesetz (SchOG, Gesetzesnummer 10009265):
§ 7 (`NOR40264621`, seit 23. Juli 2024). Eine kundgemachte künftige Fassung gibt es nicht (Abfrage mit `--datum 2030-01-01`
liefert dieselbe Dokumentnummer).

**Geltung:** § 7 (Abs 8 zum Anteil der Klassen) gilt in dieser Gliederung seit dem 1. September 2017 (§ 131 Abs 36 Z 2 SchOG),
die Höchstdauer in Abs 3 in der Fassung BGBl. I Nr. 121/2024 seit dem 23. Juli 2024 (§ 131 Abs 51 Z 1). Die Funktionen nehmen
keinen Zeitpunkt als Eingabe: Sie rechnen nur diese Fassung; für frühere Zeiträume sagen sie nichts.

Zitate:
* **§ 7 Abs 1 Satz 2 SchOG:** „In Angelegenheiten, die in den schulautonomen Entscheidungsbereich fallen, dürfen keine
  Schulversuche durchgeführt werden.“
* **§ 7 Abs 3 Satz 2 und 3 SchOG:** „Die Dauer eines Schulversuches darf das Doppelte der Zahl an Schulstufen der Schule, an der
  der Schulversuch durchgeführt wird, zuzüglich zwei Schuljahre nicht übersteigen. Eine einmalige Verlängerung um zwei weitere
  Schuljahre ist zulässig.“
* **§ 7 Abs 7 Satz 1 SchOG:** „Schulversuche dürfen an einer Schule nur durchgeführt werden, wenn die Erziehungsberechtigten von
  mindestens zwei Dritteln der Schülerinnen und Schüler und mindestens zwei Drittel der Lehrerinnen und Lehrer der betreffenden
  Schule dem Schulversuch zustimmen.“
* **§ 7 Abs 7 Satz 2 SchOG:** „Ist ein Schulversuch nur für einzelne Klassen einer Schule geplant, darf ein derartiger
  Schulversuch nur eingerichtet werden, wenn die Erziehungsberechtigten von mindestens zwei Dritteln der Schülerinnen und
  Schüler, welche diese Klasse voraussichtlich besuchen werden, und mindestens zwei Drittel der Lehrerinnen und Lehrer, welche in
  dieser Klasse voraussichtlich unterrichten werden, zustimmen“
* **§ 7 Abs 8 SchOG:** „Die Anzahl der Klassen an öffentlichen und mit dem Öffentlichkeitsrecht ausgestatteten Schulen, an denen
  Schulversuche durchgeführt werden, darf 5 vH der Klassen an diesen Schulen im Bundesgebiet, soweit es sich aber um
  Schulversuche an öffentlichen Pflichtschulen und diesen entsprechenden Privatschulen mit Öffentlichkeitsrecht handelt, 5 vH
  der Klassen an diesen Schulen im jeweiligen Bundesland nicht übersteigen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 9. 12. 2026: VwGH zu `SchOG §7` (fünf Rechtssätze zu VwGH 2001/10/0121 vom 29. 3. 2005, Schulversuch „Ethik“ nach § 7 in der
Fassung 1996: Feststellungsbescheid, Kundmachung des Schulversuchsplans, Art 6 EMRK; sie betreffen die Dauer, die Zustimmung und die
Fünf-Prozent-Grenze nicht) und VfGH zu `SchOG §7` (null Treffer). Zu den hier gerechneten Zahlen gibt es keine Entscheidung.

## Materialien: was zählt zu den »5 vH«? (Issue #985)

Die Regel zum Klassenanteil (Abs 8) stammt in der geltenden Gliederung aus dem Bildungsreformgesetz 2017 (BGBl. I Nr. 138/2017). Die
Begründung des Initiativantrags 2254/A XXV. GP, abgedruckt im Bericht des Unterrichtsausschusses AB 1707 BlgNR XXV. GP, Besonderer
Teil, ‚Zu Z 4, 51 (§ 7, § 130b – Schulversuche)‘ (parlament.gv.at, gelesen am 23. 12. 2026; Abs 8 steht im Gesetzestext des Berichts mit demselben Wortlaut wie heute), sagt: ‚Die Abs. 7 und 8 entsprechen der
derzeitigen Regelung betreffend Mitbefassung der Schulpartner und der prozentmäßigen Begrenzung. Dabei ist auf Klassen
(schulartübergreifend) abzustellen, an denen Schulversuche (welchen Inhalts auch immer) durchgeführt werden und nicht auf die Zahl der
Klassen, an denen ein bestimmter Schulversuch durchgeführt wird. Bei der Zählung der Klassen sind die öffentlicher Schulen und die von
Privatschulen mit Öffentlichkeitsrecht zusammen zu zählen.‘ (Wortlaut samt Schreibfehler.) Daraus folgt im Modell (`versuchsklassen`):
gezählt werden Klassen mit Schulversuch, nicht alle Klassen der Schulen mit Schulversuch; jede Klasse einmal, gleich welche und wie
viele Versuche in ihr laufen; öffentliche Schulen und Privatschulen mit Öffentlichkeitsrecht in einer Summe. Das ist eine **Lesart nach
den Materialien**, keine Rechtsprechung; die Materialien binden nicht wie der Wortlaut. Nichts sagt die Stelle dazu, wie der gesonderte
Anteil je Bundesland an Pflichtschulen mit dem bundesweiten Anteil zusammenwirkt; die Bezugsmenge bleibt Eingabe. ‚schulartübergreifend‘
heißt im Modell: Innerhalb der Bezugsmenge, die Abs 8 nennt, wird nicht nach Schularten getrennt gezählt; die Trennung der
Pflichtschulen nach Bundesländern bleibt daneben bestehen.

## Befunde

* **Dauer 2n + 2, verlängert 2n + 4 (`hoechstdauer_formel`):** Eine Schule mit vier Schulstufen (Mittelschule) darf höchstens
  10 Schuljahre, mit der einmaligen Verlängerung 12 Schuljahre lang einen Schulversuch führen; eine Schule mit fünf Schulstufen
  (berufsbildende höhere Schule) 12, verlängert 14.
* **Zweidrittel ist doppelt verlangt (`schulversuch_zustimmung_beide`):** Es müssen die Erziehungsberechtigten von mindestens
  zwei Dritteln der Schüler und mindestens zwei Drittel der Lehrer zustimmen; mit nur einer der beiden Mehrheiten gibt es
  keinen Schulversuch.
* **Fünf von hundert (`klassenanteil_grenze`):** Bei 1000 Klassen sind 50 Versuchsklassen noch zulässig, 51 nicht.
* **Alle Versuche zählen zusammen (`anteil_je_versuch_von_gesamt`, `je_versuch_genuegt_nicht`):** Ist der Anteil aller
  Versuchsklassen zulässig, so auch der jedes einzelnen Versuchs. Umgekehrt nicht: Bei 100 Klassen und zwei Versuchen in je drei
  verschiedenen Klassen bleibt jeder für sich unter 5 vH, zusammen sind es 6 vH.
* **Öffentliche und private Schulen in einer Summe (`anteil_gemeinsam_von_getrennt`, `anteil_getrennt_nicht_von_gemeinsam`):** Hält
  jede der beiden Gruppen für sich die Grenze ein, so auch die Summe. Umgekehrt nicht: 6 von 100 Klassen hier und 0 von 100 dort sind
  zusammen 3 vH.

**Annahmen:** (1) Die Zahl der Schulstufen ist eine Eingabe (siehe `SchOG.Schulstufen`). (2) Ein Schulversuch hat nach dem Wortlaut „nur“
bei Zustimmung beider Gruppen zu laufen; ob eine spätere Zustimmung nachträglich heilt, ist nicht modelliert. (3) „5 vH der Klassen“
heißt `100 · Versuchsklassen ≤ 5 · Klassen`; was eine Versuchsklasse ist, folgt den Materialien (Abschnitt oben); die Bezugsmenge (Bundesgebiet oder Bundesland) ist eine Eingabe. (4) An Berufsschulen tritt
an die Stelle der Zustimmung der Erziehungsberechtigten die der Schülerinnen und Schüler (Abs 7 Satz 3); das Modell rechnet in beiden
Fällen mit der Zahl der Zustimmenden.

## Nicht modelliert

* Der Schulversuchsplan (Abs 3 Satz 1), die Genehmigung und Betreuung (Abs 1, 5, 9), die Überführung in das Regelschulwesen (Abs 4), die
  Anhörung des Schulforums (Abs 6), die Regeln für Privatschulen mit Öffentlichkeitsrecht in Abs 2 (in den Anteil nach Abs 8 zählen
  ihre Klassen mit), das Verhältnis zu Schulversuchen vor 2024.
* Der Übergang nach § 130b SchOG (Gesamtfassung gelesen am 23. 12. 2026): Schulversuche auf der Grundlage des § 7 in der Fassung vor
  BGBl. I Nr. 138/2017 enden zu dem in der Bewilligung vorgesehenen Zeitpunkt, spätestens mit Ablauf des 31. August 2027, und § 7 Abs 4
  ist auf sie anzuwenden. Ob solche alten Versuche in den Anteil nach Abs 8 zählen, sagt § 130b nicht und ist nicht modelliert.
* Frühere Fassungen des Abs 3: Die hier gerechnete Höchstdauer (das Doppelte der Schulstufen zuzüglich zwei Schuljahre) stammt aus
  BGBl. I Nr. 121/2024 (§ 131 Abs 51). Nach dem Gesetzestext im Bericht AB 1707 BlgNR XXV. GP (Bildungsreformgesetz 2017) war es
  zuvor die einfache Zahl der Schulstufen zuzüglich zwei. Was für Versuche aus dieser Zeit gilt, ist nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 7 SchOG (Dauer, Zustimmung, Anteil der Klassen) | `hoechstdauer_formel`, `dauer_grenze`, `schulversuch_zustimmung_beide`, `klassenanteil_grenze`, `je_versuch_genuegt_nicht`, `anteil_gemeinsam_von_getrennt`, `hindernisse_beispiele`

namespace AustrianLawLean.SchOG.Schulversuche

open AustrianLawLean.SchOG.Mindestzahlen (zweiDrittel)

/-- § 7 Abs 3: Höchstdauer eines Schulversuchs in Schuljahren: das Doppelte der Zahl der Schulstufen zuzüglich zwei, mit der
    einmaligen Verlängerung um zwei weitere. In dieser Fassung seit dem 23. Juli 2024 (§ 131 Abs 51 Z 1); frühere Zeiträume nicht gerechnet. -/
def hoechstdauer (schulstufen : Nat) (verlaengert : Bool) : Nat :=
  2 * schulstufen + 2 + (if verlaengert then 2 else 0)

/-- Befund: Die Verlängerung erhöht die Höchstdauer genau um zwei Schuljahre. *Ausgewiesen:* entfaltet die Definition. -/
theorem hoechstdauer_formel (n : Nat) :
    hoechstdauer n false = 2 * n + 2 ∧ hoechstdauer n true = hoechstdauer n false + 2 := by
  simp [hoechstdauer]

/-- § 7 Abs 3 beidseitig: Vier Schulstufen: 10 Schuljahre noch zulässig, 11 nicht; verlängert 12, nicht 13. Fünf Schulstufen: 12 und 14. -/
theorem dauer_grenze :
    hoechstdauer 4 false = 10 ∧ hoechstdauer 4 true = 12 ∧ hoechstdauer 5 false = 12 ∧ hoechstdauer 5 true = 14 ∧
    decide (11 ≤ hoechstdauer 4 false) = false ∧ decide (13 ≤ hoechstdauer 4 true) = false := by decide

/-- § 7 Abs 7: Zustimmung zum Schulversuch: Erziehungsberechtigte von mindestens zwei Dritteln der (betroffenen) Schüler und mindestens
    zwei Drittel der (betroffenen) Lehrer. -/
def zustimmung (ebZustimmend schueler lehrerZustimmend lehrer : Nat) : Bool :=
  zweiDrittel ebZustimmend schueler && zweiDrittel lehrerZustimmend lehrer

/-- Befund: Beide Mehrheiten sind nötig. Bei 30 Schülern und 12 Lehrern genügen 20 und 8 (20 · 3 = 60 ≥ 60, 8 · 3 = 24 ≥ 24); mit 19 oder
    7 nicht. -/
theorem schulversuch_zustimmung_beide :
    zustimmung 20 30 8 12 = true ∧ zustimmung 19 30 8 12 = false ∧ zustimmung 20 30 7 12 = false := by decide

/-- § 7 Abs 8: Darf der Anteil der Klassen mit Schulversuch 5 vH der Klassen der Bezugsmenge nicht übersteigen? Gilt seit dem
    1. September 2017 (§ 131 Abs 36 Z 2); frühere Zeiträume nicht gerechnet. -/
def klassenanteilZulaessig (versuchsklassen klassen : Nat) : Bool := decide (100 * versuchsklassen ≤ 5 * klassen)

/-- Befund (beidseitig): Bei 1000 Klassen sind 50 Versuchsklassen noch zulässig, 51 nicht. -/
theorem klassenanteil_grenze :
    klassenanteilZulaessig 50 1000 = true ∧ klassenanteilZulaessig 51 1000 = false := by decide

/-- Eine Klasse der Bezugsmenge mit den Schulversuchen, die in ihr laufen (Kennzahlen; leer heißt: keiner). -/
structure Klasse where
  versuche : List Nat
  deriving DecidableEq, Repr

/-- § 7 Abs 8, Lesart nach AB 1707 BlgNR XXV. GP: Zahl der Klassen, an denen irgendein Schulversuch läuft. -/
def versuchsklassen (klassen : List Klasse) : Nat := klassen.countP (fun k => !k.versuche.isEmpty)

/-- Zahl der Klassen, an denen der Schulversuch `v` läuft (die Zählung, die nach den Materialien nicht maßgeblich ist). -/
def klassenMitVersuch (v : Nat) (klassen : List Klasse) : Nat := klassen.countP (fun k => k.versuche.contains v)

/-- § 7 Abs 8 auf die Klassen der Bezugsmenge angewendet; öffentliche Schulen und Privatschulen mit Öffentlichkeitsrecht stehen nach
    den Materialien in derselben Liste. Fassung seit dem 1. September 2017 (§ 131 Abs 36 Z 2); ohne Zeitpunkt als Eingabe. -/
def anteilZulaessig (klassen : List Klasse) : Bool := klassenanteilZulaessig (versuchsklassen klassen) klassen.length

/-- Kein einzelner Versuch hat mehr Klassen als alle Versuche zusammen. -/
theorem klassenMitVersuch_le (v : Nat) (klassen : List Klasse) :
    klassenMitVersuch v klassen ≤ versuchsklassen klassen := by
  apply List.countP_mono_left
  intro k _ h
  cases hv : k.versuche <;> simp_all

/-- Befund: Ist der Anteil aller Versuchsklassen zulässig, so auch der jedes einzelnen Versuchs. -/
theorem anteil_je_versuch_von_gesamt (v : Nat) (klassen : List Klasse) (h : anteilZulaessig klassen = true) :
    klassenanteilZulaessig (klassenMitVersuch v klassen) klassen.length = true := by
  have := klassenMitVersuch_le v klassen
  simp only [anteilZulaessig, klassenanteilZulaessig, decide_eq_true_eq] at h ⊢
  omega

/-- Hundert Klassen: Versuch 1 in dreien, Versuch 2 in drei anderen. -/
def zweiVersuche : List Klasse :=
  List.replicate 3 ⟨[1]⟩ ++ List.replicate 3 ⟨[2]⟩ ++ List.replicate 94 ⟨[]⟩

/-- Hundert Klassen, in fünf läuft Versuch 1. -/
def fuenfVonHundert : List Klasse := List.replicate 5 ⟨[1]⟩ ++ List.replicate 95 ⟨[]⟩

/-- Beispiel zum allgemeinen Satz: Die fünf Klassen sind insgesamt zulässig, also auch für Versuch 1 allein. -/
example : klassenanteilZulaessig (klassenMitVersuch 1 fuenfVonHundert) fuenfVonHundert.length = true :=
  anteil_je_versuch_von_gesamt 1 fuenfVonHundert (by decide +kernel)

/-- Befund (Umkehrung falsch): Jeder der beiden Versuche bleibt für sich unter der Grenze, zusammen überschreiten sie sie. -/
theorem je_versuch_genuegt_nicht :
    klassenanteilZulaessig (klassenMitVersuch 1 zweiVersuche) zweiVersuche.length = true ∧
    klassenanteilZulaessig (klassenMitVersuch 2 zweiVersuche) zweiVersuche.length = true ∧
    anteilZulaessig zweiVersuche = false := by decide +kernel

/-- Eine Klasse mit zwei Versuchen zählt einmal: fünf solche unter hundert Klassen sind zulässig, sechs nicht. -/
theorem klasse_zaehlt_einmal :
    anteilZulaessig (List.replicate 5 ⟨[1, 2]⟩ ++ List.replicate 95 ⟨[]⟩) = true ∧
    anteilZulaessig (List.replicate 6 ⟨[1, 2]⟩ ++ List.replicate 94 ⟨[]⟩) = false := by decide +kernel

/-- Befund: Halten öffentliche und private Schulen die Grenze je für sich ein, so auch die gemeinsame Zählung. -/
theorem anteil_gemeinsam_von_getrennt (oeffentlich privat : List Klasse) (h₁ : anteilZulaessig oeffentlich = true)
    (h₂ : anteilZulaessig privat = true) : anteilZulaessig (oeffentlich ++ privat) = true := by
  have a : 100 * versuchsklassen oeffentlich ≤ 5 * oeffentlich.length := of_decide_eq_true h₁
  have b : 100 * versuchsklassen privat ≤ 5 * privat.length := of_decide_eq_true h₂
  have c : versuchsklassen (oeffentlich ++ privat) = versuchsklassen oeffentlich + versuchsklassen privat :=
    List.countP_append
  apply decide_eq_true
  rw [c, List.length_append]
  omega

/-- Beispiel zum allgemeinen Satz: 5 von 100 und 1 von 20 Klassen. -/
example : anteilZulaessig ((List.replicate 5 ⟨[1]⟩ ++ List.replicate 95 ⟨[]⟩) ++
    (⟨[2]⟩ :: List.replicate 19 ⟨[]⟩)) = true :=
  anteil_gemeinsam_von_getrennt _ _ (by decide +kernel) (by decide +kernel)

/-- Befund (Umkehrung falsch): 6 von 100 Klassen an öffentlichen Schulen sind allein zu viel, mit 100 Privatschulklassen ohne Versuch
    gemeinsam gezählt aber zulässig. -/
theorem anteil_getrennt_nicht_von_gemeinsam :
    anteilZulaessig (List.replicate 6 ⟨[1]⟩ ++ List.replicate 94 ⟨[]⟩) = false ∧
    anteilZulaessig ((List.replicate 6 ⟨[1]⟩ ++ List.replicate 94 ⟨[]⟩) ++ List.replicate 100 ⟨[]⟩) = true := by decide +kernel

/-- Hindernisse für einen Schulversuch. -/
inductive Hindernis where
  | schulautonom
  | dauerZuLang
  | zustimmungFehlt
  | klassenanteilUeberschritten
  deriving DecidableEq, Repr

/-- Ein geplanter Schulversuch (alle Felder ohne Voreinstellung). -/
structure Schulversuch where
  /-- Die Angelegenheit fällt in den schulautonomen Entscheidungsbereich (§ 7 Abs 1 Satz 2). -/
  schulautonomeAngelegenheit : Bool
  schulstufen : Nat
  dauer : Nat
  verlaengert : Bool
  ebZustimmend : Nat
  schueler : Nat
  lehrerZustimmend : Nat
  lehrer : Nat
  versuchsklassen : Nat
  klassen : Nat

/-- § 7 Abs 1, 3, 7, 8: die Hindernisse (leer heißt: nach diesen Zahlen nicht ausgeschlossen, nicht „genehmigt“). -/
def hindernisse (v : Schulversuch) : List Hindernis :=
  (if v.schulautonomeAngelegenheit then [Hindernis.schulautonom] else []) ++
  (if v.dauer ≤ hoechstdauer v.schulstufen v.verlaengert then [] else [Hindernis.dauerZuLang]) ++
  (if zustimmung v.ebZustimmend v.schueler v.lehrerZustimmend v.lehrer then [] else [Hindernis.zustimmungFehlt]) ++
  (if klassenanteilZulaessig v.versuchsklassen v.klassen then [] else [Hindernis.klassenanteilUeberschritten])

/-- Ein Schulversuch an einer Mittelschule (vier Schulstufen), der alle Zahlen einhält. -/
def beispiel : Schulversuch :=
  { schulautonomeAngelegenheit := false, schulstufen := 4, dauer := 10, verlaengert := false, ebZustimmend := 20,
    schueler := 30, lehrerZustimmend := 8, lehrer := 12, versuchsklassen := 50, klassen := 1000 }

/-- Nicht-Leerheit und Grenzen: Das Beispiel hat kein Hindernis; ein Schuljahr mehr, eine Stimme weniger, eine Klasse mehr oder eine
    schulautonome Angelegenheit schaffen genau das jeweilige Hindernis. -/
theorem hindernisse_beispiele :
    hindernisse beispiel = [] ∧
    hindernisse { beispiel with dauer := 11 } = [.dauerZuLang] ∧
    hindernisse { beispiel with ebZustimmend := 19 } = [.zustimmungFehlt] ∧
    hindernisse { beispiel with versuchsklassen := 51 } = [.klassenanteilUeberschritten] ∧
    hindernisse { beispiel with schulautonomeAngelegenheit := true } = [.schulautonom] ∧
    hindernisse { beispiel with verlaengert := true, dauer := 12 } = [] := by decide

/-- Alle sieben Zahlenwerte in `beispiel` liegen exakt an der jeweiligen gesetzlichen Schwelle (§ 7 Abs 3, 7, 8):
    Jede Verschiebung um 1 in die strengere Richtung löst das jeweilige Hindernis aus (einschließlich der
    Lehrkräfte-Zustimmung und der Nenner `schueler`, `lehrer`, `klassen`). -/
theorem hindernisse_beispiel_scharf :
    hindernisse { beispiel with dauer := beispiel.dauer + 1 } = [.dauerZuLang] ∧
    hindernisse { beispiel with ebZustimmend := beispiel.ebZustimmend - 1 } = [.zustimmungFehlt] ∧
    hindernisse { beispiel with schueler := beispiel.schueler + 1 } = [.zustimmungFehlt] ∧
    hindernisse { beispiel with lehrerZustimmend := beispiel.lehrerZustimmend - 1 } = [.zustimmungFehlt] ∧
    hindernisse { beispiel with lehrer := beispiel.lehrer + 1 } = [.zustimmungFehlt] ∧
    hindernisse { beispiel with versuchsklassen := beispiel.versuchsklassen + 1 } = [.klassenanteilUeberschritten] ∧
    hindernisse { beispiel with klassen := beispiel.klassen - 1 } = [.klassenanteilUeberschritten] := by decide

end AustrianLawLean.SchOG.Schulversuche
